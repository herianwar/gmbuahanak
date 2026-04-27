import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/profile_model.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';

class ParentsCornerScreen extends ConsumerWidget {
  const ParentsCornerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ProfileModel? p = ref.watch(activeProfileProvider);
    final AppLocalizations l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.t('parents.title'))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          if (p != null) _ProgressCard(profile: p),
          const SizedBox(height: 16),
          _Card(
            title: l.t('parents.tips'),
            icon: Icons.lightbulb_rounded,
            color: AppColors.warning,
            children: const <String>[
              '• Bermain bersama anak meningkatkan ikatan dan kosakata.',
              '• Variasikan jenis buah yang dikenalkan setiap minggu.',
              '• Beri pujian spesifik: "Hebat, kamu tahu pisang itu kuning!"',
              '• Jadikan kegiatan belanja sebagai kuis buah.',
              '• Batasi waktu layar 30 menit per sesi.',
            ],
          ),
          const SizedBox(height: 16),
          _Card(
            title: l.t('parents.recipes'),
            icon: Icons.restaurant_rounded,
            color: AppColors.success,
            children: const <String>[
              '🍓 Rainbow fruit kebab — tusuk buah warna-warni.',
              '🍌 Banana Sushi — pisang dilapis selai kacang & madu.',
              '🍉 Watermelon Pizza — irisan semangka tebal + topping.',
              '🥭 Mango Sticky Rice — versi anak (kurangi gula).',
              '🍎 Apple Smiley — apel + selai + kismis.',
            ],
          ),
          const SizedBox(height: 16),
          _Card(
            title: l.t('parents.activities'),
            icon: Icons.celebration_rounded,
            color: AppColors.info,
            children: const <String>[
              '🎨 Lukis buah dengan cat air bersama.',
              '🌱 Tanam biji buah yang dimakan.',
              '🛒 Kunjungi pasar buah lokal.',
              '🧺 Picnic dengan keranjang buah.',
              '📚 Baca buku cerita bertema buah.',
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.profile});
  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppColors.primary, AppColors.secondary],
        ),
        borderRadius: AppRadius.all(AppRadius.xl),
        boxShadow: AppShadows.glowPink,
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Progress ${profile.name}',
              style:
                  AppTypography.titleLg.copyWith(color: Colors.white)),
          const SizedBox(height: 10),
          _row('⭐ Total bintang', '${profile.totalStars}'),
          _row('🎮 Total game', '${profile.gamesPlayed}'),
          _row('🔥 Streak', '${profile.streakDays} hari'),
          _row('🏅 Lencana', '${profile.unlockedBadges.length}'),
        ],
      ),
    );
  }

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: <Widget>[
            Expanded(
                child: Text(k,
                    style: AppTypography.bodyLg.copyWith(
                        color: Colors.white))),
            Text(v,
                style: AppTypography.titleMd.copyWith(color: Colors.white)),
          ],
        ),
      );
}

class _Card extends StatelessWidget {
  const _Card({
    required this.title,
    required this.icon,
    required this.color,
    required this.children,
  });
  final String title;
  final IconData icon;
  final Color color;
  final List<String> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: AppShadows.soft,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: AppRadius.all(AppRadius.sm),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 10),
              Text(title, style: AppTypography.titleLg),
            ],
          ),
          const SizedBox(height: 8),
          ...children.map((String s) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(s, style: AppTypography.bodyMd),
              )),
        ],
      ),
    );
  }
}
