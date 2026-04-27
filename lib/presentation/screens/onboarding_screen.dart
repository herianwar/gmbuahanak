import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/background_orbs.dart';
import '../widgets/mascot_apo.dart';
import 'profile_select_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pc = PageController();
  int _idx = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref
        .read(storageProvider)
        .setBool(AppConstants.prefsKeyOnboarded, true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
          builder: (BuildContext _) => const ProfileSelectScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);

    final List<_OnbPage> pages = <_OnbPage>[
      _OnbPage(
        title: l.t('onb.title.1'),
        subtitle: l.t('onb.subtitle.1'),
        bg: AppColors.modeGuess,
        body: const MascotApo(size: 220, state: MascotState.wave),
      ),
      _OnbPage(
        title: l.t('onb.title.2'),
        subtitle: l.t('onb.subtitle.2'),
        bg: AppColors.modeColor,
        body: _GamesPreview(),
      ),
      _OnbPage(
        title: l.t('onb.title.3'),
        subtitle: l.t('onb.subtitle.3'),
        bg: AppColors.modeSound,
        body: const MascotApo(size: 220, state: MascotState.cheer),
      ),
    ];

    final bool last = _idx == pages.length - 1;

    return Scaffold(
      body: Stack(
        children: <Widget>[
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    pages[_idx].bg.withValues(alpha: 0.20),
                    AppColors.background,
                    pages[_idx].bg.withValues(alpha: 0.10),
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: BackgroundOrbs()),
          SafeArea(
            child: Column(
              children: <Widget>[
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: _finish,
                    child: Text(
                      l.t('onb.skip'),
                      style: AppTypography.labelLg.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pc,
                    itemCount: pages.length,
                    onPageChanged: (int i) => setState(() => _idx = i),
                    itemBuilder: (BuildContext _, int i) {
                      final _OnbPage p = pages[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            SizedBox(height: 240, child: p.body),
                            const SizedBox(height: 32),
                            Text(
                              p.title,
                              textAlign: TextAlign.center,
                              style: AppTypography.displayMedium,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              p.subtitle,
                              textAlign: TextAlign.center,
                              style: AppTypography.bodyLg.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                _DotsRow(active: _idx, total: pages.length),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: BouncyButton(
                    label: last ? l.t('onb.start') : l.t('onb.next'),
                    expand: true,
                    onPressed: () {
                      if (last) {
                        _finish();
                      } else {
                        _pc.nextPage(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeOutCubic,
                        );
                      }
                    },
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

class _OnbPage {
  _OnbPage({
    required this.title,
    required this.subtitle,
    required this.bg,
    required this.body,
  });
  final String title;
  final String subtitle;
  final Color bg;
  final Widget body;
}

class _DotsRow extends StatelessWidget {
  const _DotsRow({required this.active, required this.total});
  final int active;
  final int total;

  @override
  Widget build(BuildContext context) {
    const List<String> emojis = <String>['🍎', '🍌', '🍊', '🍇', '🍉', '🥝'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(total, (int i) {
        final bool a = i == active;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: EdgeInsets.all(a ? 8 : 4),
          decoration: BoxDecoration(
            color: a
                ? AppColors.primary.withValues(alpha: 0.15)
                : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Text(
            emojis[i % emojis.length],
            style: TextStyle(fontSize: a ? 22 : 16),
          ),
        );
      }),
    );
  }
}

class _GamesPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: GameConstants.games.take(6).map((GameDescriptor g) {
        return Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            color: g.color,
            borderRadius: AppRadius.all(AppRadius.lg),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: g.color.withValues(alpha: 0.45),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(g.emoji, style: const TextStyle(fontSize: 36)),
        );
      }).toList(),
    );
  }
}
