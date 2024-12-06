import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/widgets/liste_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/liste_categories.dart';
import 'package:hn_tech/widgets/style.dart';

class PageCatalogue extends StatelessWidget {
  const PageCatalogue({super.key});

  @override
  Widget build(BuildContext context) {
    return MaPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const ListeCategories(),
          const SizedBox(height: 20),
          Column(
            children: List.generate(
              categories.length,
              (indice) => CategorieArticles(indice: indice),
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
    List<Categories> categoriesAccueil = categories;
    List<Produits> produitsCategorie = produits
        .where((produit) => produit.categorie == categoriesAccueil[indice].id)
        .toList();
    if (produitsCategorie.length > 5) {
      produitsCategorie =
          produitsCategorie.sublist(0, 5); // Limiter à 5 produits
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
                border: Border.symmetric(
                    horizontal: BorderSide(color: Couleur.bleu))),
            child: InkWell(
              onTap: () {
                context.push(
                  '/categorie/${categories[indice].nom.toLowerCase().replaceAll(" ", "_")}',
                  extra: categories[indice],
                );
              },
              child: Text(
                categoriesAccueil[indice].nom,
                textAlign: TextAlign.center,
                style: Texte.titre(context),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            constraints: BoxConstraints(
                maxHeight:
                    400), // Ajuster la hauteur pour un espace de scroll suffisant
            child: ListeArticle(liste: produitsCategorie),
          ),
        ],
      ),
    );
  }
}
