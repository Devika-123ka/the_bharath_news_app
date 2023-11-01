import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/language.dart';
import '../data/local_storage.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  late Map<String, String> _localizedStrings;
  var en = 'assets/languages/en.json';
  var te = 'assets/languages/te.json';

  Future<bool> englishJson() async {
    final jsonString = await rootBundle.loadString(en);
    final Map<String, dynamic> jsonMap = json.decode(jsonString);

    _localizedStrings =
        jsonMap.map((key, value) => MapEntry(key, value.toString()));

    return true;
  }

  Future<bool> teluguJson() async {
    final jsonString = await rootBundle.loadString(te);
    final Map<String, dynamic> jsonMap = json.decode(jsonString);

    _localizedStrings =
        jsonMap.map((key, value) => MapEntry(key, value.toString()));

    return true;
  }

  String? translate(String key) {
    return _localizedStrings[key];
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationDelegate();
}

class _AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationDelegate();

  @override
  bool isSupported(Locale locale) {
    return Languages.languages
        .map((e) => e.code)
        .toList()
        .contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
 //   final getLanguage = await LocalStorage.getLanguage();
    AppLocalizations localizations = AppLocalizations(locale);
    await locale.languageCode == 'te' ? localizations.teluguJson() : localizations.englishJson();
    return localizations;
}

  // Future<AppLocalizations> teluguload(Locale locale) async {
  //   AppLocalizations localizations = AppLocalizations(locale);
  //   await localizations.teluguload();
  //   return localizations;
  // }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      true;
}
