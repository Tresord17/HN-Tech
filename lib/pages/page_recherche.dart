import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/categories_produits.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/widgets/liste_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/style.dart';

class PageRecherche extends StatefulWidget {
  final String query;

  const PageRecherche({super.key, this.query = ""});
  @override
  State<PageRecherche> createState() => _SearchPageState();
}

class _SearchPageState extends State<PageRecherche> {
  List<Produits> resultatsRecherche = [];
  @override
  void initState() {
    super.initState();
    resultatsRecherche = produits
        .where((produit) =>
            produit.nom.toLowerCase().contains(widget.query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return MaPage(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          'Résultats de la recherche "${widget.query}"',
          style: Texte.titre,
        ),
        resultatsRecherche.isEmpty
            ? Text(
                'Aucun resultat ne correspond à votre recherche "${widget.query}"',
                style: TextStyle(color: Couleur.rouge),
              )
            : ListeArticle(
                liste: resultatsRecherche,
                nbreElements: resultatsRecherche.length)
      ],
    ));
  }
}
