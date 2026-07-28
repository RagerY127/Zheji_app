import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  String _lang = 'cn';

  String get lang => _lang;

  void setLang(String lang) {
    _lang = lang;
    notifyListeners();
  }
}
