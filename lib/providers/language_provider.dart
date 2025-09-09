import 'package:flutter/material.dart';
import '../utils/constants.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = 'en';

  String get currentLanguage => _currentLanguage;

  String get languageDisplay => AppConstants.languages[_currentLanguage] ?? 'EN';

  void toggleLanguage() {
    _currentLanguage = _currentLanguage == 'en' ? 'hi' : 'en';
    notifyListeners();
  }

  void setLanguage(String language) {
    if (AppConstants.languages.containsKey(language)) {
      _currentLanguage = language;
      notifyListeners();
    }
  }
}
