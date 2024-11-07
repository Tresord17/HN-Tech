import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/search_page.dart';

class RouteGenerator {
  static const String pageAccueil = "/";
  static const String recherche = "/recherche";
  static const String articles = "/articles";
  static const String article = "/article";
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case pageAccueil:
        return MaterialPageRoute(builder: (_) => PageAccueil());
      case recherche:
        return MaterialPageRoute(builder: (_) => PageRecherche());
      default:
        throw const FormatException("Route non trouvé");
    }
  }
}
