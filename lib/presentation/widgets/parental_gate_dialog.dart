import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/haptics.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../l10n/app_localizations.dart';

/// Math-challenge parental gate. Shows a random a+b problem to verify an
/// adult is the one tapping. Returns true on success, false on cancel.
class ParentalGateDialog extends StatefulWidget {
  const ParentalGateDialog({super.key});

  static Future<bool> show(BuildContext context) async {
    final bool? r = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext _) => const ParentalGateDialog(),
    );
    return r == true;
  }

  @override
  State<ParentalGateDialog> createState() => _ParentalGateDialogState();
}

class _ParentalGateDialogState extends State<ParentalGateDialog> {
  late int _a;
  late int _b;
  final TextEditingController _ctrl = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _generate();
  }

  void _generate() {
    final Random r = Random();
    _a = 3 + r.nextInt(7); // 3-9
    _b = 4 + r.nextInt(8); // 4-11
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _check() {
    final int? value = int.tryParse(_ctrl.text.trim());
    if (value == _a + _b) {
      Navigator.of(context).pop(true);
    } else {
      Haptics.medium();
      setState(() {
        _error = AppLocalizations.of(context).t('settings.gate.wrong');
        _ctrl.clear();
        _generate();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.all(AppRadius.xl),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 32),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.lock_rounded,
                size: 48, color: AppColors.primary),
            const SizedBox(height: 12),
            Text(
              l.t('settings.gate.title'),
              style: AppTypography.headlineMd,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              l.t('settings.gate.q')
                  .replaceFirst('{a}', '$_a')
                  .replaceFirst('{b}', '$_b'),
              style: AppTypography.titleLg,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _ctrl,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              autofocus: true,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: AppTypography.headlineLg,
              onSubmitted: (_) => _check(),
              decoration: InputDecoration(
                hintText: '?',
                errorText: _error,
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 18),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: <Widget>[
                Expanded(
                  child: BouncyButton(
                    label: l.t('common.cancel'),
                    color: AppColors.textTertiary,
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BouncyButton(
                    label: l.t('common.ok'),
                    onPressed: _check,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
