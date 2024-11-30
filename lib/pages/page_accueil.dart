import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/pages/page_catalogue.dart';
import 'package:hn_tech/pages/page_custum.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return MaPage(
      child: Column(
        children: [
          Text("Bienvenu(e) sur HN Tech"),
          SizedBox(
            height: 20,
          ),
          Container(
            padding: EdgeInsets.only(top: 2),
            height: 1500,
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
