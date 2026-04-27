import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/fruit_constants.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/haptics.dart';
import '../../data/models/profile_model.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/background_orbs.dart';
import '../widgets/mascot_apo.dart';
import '../widgets/parental_gate_dialog.dart';
import 'achievements_screen.dart';
import 'games/benefits_game_screen.dart';
import 'games/catch_fruit_game_screen.dart';
import 'games/color_match_game_screen.dart';
import 'games/fruit_sounds_game_screen.dart';
import 'games/guess_fruit_game_screen.dart';
import 'games/memory_game_screen.dart';
import 'games/puzzle_game_screen.dart';
import 'profile_select_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  BannerAd? _banner;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  void _loadBanner() {
    if (ref.read(premiumProvider)) return;
    _banner = ref.read(adServiceProvider).buildBanner(
          size: AdSize.banner,
          onLoaded: (_) {
            if (mounted) setState(() {});
          },
        );
  }

  @override
  void dispose() {
    _banner?.dispose();
    super.dispose();
  }

  Future<void> _openSettings() async {
    final bool ok = await ParentalGateDialog.show(context);
    if (!ok || !mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext _) => const SettingsScreen(),
      ),
    );
  }

  void _openGame(BuildContext context, GameDescriptor g) {
    Haptics.light();
    final WidgetBuilder builder = switch (g.id) {
      AppConstants.gameGuess => (_) => const GuessFruitGameScreen(),
      AppConstants.gameColor => (_) => const ColorMatchGameScreen(),
      AppConstants.gameSounds => (_) => const FruitSoundsGameScreen(),
      AppConstants.gamePuzzle => (_) => const PuzzleGameScreen(),
      AppConstants.gameBenefits => (_) => const BenefitsGameScreen(),
      AppConstants.gameCatch => (_) => const CatchFruitGameScreen(),
      AppConstants.gameMemory => (_) => const MemoryGameScreen(),
      _ => (_) => const GuessFruitGameScreen(),
    };
    Navigator.of(context).push(MaterialPageRoute<void>(builder: builder));
  }

  @override
  Widget build(BuildContext context) {
    final ProfileModel? active = ref.watch(activeProfileProvider);
    final AppLocalizations l = AppLocalizations.of(context);
    if (active == null) {
      // No profile yet — bounce back to profile select.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
              builder: (BuildContext _) => const ProfileSelectScreen()),
        );
      });
      return const SizedBox.shrink();
    }

    final FruitData avatar = FruitConstants.byId(active.avatarFruitId);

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
                    AppColors.grassBottom,
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: BackgroundOrbs()),
          SafeArea(
            child: Column(
              children: <Widget>[
                _topBar(context, active, avatar, l),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const SizedBox(height: 8),
                        _HeroGreeting(profile: active),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            l.t('home.choose_game'),
                            style: AppTypography.gameTitle,
                          ),
                        ),
                        const SizedBox(height: 14),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.95,
                          children: GameConstants.games
                              .map((GameDescriptor g) => _GameCard(
                                    game: g,
                                    stars:
                                        active.gameStars[g.id] ?? 0,
                                    onTap: () => _openGame(context, g),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 20),
                        _AchievementsBar(profile: active),
                      ],
                    ),
                  ),
                ),
                if (_banner != null && !ref.watch(premiumProvider))
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: AppRadius.all(AppRadius.sm),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: SizedBox(
                        height: _banner!.size.height.toDouble(),
                        width: double.infinity,
                        child: AdWidget(ad: _banner!),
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

  Widget _topBar(BuildContext context, ProfileModel p, FruitData avatar,
      AppLocalizations l) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: <Widget>[
          GestureDetector(
            onTap: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                  builder: (BuildContext _) => const ProfileSelectScreen()),
            ),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surface,
                border: Border.all(color: avatar.color, width: 3),
                boxShadow: AppShadows.soft,
              ),
              alignment: Alignment.center,
              child: Text(avatar.emoji, style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '${l.t('home.greeting')}, ${p.name}! 👋',
                  style: AppTypography.titleLg,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  l.t('home.stars').replaceFirst('{n}', '${p.totalStars}'),
                  style: AppTypography.bodySm.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: AppRadius.all(AppRadius.full),
              boxShadow: AppShadows.glowGold,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(Icons.star_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 4),
                Text('${p.totalStars}',
                    style: AppTypography.labelMd
                        .copyWith(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: AppColors.surface,
            shape: const CircleBorder(),
            elevation: 4,
            shadowColor: Colors.black.withValues(alpha: 0.18),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _openSettings,
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Icon(Icons.settings_rounded,
                    color: AppColors.textPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroGreeting extends StatelessWidget {
  const _HeroGreeting({required this.profile});
  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Container(
      height: 168,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppColors.primary, AppColors.secondary],
        ),
        borderRadius: AppRadius.all(AppRadius.xl),
        boxShadow: AppShadows.glowPink,
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            right: -20,
            bottom: -10,
            child: Opacity(
              opacity: 0.55,
              child: const MascotApo(
                  size: 180, state: MascotState.wave),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l.t('home.choose_game'),
                  style: AppTypography.titleLg.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: AppRadius.all(AppRadius.full),
                  ),
                  child: Text(
                    '🔥 ${l.t('home.streak').replaceFirst('{n}', '${profile.streakDays}')}',
                    style: AppTypography.labelMd.copyWith(color: Colors.white),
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

class _GameCard extends StatelessWidget {
  const _GameCard({
    required this.game,
    required this.stars,
    required this.onTap,
  });

  final GameDescriptor game;
  final int stars;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0.95, end: 1),
        curve: Curves.elasticOut,
        duration: const Duration(milliseconds: 600),
        builder: (BuildContext _, double v, Widget? child) =>
            Transform.scale(scale: v, child: child),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppColors.gradientFor(game.color),
            borderRadius: AppRadius.all(AppRadius.xl),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: game.color.withValues(alpha: 0.45),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(game.emoji, style: const TextStyle(fontSize: 56)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    game.titleId,
                    style: AppTypography.titleMd
                        .copyWith(color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    game.subtitleId,
                    style: AppTypography.bodySm.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.25),
                      borderRadius: AppRadius.all(AppRadius.full),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Icon(Icons.star_rounded,
                            color: AppColors.gold, size: 14),
                        const SizedBox(width: 4),
                        Text('$stars/3',
                            style: AppTypography.caption
                                .copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementsBar extends StatelessWidget {
  const _AchievementsBar({required this.profile});
  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(l.t('home.achievements'),
                    style: AppTypography.titleLg),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                      builder: (BuildContext _) =>
                          const AchievementsScreen()),
                ),
                child: Text(l.t('home.see_all')),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 80,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            children: profile.unlockedBadges.isEmpty
                ? const <Widget>[_EmptyBadgesHint()]
                : profile.unlockedBadges
                    .map((String id) => Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: _BadgeChip(id: id),
                        ))
                    .toList(),
          ),
        ),
      ],
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final String emoji = _emojiFor(id);
    return Container(
      width: 64,
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: AppShadows.glowGold,
      ),
      alignment: Alignment.center,
      child: Text(emoji, style: const TextStyle(fontSize: 30)),
    );
  }

  static String _emojiFor(String id) {
    switch (id) {
      case 'rookie':
        return '🌱';
      case 'guess_master':
        return '🎯';
      case 'color_master':
        return '🎨';
      case 'puzzle_master':
        return '🧩';
      case 'fruit_hero':
        return '🦸';
      case 'memory_champ':
        return '🏆';
      case 'streak_3':
        return '🔥';
      case 'streak_7':
        return '⚡';
      case 'star_collector':
        return '⭐';
      case 'fruit_hunter':
        return '🌟';
      case 'sweet_sound':
        return '🎵';
      case 'benefit_buddy':
        return '💚';
      case 'perfectionist':
        return '💎';
      case 'centurion':
        return '👑';
      case 'apple_master':
        return '🍎';
      default:
        return '🏅';
    }
  }
}

class _EmptyBadgesHint extends StatelessWidget {
  const _EmptyBadgesHint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: AppRadius.all(AppRadius.lg),
      ),
      alignment: Alignment.center,
      child: Text(
        '🌱  Mulai bermain untuk dapat lencana!',
        style: AppTypography.bodySm,
      ),
    );
  }
}
