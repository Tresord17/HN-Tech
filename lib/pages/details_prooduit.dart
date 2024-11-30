import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:hn_tech/widgets/voir_aussi.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class PageDetailsProduit extends StatelessWidget {
  final Produits produit;
  const PageDetailsProduit(
      {required this.produit, super.key, required String nom});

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
                    ImagesArticle(produit: produit),
                    const SizedBox(width: 20),
                    DetailsArticle(produit: produit),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImagesArticle(produit: produit),
                    SizedBox(
                      height: 16,
                    ),
                    DetailsArticle(produit: produit)
                  ],
                ),
          VoirAussi(liste: produits)
        ],
      ),
    );
  }
}

class ImagesArticle extends StatelessWidget {
  const ImagesArticle({super.key, required this.produit});
  final Produits produit;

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
                produit.images[0],
              ),
            ),
          ),
          produit.images.length > 1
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
                    itemCount: produit.images.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () {},
                        child: SizedBox(
                            height: 128,
                            width: 128,
                            child: Image.asset(produit.images[index])),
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
  DetailsArticle({super.key, required this.produit});
  final formatPrix = NumberFormat("#,##0", "fr_FR");

  final Produits produit;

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
              produit.nom, // Nom de l'article
              style: Texte.titre,
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Informations sur l'article", style: Texte.sousTitre),
            Text(
              produit.description,
              style: Texte.description,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("${formatPrix.format(produit.prix)} FCFA", // Nom de l'article
              style: Texte.prix.copyWith(
                  fontSize: 18 + largeurEcran * 0.01,
                  fontFamily: "RobotoBlack")),
          const SizedBox(width: 25), //Affichage de la reduction
          if (produit.prix < produit.prixBase)
            Reduction(
              produit: produit,
            )
          else
            SizedBox(),
        ]),
        SizedBox(height: 8),
        Tooltip(
          message: "Ajouter le produit ${produit.nom} au panier",
          child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  backgroundColor: Couleur.bleu,
                  overlayColor: Couleur.bleuClair,
                  elevation: 8,
                  minimumSize: Size(
                      largeurEcran > 700 ? largeurEcran * 0.5 : double.infinity,
                      48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                    Radius.circular(8),
                  ))),
              onPressed: () {
                Provider.of<CartProvider>(context, listen: false)
                    .ajouterPanier(produit);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    duration: Durations.long1,
                    content: Text("Produit ajouté au panier avec succes")));
              },
              icon: Icon(
                Icons.shopping_cart,
                color: Colors.white,
              ),
              label: Text(
                "Ajouter au panier",
                style: Texte.sousTitre.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              )),
        )
      ],
    );
  }
}
