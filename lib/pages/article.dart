import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:hn_tech/widgets/voir_aussi.dart';
import 'package:intl/intl.dart';

class Article extends StatelessWidget {
  final int indice;
  const Article({required this.indice, super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    return MaPage(
      child: Column(
        children: [
          largeurEcran > 700
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ImagesArticle(indice: indice),
                    const SizedBox(width: 20),
                    DetailsArticle(indice: indice),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImagesArticle(indice: indice),
                    SizedBox(
                      height: 16,
                    ),
                    DetailsArticle(indice: indice)
                  ],
                ),
          VoirAussi()
        ],
      ),
    );
  }
}

class ImagesArticle extends StatelessWidget {
  const ImagesArticle({
    super.key,
    required this.indice,
  });

  final int indice;

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    return SizedBox(
      width: 120 + largeurEcran * 0.2,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10, left: 8),
            width: 120 + largeurEcran * 0.2,
            height: (120 + largeurEcran * 0.2) / 1.4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                produits[indice].images[0],
                fit: BoxFit.fill,
              ),
            ),
          ),
          produits[indice].images.length > 1
              ? Container(
                  margin: const EdgeInsets.only(top: 10, left: 15, bottom: 24),
                  height: 64,
                  width: 540,
                  decoration: BoxDecoration(),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        childAspectRatio: 0.6,
                        mainAxisSpacing: 8),
                    itemCount: produits[indice].images.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () {},
                        child: SizedBox(
                            height: 128,
                            width: 128,
                            child: Image.asset(produits[indice].images[index])),
                      );
                    },
                  ),
                )
              : SizedBox()
        ],
      ),
    );
  }
}

class DetailsArticle extends StatelessWidget {
  DetailsArticle({
    super.key,
    required this.indice,
  });
  final formatPrix = NumberFormat("#,##0", "fr_FR");
  final int indice;

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 12),
          child: Align(
            child: Text(
              produits[indice].nom, // Nom de l'article
              style: Texte.titre,
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Informations sur l'article", style: Texte.sousTitre),
            Text(
              produits[indice].description,
              style: Texte.description,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
              "${formatPrix.format(produits[indice].prix)} FCFA", // Nom de l'article
              style: Texte.prix.copyWith(
                  fontSize: 18 + largeurEcran * 0.01,
                  fontFamily: "RobotoBlack")),
          const SizedBox(width: 25), //Affichage de la reduction
          if (produits[indice].prix < produits[indice].prixBase)
            Reduction(
              liste: produits,
              indice: indice,
            )
          else
            SizedBox(),
        ]),
        Container(
          margin: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
              color: Couleur.bleu, borderRadius: BorderRadius.circular(5)),
          height: 48,
          width: largeurEcran * 0.5,
          child: TextButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text("Produit ajouté au panier avec succes")));
            },
            label: Text(
              "Ajouter au panier",
              style: Texte.texteBlanc,
              textAlign: TextAlign.center,
            ),
            icon: Icon(Icons.shopping_cart),
          ),
        )
      ],
    );
  }
}
