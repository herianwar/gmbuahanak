import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_typography.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/mascot_apo.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _version = AppConstants.version;
  String _build = '1';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final PackageInfo info = await PackageInfo.fromPlatform();
      if (mounted) {
        setState(() {
          _version = info.version;
          _build = info.buildNumber;
        });
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.t('settings.section.about'))),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: <Widget>[
          const Center(
              child: MascotApo(size: 160, state: MascotState.cheer)),
          const SizedBox(height: 12),
          Text(AppConstants.appName,
              textAlign: TextAlign.center,
              style: AppTypography.displayLarge),
          const SizedBox(height: 4),
          Text(
            'v$_version ($_build)',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(
                color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          Text(
            l.t('about.made_with_love'),
            textAlign: TextAlign.center,
            style: AppTypography.titleMd,
          ),
          const SizedBox(height: 24),
          _info('🧑‍💻 Pengembang', 'BuahCeria Team'),
          _info('🥗 Konsultan', 'Ahli gizi anak & guru PAUD'),
          _info('🎨 Aset', 'Ikon emoji, ilustrasi vector custom'),
          _info('🎵 Suara', 'Asli BuahCeria + Flutter TTS fallback'),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.email_rounded),
            title: const Text('Email'),
            subtitle: const Text(AppConstants.supportEmail),
            onTap: () => launchUrl(
              Uri.parse('mailto:${AppConstants.supportEmail}'),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.public_rounded),
            title: const Text('Website'),
            subtitle: const Text(AppConstants.websiteUrl),
            onTap: () => launchUrl(Uri.parse(AppConstants.websiteUrl)),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book_rounded),
            title: Text(l.t('settings.licenses')),
            onTap: () => showLicensePage(
              context: context,
              applicationName: AppConstants.appName,
              applicationVersion: _version,
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value) => Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.all(AppRadius.md),
          boxShadow: AppShadows.soft,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
                child: Text(label,
                    style: AppTypography.bodyLg.copyWith(
                      color: AppColors.textSecondary,
                    ))),
            Text(value, style: AppTypography.titleMd),
          ],
        ),
      );
}
