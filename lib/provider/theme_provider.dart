import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/theme.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;
  ThemeData get themeData => _isDark ? Themes.themeSombre : Themes.themeClair;

  void changeTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}
