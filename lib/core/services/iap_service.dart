import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

import '../constants/app_constants.dart';
import '../utils/logger.dart';
import 'storage_service.dart';

/// In-app purchase wrapper for the BuahCeria Plus subscription.
///
/// All flows MUST be entered via parental gate. The service exposes a stream
/// of premium-state changes the rest of the app subscribes to.
class IapService {
  IapService(this._storage);

  final StorageService _storage;
  final InAppPurchase _iap = InAppPurchase.instance;

  static const String monthlySku = 'buahceria_plus_monthly';
  static const String yearlySku = 'buahceria_plus_yearly';
  static const String lifetimeSku = 'buahceria_plus_family_lifetime';

  static const Set<String> _skus = <String>{
    monthlySku,
    yearlySku,
    lifetimeSku,
  };

  StreamSubscription<List<PurchaseDetails>>? _sub;
  final StreamController<bool> _premiumStream =
      StreamController<bool>.broadcast();

  bool _premium = false;
  bool get isPremium => _premium;
  Stream<bool> get premiumStream => _premiumStream.stream;

  List<ProductDetails> _products = const <ProductDetails>[];
  List<ProductDetails> get products => _products;

  Future<void> init() async {
    _premium = _storage.getBool(AppConstants.prefsKeyPremium) ?? false;
    _premiumStream.add(_premium);

    final bool available = await _iap.isAvailable();
    if (!available) {
      AppLogger.log('IAP not available on this device.', tag: 'IAP');
      return;
    }

    _sub = _iap.purchaseStream.listen(
      _onPurchaseUpdate,
      onError: (Object e) => AppLogger.error(e, null, 'IAP'),
    );

    try {
      final ProductDetailsResponse resp = await _iap.queryProductDetails(_skus);
      _products = resp.productDetails;
    } catch (e) {
      AppLogger.error(e, null, 'IAP.query');
    }
  }

  Future<void> buy(ProductDetails product) async {
    final PurchaseParam param = PurchaseParam(productDetails: product);
    if (product.id == lifetimeSku) {
      await _iap.buyNonConsumable(purchaseParam: param);
    } else {
      await _iap.buyNonConsumable(purchaseParam: param);
    }
  }

  Future<void> restore() async => _iap.restorePurchases();

  Future<void> _onPurchaseUpdate(List<PurchaseDetails> updates) async {
    for (final PurchaseDetails p in updates) {
      switch (p.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          if (_skus.contains(p.productID)) {
            await _setPremium(true);
          }
          if (p.pendingCompletePurchase) {
            await _iap.completePurchase(p);
          }
          break;
        case PurchaseStatus.error:
          AppLogger.error(p.error ?? 'unknown error', null, 'IAP');
          if (p.pendingCompletePurchase) {
            await _iap.completePurchase(p);
          }
          break;
        case PurchaseStatus.canceled:
          if (p.pendingCompletePurchase) {
            await _iap.completePurchase(p);
          }
          break;
        case PurchaseStatus.pending:
          break;
      }
    }
  }

  Future<void> _setPremium(bool value) async {
    _premium = value;
    await _storage.setBool(AppConstants.prefsKeyPremium, value);
    _premiumStream.add(value);
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    await _premiumStream.close();
  }
}
