import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/haptics.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import 'about_screen.dart';
import 'parents_corner_screen.dart';
import 'premium_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _version = AppConstants.version;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final PackageInfo info = await PackageInfo.fromPlatform();
      if (mounted) setState(() => _version = info.version);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final settingsCtrl = ref.read(settingsProvider.notifier);
    final AppLocalizations l = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l.t('settings.title')),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          _Section(title: l.t('settings.section.sound'), children: <Widget>[
            _SliderTile(
              icon: Icons.music_note_rounded,
              label: l.t('settings.music'),
              value: settings.musicVolume,
              onChanged: (double v) {
                settingsCtrl.setMusicVolume(v);
                ref.read(soundProvider).setBgmVolume(v);
              },
            ),
            _SliderTile(
              icon: Icons.graphic_eq_rounded,
              label: l.t('settings.sfx'),
              value: settings.sfxVolume,
              onChanged: (double v) {
                settingsCtrl.setSfxVolume(v);
                ref.read(soundProvider).setSfxVolume(v);
              },
            ),
            _SliderTile(
              icon: Icons.record_voice_over_rounded,
              label: l.t('settings.narration'),
              value: settings.narrationVolume,
              onChanged: (double v) {
                settingsCtrl.setNarrationVolume(v);
                ref.read(soundProvider).setNarrationVolume(v);
              },
            ),
          ]),
          _Section(title: l.t('settings.section.display'), children: <Widget>[
            _SwitchTile(
              icon: Icons.vibration_rounded,
              label: l.t('settings.haptics'),
              value: settings.hapticsEnabled,
              onChanged: (bool v) {
                settingsCtrl.setHaptics(v);
                Haptics.setEnabled(v);
              },
            ),
            _SwitchTile(
              icon: Icons.auto_awesome_rounded,
              label: l.t('settings.animations'),
              value: settings.fullAnimations,
              onChanged: settingsCtrl.setFullAnimations,
            ),
            _PillsTile(
              label: l.t('settings.theme'),
              options: <_PillOpt>[
                _PillOpt(l.t('settings.theme.light'), 'light'),
                _PillOpt(l.t('settings.theme.dark'), 'dark'),
                _PillOpt(l.t('settings.theme.system'), 'system'),
              ],
              selected: switch (settings.themeMode) {
                ThemeMode.dark => 'dark',
                ThemeMode.system => 'system',
                ThemeMode.light => 'light',
              },
              onSelect: (String v) {
                settingsCtrl.setThemeMode(switch (v) {
                  'dark' => ThemeMode.dark,
                  'system' => ThemeMode.system,
                  _ => ThemeMode.light,
                });
              },
            ),
            _PillsTile(
              label: l.t('settings.locale'),
              options: <_PillOpt>[
                _PillOpt(l.t('settings.locale.id'), 'id'),
                _PillOpt(l.t('settings.locale.en'), 'en'),
              ],
              selected: settings.localeCode,
              onSelect: (String v) {
                settingsCtrl.setLocale(v);
                ref.read(soundProvider).setLocale(v);
              },
            ),
          ]),
          _Section(title: l.t('settings.section.game'), children: <Widget>[
            _PillsTile(
              label: l.t('settings.difficulty'),
              options: <_PillOpt>[
                _PillOpt(l.t('diff.easy'), AppConstants.diffEasy),
                _PillOpt(l.t('diff.medium'), AppConstants.diffMedium),
                _PillOpt(l.t('diff.hard'), AppConstants.diffHard),
              ],
              selected: settings.defaultDifficulty,
              onSelect: settingsCtrl.setDifficulty,
            ),
            _SwitchTile(
              icon: Icons.timer_rounded,
              label: l.t('settings.timer'),
              value: settings.timerEnabled,
              onChanged: settingsCtrl.setTimerEnabled,
            ),
          ]),
          _Section(
            title: l.t('settings.section.screen_time'),
            children: <Widget>[
              _PillsTile(
                label: l.t('settings.section.screen_time'),
                options: <_PillOpt>[
                  _PillOpt(l.t('settings.screen_time_15'), '15'),
                  _PillOpt(l.t('settings.screen_time_30'), '30'),
                  _PillOpt(l.t('settings.screen_time_45'), '45'),
                  _PillOpt(l.t('settings.screen_time_60'), '60'),
                  _PillOpt(l.t('settings.screen_time_unlimited'), '0'),
                ],
                selected: '${settings.screenTimeMinutes}',
                onSelect: (String v) =>
                    settingsCtrl.setScreenTime(int.parse(v)),
              ),
            ],
          ),
          _Section(title: l.t('settings.section.privacy'), children: <Widget>[
            _ActionTile(
              icon: Icons.policy_rounded,
              label: l.t('settings.privacy_policy'),
              onTap: () =>
                  launchUrl(Uri.parse(AppConstants.privacyPolicyUrl)),
            ),
            _ActionTile(
              icon: Icons.gavel_rounded,
              label: l.t('settings.terms'),
              onTap: () => launchUrl(Uri.parse(AppConstants.termsUrl)),
            ),
            _ActionTile(
              icon: Icons.delete_forever_rounded,
              label: l.t('settings.delete_data'),
              onTap: () => _confirmDeleteData(context),
            ),
          ]),
          _Section(title: l.t('settings.section.about'), children: <Widget>[
            _ActionTile(
              icon: Icons.workspace_premium_rounded,
              label: l.t('premium.title'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                    builder: (BuildContext _) => const PremiumScreen()),
              ),
            ),
            _ActionTile(
              icon: Icons.family_restroom_rounded,
              label: l.t('parents.title'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                    builder: (BuildContext _) =>
                        const ParentsCornerScreen()),
              ),
            ),
            _ActionTile(
              icon: Icons.star_rate_rounded,
              label: l.t('settings.rate'),
              onTap: () async {
                final InAppReview r = InAppReview.instance;
                if (await r.isAvailable()) {
                  r.requestReview();
                }
              },
            ),
            _ActionTile(
              icon: Icons.share_rounded,
              label: l.t('settings.share'),
              onTap: () => Share.share(
                'Coba ${AppConstants.appName} — ${AppConstants.playStoreUrl}',
              ),
            ),
            _ActionTile(
              icon: Icons.info_outline_rounded,
              label: '${l.t('settings.version')} $_version',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                    builder: (BuildContext _) => const AboutScreen()),
              ),
            ),
          ]),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteData(BuildContext context) async {
    final AppLocalizations l = AppLocalizations.of(context);
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext _) => AlertDialog(
        title: Text(l.t('settings.delete_data')),
        content: Text(l.t('settings.delete_data')),
        actions: <Widget>[
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.t('common.cancel'))),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.t('common.ok'))),
        ],
      ),
    );
    if (confirm == true) {
      await ref.read(storageProvider).clear();
      if (!mounted) return;
      Navigator.of(context).popUntil((Route<dynamic> r) => r.isFirst);
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.all(AppRadius.lg),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: AppTypography.titleLg),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        ),
      );
}

