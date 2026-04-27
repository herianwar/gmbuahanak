import 'package:flutter/material.dart';

import 'strings_en.dart';
import 'strings_id.dart';

/// Lightweight in-tree localization. Two languages, two flat string maps.
/// We avoid `intl` ARB codegen to keep the build pipeline simple.
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supported = <Locale>[
    Locale('id'),
    Locale('en'),
  ];

  static AppLocalizations of(BuildContext context) {
    final AppLocalizations? l =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    return l ?? AppLocalizations(const Locale('id'));
  }

  Map<String, String> get _table =>
      locale.languageCode == 'en' ? stringsEn : stringsId;

  String t(String key) => _table[key] ?? stringsId[key] ?? key;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      <String>['id', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
