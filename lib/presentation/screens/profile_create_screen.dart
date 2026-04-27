import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/fruit_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/background_orbs.dart';
import 'home_screen.dart';

class ProfileCreateScreen extends ConsumerStatefulWidget {
  const ProfileCreateScreen({super.key});

  @override
  ConsumerState<ProfileCreateScreen> createState() =>
      _ProfileCreateScreenState();
}

class _ProfileCreateScreenState extends ConsumerState<ProfileCreateScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  String _avatar = 'apple';
  int _age = 4;

  static const List<String> _avatarPool = <String>[
    'apple', 'banana', 'orange', 'mango',
    'watermelon', 'pineapple', 'grape', 'strawberry',
    'blueberry', 'kiwi', 'avocado', 'dragon',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final String name = _nameCtrl.text.trim();
    if (name.isEmpty) return;
    await ref.read(profilesProvider.notifier).create(
          name: name,
          avatarFruitId: _avatar,
          age: _age,
        );
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (BuildContext _) => const HomeScreen()),
      (Route<void> _) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: BackgroundOrbs()),
          SafeArea(
            child: Column(
              children: <Widget>[
                _Header(title: l.t('profile.create')),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(l.t('profile.avatar'),
                            style: AppTypography.titleLg),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: _avatarPool
                              .map((String id) => _AvatarTile(
                                    fruitId: id,
                                    selected: _avatar == id,
                                    onTap: () => setState(() => _avatar = id),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 24),
                        Text(l.t('profile.name'),
                            style: AppTypography.titleLg),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _nameCtrl,
                          textCapitalization: TextCapitalization.words,
                          style: AppTypography.titleLg,
                          decoration: InputDecoration(
                            hintText: l.t('profile.name'),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(l.t('profile.age'),
                            style: AppTypography.titleLg),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          children: List<Widget>.generate(6, (int i) {
                            final int age = i + 2; // 2..7
                            final bool sel = age == _age;
                            return GestureDetector(
                              onTap: () => setState(() => _age = age),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18, vertical: 10),
                                decoration: BoxDecoration(
                                  color: sel
                                      ? AppColors.primary
                                      : AppColors.surface,
                                  borderRadius:
                                      AppRadius.all(AppRadius.full),
                                  border: Border.all(
                                    color: sel
                                        ? AppColors.primary
                                        : AppColors.border,
                                    width: 2,
                                  ),
                                ),
                                child: Text(
                                  '$age',
                                  style: AppTypography.labelLg.copyWith(
                                    color: sel
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: BouncyButton(
                    label: l.t('profile.save'),
                    expand: true,
                    onPressed: _save,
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
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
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
          Text(title, style: AppTypography.headlineMd),
        ],
      ),
    );
  }
}

class _AvatarTile extends StatelessWidget {
  const _AvatarTile({
    required this.fruitId,
    required this.selected,
    required this.onTap,
  });

  final String fruitId;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final FruitData f = FruitConstants.byId(fruitId);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 76,
        height: 76,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: AppShadows.soft,
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
            width: 4,
          ),
        ),
        alignment: Alignment.center,
        child: Text(f.emoji, style: const TextStyle(fontSize: 38)),
      ),
    );
  }
}
