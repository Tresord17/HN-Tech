import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/style.dart';

class Themes {
  static var themeClair = ThemeData(
    scaffoldBackgroundColor: const Color.fromARGB(255, 236, 245, 255),
    useMaterial3: true,
    fontFamily: "Roboto",
    brightness: Brightness.light,
    primaryColor: Couleur.bleu,
    iconTheme: IconThemeData(size: 32),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        foregroundColor: Colors.white,
        iconSize: 28,
        backgroundColor: Couleur.bleu),
    iconButtonTheme: const IconButtonThemeData(
        style: ButtonStyle(
            iconColor: WidgetStatePropertyAll(Colors.white),
            iconSize: WidgetStatePropertyAll(28),
            backgroundColor: WidgetStatePropertyAll(Couleur.bleu))),
    textButtonTheme: const TextButtonThemeData(
        style: ButtonStyle(
            overlayColor: WidgetStatePropertyAll(Couleur.bleu20),
            iconColor: WidgetStatePropertyAll(Colors.white))),
  );
  static final themeSombre = ThemeData(
    useMaterial3: true,
    fontFamily: "Roboto",
    brightness: Brightness.dark,
    primaryColor: Couleur.bleu,
    iconTheme: IconThemeData(size: 32),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        foregroundColor: Colors.white,
        iconSize: 28,
        backgroundColor: Couleur.bleu),
    iconButtonTheme: const IconButtonThemeData(
        style: ButtonStyle(
            iconColor: WidgetStatePropertyAll(Colors.white),
            iconSize: WidgetStatePropertyAll(28),
            backgroundColor: WidgetStatePropertyAll(Couleur.bleu))),
    textButtonTheme: const TextButtonThemeData(
        style: ButtonStyle(
            overlayColor: WidgetStatePropertyAll(Couleur.bleuFonce),
            iconColor: WidgetStatePropertyAll(Colors.white))),
  );
}
