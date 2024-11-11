import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';

class Article extends StatelessWidget {
  final int indice;
  const Article({required this.indice, super.key});

  @override
  Widget build(BuildContext context) {
    final Size ecran = MediaQuery.of(context).size;
    final double largeurEcran = ecran.width;

    return MaPage(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10, left: 15),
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
                  Container(
                    margin:
                        const EdgeInsets.only(top: 10, left: 15, bottom: 24),
                    height: 120,
                    width: 360,
                    decoration: BoxDecoration(),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: produits[indice].images.length,
                      itemBuilder: (BuildContext context, int index) {
                        return SizedBox(
                            height: 128,
                            width: 128,
                            child: Image.asset(produits[indice].images[index]));
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 16),
                      child: Text(
                        produits[indice].nom, // Nom de l'article
                        style: Texte.titre,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Informations sur l'article",
                            style: Texte.sousTitre),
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
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              "${produits[indice].prix} FCFA", // Nom de l'article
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
                      margin: EdgeInsets.only(top: 16),
                      decoration: BoxDecoration(
                          color: Couleur.bleu,
                          borderRadius: BorderRadius.circular(5)),
                      height: 48,
                      width: largeurEcran * 0.35,
                      child: TextButton.icon(
                        onPressed: () {},
                        label: Text(
                          "Ajouter au panier",
                          style: Texte.texteBlanc,
                        ),
                        icon: Icon(Icons.shopping_cart),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
