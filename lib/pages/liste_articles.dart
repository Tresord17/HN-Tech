import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/widgets/style.dart';

class ListeArticle extends StatelessWidget {
  const ListeArticle({
    super.key,
    required this.largeurEcran,
  });

  final double largeurEcran;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 720,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5, crossAxisSpacing: 10, mainAxisSpacing: 20),
        itemCount: produits.length,
        itemBuilder: (context, int index) => InkWell(
            onTap: () {},
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Image.asset(
                //Image de l'article
                produits[index].images[0],
              ),
              Text(
                //Nom de l'article
                produits[index].nom,
                style: Texte.titre,
              ),
              Text(
                "${produits[index].prix} FCFA",
                style: Texte.prix,
              ),
              //Affichage de la reduction
              if (produits[index].prix < produits[index].prixBase)
                Row(
                  children: [
                    Text("${produits[index].prixBase} FCFA",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough)),
                    SizedBox(width: 12),
                    Text(
                      "${(produits[index].prix) / (produits[index].prixBase) * 100}%",
                      style: TextStyle(
                          backgroundColor: Couleur.jaune,
                          fontSize: 18,
                          color: Couleur.bleu),
                    )
                  ],
                )
              else
                SizedBox(),
            ])),
      ),
    );
  }
}
