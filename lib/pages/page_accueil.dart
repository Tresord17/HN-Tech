import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/pages/page_catalogue.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/liste_categories.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return MaPage(
      child: Column(
        children: [
          Text("Bienvenu(e) sur HN Tech"),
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
