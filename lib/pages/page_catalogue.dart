import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/widgets/liste_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/style.dart';

class PageCatalogue extends StatelessWidget {
  const PageCatalogue({super.key});

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    return MaPage(
      child: Column(
        children: [
          Text(
            "Notre catalogue chez HN Tech par categorie",
            style:
                Texte.sousTitre.copyWith(fontSize: (12 + largeurEcran * 0.01)),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            padding: EdgeInsets.only(top: 2),
            height: 512,
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (BuildContext context, int indice) {
                return CategorieArticles(indice: indice);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CategorieArticles extends StatelessWidget {
  const CategorieArticles({super.key, required this.indice});
  final int indice;

  @override
  Widget build(BuildContext context) {
    List<Categories> categoriesAcceuil = categories;
    List<Produits> produitsCategorie = produits
        .where((produits) => produits.categorie == categoriesAcceuil[indice].id)
        .toList();
    if (produitsCategorie.length > 5) {
      produitsCategorie.length = 5;
    }
    // final double largeurEcran = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
                gradient: Couleur.bleuDegrade,
                borderRadius: BorderRadius.circular(5)),
            child: TextButton(
              onPressed: () {},
              child: Text(
                categoriesAcceuil[indice].nom,
                textAlign: TextAlign.center,
                style: Texte.texteBlanc.copyWith(fontSize: 20),
                overflow: TextOverflow.ellipsis,
              ),
            )),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 2),
          height: 512,
          child: ListeArticle(liste: produitsCategorie),
        )
      ],
    );
  }
}
