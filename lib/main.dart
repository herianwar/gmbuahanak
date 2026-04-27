import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/services/ad_service.dart';
import 'core/services/iap_service.dart';
import 'core/services/sound_service.dart';
import 'core/services/storage_service.dart';
import 'core/utils/haptics.dart';
import 'core/utils/logger.dart';
import 'presentation/providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    AppLogger.error(details.exception, details.stack, 'Flutter');
  };

  final StorageService storage = await StorageService.create();
  final SoundService sound = SoundService();
  final IapService iap = IapService(storage);
  final AdService ads = AdService();

  // Sound init can run in parallel with the rest.
  final Future<void> soundInit = sound.init();

  // IAP must finish before AdService reads premium status, otherwise the
  // ad config can flap between premium/non-premium during boot.
  await iap.init();
  iap.premiumStream.listen(ads.setPremium);
  await ads.init(premium: iap.isPremium);

  await soundInit;

  Haptics.setEnabled(storage.getBool('haptics_enabled') ?? true);

  runApp(
    ProviderScope(
      overrides: <Override>[
        storageProvider.overrideWithValue(storage),
        soundProvider.overrideWithValue(sound),
        iapServiceProvider.overrideWithValue(iap),
        adServiceProvider.overrideWithValue(ads),
      ],
      child: const BuahCeriaApp(),
    ),
  );

  if (kDebugMode) {
    AppLogger.log('BuahCeria booted (debug).');
  }
}
