import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/mascot_apo.dart';
import '../widgets/parental_gate_dialog.dart';

class PremiumScreen extends ConsumerWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l = AppLocalizations.of(context);
    final List<ProductDetails> products =
        ref.watch(iapServiceProvider).products;

    Future<void> buy(ProductDetails p) async {
      final bool ok = await ParentalGateDialog.show(context);
      if (!ok) return;
      // Second confirmation
      final bool? confirm = await showDialog<bool>(
        context: context,
        builder: (BuildContext _) => AlertDialog(
          title: Text(l.t('premium.title')),
          content: Text('${p.title} — ${p.price}'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.t('common.cancel')),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.t('common.ok')),
            ),
          ],
        ),
      );
      if (confirm == true) {
        await ref.read(iapServiceProvider).buy(p);
      }
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color(0xFFFFE082),
              AppColors.background,
              Color(0xFFFFEFD9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
                child: Row(
                  children: <Widget>[
                    Material(
                      color: AppColors.surface,
                      shape: const CircleBorder(),
                      elevation: 4,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.of(context).maybePop(),
                        child: const Padding(
                          padding: EdgeInsets.all(10),
                          child: Icon(Icons.chevron_left_rounded, size: 28),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(l.t('premium.title'),
                          style: AppTypography.headlineMd),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: <Widget>[
                      const MascotApo(size: 160, state: MascotState.cheer),
                      const SizedBox(height: 6),
                      Text(
                        l.t('premium.title'),
                        textAlign: TextAlign.center,
                        style: AppTypography.displayLarge
                            .copyWith(color: AppColors.warning),
                      ),
                      Text(
                        l.t('premium.subtitle'),
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyLg.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _featureBlock(l),
                      const SizedBox(height: 18),
                      if (products.isEmpty) _PriceCardFallback(l: l),
                      ...products.map((ProductDetails p) =>
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _PriceCard(
                              product: p,
                              onBuy: () => buy(p),
                            ),
                          )),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () =>
                            ref.read(iapServiceProvider).restore(),
                        child: Text(l.t('premium.restore')),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureBlock(AppLocalizations l) {
    final List<(String, String)> features = <(String, String)>[
      ('✨', l.t('premium.feature.no_ads')),
      ('🎮', l.t('premium.feature.fruits')),
      ('🌿', l.t('premium.feature.gardens')),
      ('🎵', l.t('premium.feature.voices')),
      ('📊', l.t('premium.feature.reports')),
      ('🎨', l.t('premium.feature.themes')),
      ('👨‍👩‍👧‍👦', l.t('premium.feature.profiles')),
      ('🏅', l.t('premium.feature.cert')),
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.xl),
        boxShadow: AppShadows.soft,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: features
            .map((rec) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(rec.$1, style: const TextStyle(fontSize: 22)),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Text(rec.$2, style: AppTypography.bodyLg)),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _PriceCard extends StatelessWidget {
  const _PriceCard({required this.product, required this.onBuy});
  final ProductDetails product;
  final VoidCallback onBuy;

  @override
  Widget build(BuildContext context) {
    final bool popular = product.id.contains('yearly');
    return Container(
      decoration: BoxDecoration(
        gradient: popular ? AppColors.goldGradient : null,
        color: popular ? null : AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: popular ? AppShadows.glowGold : AppShadows.soft,
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (popular)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: AppRadius.all(AppRadius.full),
                    ),
                    child: Text(
                      'POPULAR',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.warning,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                const SizedBox(height: 4),
                Text(product.title,
                    style: AppTypography.titleLg.copyWith(
                      color: popular ? Colors.white : AppColors.textPrimary,
                    )),
                Text(
                  product.price,
                  style: AppTypography.bodyLg.copyWith(
                      color: popular
                          ? Colors.white
                          : AppColors.textSecondary),
                ),
              ],
            ),
          ),
          BouncyButton(
            label: 'Beli',
            color: popular ? AppColors.surface : AppColors.warning,
            textColor: popular ? AppColors.warning : Colors.white,
            outlined: false,
            onPressed: onBuy,
          ),
        ],
      ),
    );
  }
}

class _PriceCardFallback extends StatelessWidget {
  const _PriceCardFallback({required this.l});
  final AppLocalizations l;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: AppRadius.all(AppRadius.lg),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: <Widget>[
          Text(l.t('common.coming_soon'),
              style: AppTypography.titleLg),
          const SizedBox(height: 4),
          Text(
            'Pembelian akan tersedia setelah app dipublish.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
