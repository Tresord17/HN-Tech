import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:hn_tech/widgets/tri_liste.dart';

class PageCategorie extends StatelessWidget {
  const PageCategorie(
      {super.key, required this.categorie, required String nom});
  final Categories categorie;
  @override
  Widget build(BuildContext context) {
    List<Produits> produitsl = produits;
    List<Produits> produitsCategorie = produitsl
        .where((produit) => produit.categorie == categorie.id)
        .toList();

    return MaPage(
        child: Column(
      children: [
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 4),
          decoration: BoxDecoration(
              gradient: Couleur.bleuDegrade,
              borderRadius: BorderRadius.circular(5)),
          child: Text(
            categorie.nom,
            textAlign: TextAlign.center,
            style: Texte.titre(context).copyWith(color: Colors.white),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        TriElements(liste: produitsCategorie)
      ],
    ));
  }
}
