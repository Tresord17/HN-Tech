import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/liste_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/style.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return MaPage(
      child: Column(
        children: [
          Text(
              "Bienvenu(e) sur notre plateforme de eComerce HN TECH spécialisé dans la vente des appareils et equipements informatiques"),
          SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textAlign: TextAlign.left,
                "Produits Populaires",
                style: Texte.titre,
              ),
              SizedBox(
                height: 20,
              ),
              ListeArticle(liste: produits, nbreElements: 10)
            ],
          )
        ],
      ),
      //Bouton pour remonter en haut de la page
    );
  }
}
