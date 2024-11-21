import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/pages/article.dart';

import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';

class ListeArticle extends StatelessWidget {
  const ListeArticle({
    super.key,
    required this.liste,
  });

  final List<Produits> liste;

  @override
  Widget build(BuildContext context) {
    final formatPrix =
        NumberFormat("#,##0", "fr_FR"); //Permet de formater le prix
    double largeurEcran = MediaQuery.of(context).size.width;
    return SizedBox(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 320,
            childAspectRatio: 0.63,
            crossAxisSpacing: 8,
            mainAxisSpacing: 32),
        itemCount: liste.length,
        itemBuilder: (context, index) => Card(
          elevation: 8,
          child: InkWell(
            onTap: () {
              //Accede au produit correspondant
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Article(
                            indice: index,
                            liste: liste,
                          )));
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOutCubic,
              padding: EdgeInsets.only(left: 16, right: 8, bottom: 16),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 120 + largeurEcran * 0.1,
                      // width: 120 + largeurEcran * 0.1,
                      child: Image.asset(
                        //Image de l'article
                        liste[index].images[0],
                      ),
                    ),
                    Text(
                      //Nom de l'article
                      liste[index].nom,
                      style: Texte.sousTitre.copyWith(
                        fontSize: 12 + largeurEcran * 0.006,
                      ),
                    ),
                    Text(
                      "${formatPrix.format(liste[index].prix)} FCFA",
                      style: Texte.prix.copyWith(
                        fontSize: 16 + largeurEcran * 0.006,
                      ),
                    ),
                    //Affichage de la reduction
                    if (liste[index].prix < liste[index].prixBase)
                      Reduction(liste: liste, indice: index)
                    else
                      SizedBox(),
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}
