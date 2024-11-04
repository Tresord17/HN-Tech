import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_accueil.dart';

class RouteGenerator {
  static const String pageAccueil = "/";
  static const String articles = "/articles";
  static const String article = "/article";
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case pageAccueil:
        return MaterialPageRoute(builder: (_) => const PageAccueil());
      default:
        throw const FormatException("Route non trouvé");
    }
  }
}
