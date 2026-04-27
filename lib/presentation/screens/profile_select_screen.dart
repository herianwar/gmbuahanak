import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/fruit_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/haptics.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../data/models/profile_model.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/background_orbs.dart';
import '../widgets/parental_gate_dialog.dart';
import 'home_screen.dart';
import 'profile_create_screen.dart';
import 'settings_screen.dart';

class ProfileSelectScreen extends ConsumerWidget {
  const ProfileSelectScreen({super.key});

  Future<void> _openSettings(BuildContext context) async {
    final bool ok = await ParentalGateDialog.show(context);
    if (!ok || !context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
          builder: (BuildContext _) => const SettingsScreen()),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final bool ok = await ParentalGateDialog.show(context);
    if (!ok || !context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
          builder: (BuildContext _) => const ProfileCreateScreen()),
    );
  }

  Future<void> _select(
      BuildContext context, WidgetRef ref, ProfileModel p) async {
    Haptics.light();
    await ref.read(profilesProvider.notifier).setActive(p.id);
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (BuildContext _) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<ProfileModel> profiles = ref.watch(profilesProvider);
    final AppLocalizations l = AppLocalizations.of(context);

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
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          l.t('profile.who'),
                          style: AppTypography.headlineLg,
                        ),
                      ),
                      Material(
                        color: AppColors.surface,
                        shape: const CircleBorder(),
                        elevation: 4,
                        shadowColor: Colors.black.withValues(alpha: 0.18),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => _openSettings(context),
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Icon(Icons.settings_rounded,
                                color: AppColors.textPrimary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      children: <Widget>[
                        ...profiles.map((ProfileModel p) => _ProfileCard(
                              profile: p,
                              onTap: () => _select(context, ref, p),
                              onLongPress: () =>
                                  _confirmDelete(context, ref, p),
                            )),
                        if (profiles.length < 4)
                          _AddProfileCard(
                              onTap: () => _add(context, ref)),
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

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, ProfileModel p) async {
    final bool ok = await ParentalGateDialog.show(context);
    if (!ok || !context.mounted) return;
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext _) => AlertDialog(
        title: Text(p.name),
        content: Text(AppLocalizations.of(context).t('profile.delete')),
        actions: <Widget>[
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(AppLocalizations.of(context).t('common.cancel'))),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(AppLocalizations.of(context).t('profile.delete'))),
        ],
      ),
    );
    if (confirm == true) {
      await ref.read(profilesProvider.notifier).delete(p.id);
    }
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.profile,
    required this.onTap,
    required this.onLongPress,
  });

  final ProfileModel profile;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final FruitData fruit = FruitConstants.byId(profile.avatarFruitId);
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.all(AppRadius.xl),
          boxShadow: AppShadows.soft,
          border: Border.all(color: fruit.color.withValues(alpha: 0.3), width: 3),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[
                    Color.lerp(fruit.color, Colors.white, 0.4)!,
                    fruit.color,
                  ],
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: fruit.color.withValues(alpha: 0.4),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(fruit.emoji, style: const TextStyle(fontSize: 44)),
            ),
            const SizedBox(height: 10),
            Text(
              profile.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.titleLg,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Icon(Icons.star_rounded,
                    color: AppColors.gold, size: 18),
                const SizedBox(width: 4),
                Text('${profile.totalStars}',
                    style: AppTypography.bodyMd.copyWith(
                      color: AppColors.textSecondary,
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AddProfileCard extends StatelessWidget {
  const _AddProfileCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      label: AppLocalizations.of(context).t('profile.add'),
      icon: Icons.add_rounded,
      color: AppColors.textTertiary,
      gradient: const LinearGradient(
        colors: <Color>[Colors.white, AppColors.surfaceVariant],
      ),
      textColor: AppColors.textPrimary,
      height: double.infinity,
      borderRadius: AppRadius.xl,
      onPressed: onTap,
    );
  }
}
