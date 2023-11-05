import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/language.dart';

class AppLocalizations {
  AppLocalizations();
  static final AppLocalizations _instance = AppLocalizations._internal();
  //AppLocalizations? current;

  AppLocalizations._internal();

  static AppLocalizations? of(context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  Map<String, String> _localizedStrings = {};
  Map<String, String> _telugulocalizedStrings = {};
  String curretnLang = "en";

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

    _telugulocalizedStrings =
        jsonMap.map((key, value) => MapEntry(key, value.toString()));

    return true;
  }

  String? translate(String key) {
    if (curretnLang == "te") {
      return _telugulocalizedStrings[key];
    } else {
      return _localizedStrings[key];
    }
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
    // AppLocalizations localizations = AppLocalizations(locale);
    AppLocalizations._instance.curretnLang = locale.languageCode;
    await locale.languageCode == 'te'
        ? AppLocalizations._instance.teluguJson()
        : AppLocalizations._instance.englishJson();
    return AppLocalizations._instance;
  }

  // Future<AppLocalizations> teluguload(Locale locale) async {
  //   AppLocalizations localizations = AppLocalizations(locale);
  //   await localizations.teluguload();
  //   return localizations;
  // }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
