import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage { english, urdu, romanUrdu }

class LanguageService extends ChangeNotifier {
  static const _key = 'appLanguage';

  AppLanguage _language = AppLanguage.english;
  AppLanguage get language => _language;

  LanguageService() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved == 'urdu') {
      _language = AppLanguage.urdu;
    } else if (saved == 'romanUrdu') {
      _language = AppLanguage.romanUrdu;
    } else {
      _language = AppLanguage.english;
    }
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage lang) async {
    _language = lang;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    String value;
    switch (lang) {
      case AppLanguage.urdu:
        value = 'urdu';
        break;
      case AppLanguage.romanUrdu:
        value = 'romanUrdu';
        break;
      default:
        value = 'english';
    }
    await prefs.setString(_key, value);
  }

  String get languageLabel {
    switch (_language) {
      case AppLanguage.urdu:
        return 'اردو';
      case AppLanguage.romanUrdu:
        return 'Roman Urdu';
      default:
        return 'English';
    }
  }
}