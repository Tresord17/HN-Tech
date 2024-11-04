import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/theme.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = Themes.themeClair;
  bool _isDark = false;

  ThemeData get themeData => _themeData;
  bool get isDark => _isDark;

  set theme(ThemeData themeData) {
    isDark ? _themeData = themeData : _themeData != themeData;
    notifyListeners();
  }

  void changeTheme() {
    if (_isDark == true) {
      _themeData = Themes.themeSombre;
      _isDark = false;
    } else {
      _isDark = true;
      _themeData = Themes.themeClair;
    }
  }
}