class _SliderTile extends StatelessWidget {
  const _SliderTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });
  final IconData icon;
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: <Widget>[
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: AppTypography.bodyMd),
                Slider(
                  value: value.clamp(0, 1),
                  onChanged: onChanged,
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: <Widget>[
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: AppTypography.bodyMd)),
          Switch(
              value: value, onChanged: onChanged, activeColor: AppColors.primary),
        ],
      ),
    );
  }
}

class _PillOpt {
  _PillOpt(this.label, this.value);
  final String label;
  final String value;
}

class _PillsTile extends StatelessWidget {
  const _PillsTile({
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelect,
  });
  final String label;
  final List<_PillOpt> options;
  final String selected;
  final void Function(String) onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label,
              style: AppTypography.bodyMd
                  .copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options
                .map((_PillOpt o) => GestureDetector(
                      onTap: () => onSelect(o.value),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected == o.value
                              ? AppColors.primary
                              : AppColors.surfaceVariant,
                          borderRadius: AppRadius.all(AppRadius.full),
                        ),
                        child: Text(
                          o.label,
                          style: AppTypography.labelMd.copyWith(
                            color: selected == o.value
                                ? Colors.white
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.all(AppRadius.sm),
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          children: <Widget>[
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: AppTypography.bodyMd)),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}
