import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/style.dart';

class Themes {
  static final themeClair = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: Couleur.bleu,
      iconButtonTheme: const IconButtonThemeData(
          style: ButtonStyle(
              iconColor: WidgetStatePropertyAll(Colors.white),
              backgroundColor: WidgetStatePropertyAll(Couleur.bleu))),
      textButtonTheme: const TextButtonThemeData(
          style: ButtonStyle(iconColor: WidgetStatePropertyAll(Colors.white))));
  static final themeSombre =
      ThemeData(useMaterial3: true, brightness: Brightness.dark);
}
