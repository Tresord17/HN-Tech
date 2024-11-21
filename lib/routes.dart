import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_categorie.dart';
import 'package:hn_tech/pages/page_connexion.dart';
import 'package:hn_tech/pages/page_inscription.dart';
import 'package:hn_tech/pages/page_profile.dart';
import 'package:hn_tech/pages/page_recherche.dart';
import 'package:hn_tech/pages/page_panier.dart';

class RouteGenerator {
  static const String pageAccueil = "/";
  static const String recherche = "/recherche";
  static const String article = "/article";
  static const String categorie = "/categorie";
  static const String panier = "/panier";
  static const String login = "/login";
  static const String signup = "/signup";
  static const String profil = "/profil";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case pageAccueil:
        return MaterialPageRoute(builder: (_) => PageAccueil());
      case recherche:
        return MaterialPageRoute(builder: (_) => PageRecherche());
      // case article:
      //   return MaterialPageRoute(builder: (_) => Article(indice: 1));
      // case categorie:
      //   return MaterialPageRoute(builder: (_) => PageCategorie(indice: 1));
      case panier:
        return MaterialPageRoute(builder: (_) => ShoppingCartPage());
      case login:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case signup:
        return MaterialPageRoute(builder: (_) => SignUpPage());
      case profil:
        return MaterialPageRoute(builder: (_) => ProfilePage());

      default:
        throw const FormatException("Route non trouvée");
    }
  }
}
