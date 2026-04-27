import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/badge_model.dart';
import '../../data/models/profile_model.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/background_orbs.dart';
import '../widgets/mascot_apo.dart';

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ProfileModel? p = ref.watch(activeProfileProvider);
    final AppLocalizations l = AppLocalizations.of(context);
    if (p == null) return const Scaffold();
    return Scaffold(
      body: Stack(
        children: <Widget>[
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    AppColors.skyTop,
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: BackgroundOrbs()),
          SafeArea(
            child: Column(
              children: <Widget>[
                _Header(title: l.t('achv.title')),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        _StatsHero(profile: p),
                        const SizedBox(height: 20),
                        Text('Lencana', style: AppTypography.headlineMd),
                        const SizedBox(height: 12),
                        GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: 0.95,
                          children: Badges.all
                              .map((BadgeModel b) => _BadgeCard(
                                    badge: b,
                                    unlocked:
                                        p.unlockedBadges.contains(b.id),
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
      child: Row(
        children: <Widget>[
          Material(
            color: AppColors.surface,
            shape: const CircleBorder(),
            elevation: 4,
            shadowColor: Colors.black.withValues(alpha: 0.18),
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
              child: Text(title, style: AppTypography.headlineMd)),
        ],
      ),
    );
  }
}

class _StatsHero extends StatelessWidget {
  const _StatsHero({required this.profile});
  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: AppRadius.all(AppRadius.xl),
        boxShadow: AppShadows.glowGold,
      ),
      child: Row(
        children: <Widget>[
          const MascotApo(size: 96, state: MascotState.cheer),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _stat('${l.t('achv.total_stars')}: ${profile.totalStars} ⭐'),
                _stat('${l.t('achv.games_played')}: ${profile.gamesPlayed} 🎮'),
                _stat('${l.t('achv.streak')}: ${profile.streakDays} 🔥'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(text,
            style: AppTypography.titleMd.copyWith(color: Colors.white)),
      );
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({required this.badge, required this.unlocked});
  final BadgeModel badge;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: unlocked ? AppShadows.glowGold : AppShadows.soft,
        border: Border.all(
          color: unlocked
              ? AppColors.gold
              : AppColors.border,
          width: 2,
        ),
      ),
      child: Column(
        children: <Widget>[
          Opacity(
            opacity: unlocked ? 1 : 0.35,
            child: Text(badge.emoji,
                style: const TextStyle(fontSize: 56)),
          ),
          const SizedBox(height: 4),
          Text(
            badge.titleId,
            textAlign: TextAlign.center,
            style: AppTypography.titleMd,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            badge.descriptionId,
            textAlign: TextAlign.center,
            style: AppTypography.caption.copyWith(
              color: AppColors.textSecondary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!unlocked)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Icon(Icons.lock_rounded,
                  color: AppColors.textTertiary, size: 18),
            ),
        ],
      ),
    );
  }
}
