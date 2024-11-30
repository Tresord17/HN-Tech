import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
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
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          childAspectRatio: 0.8,
          crossAxisSpacing: 4,
          mainAxisSpacing: 16),
      itemCount: liste.length,
      itemBuilder: (context, index) {
        return Card(
          child: InkWell(
            onTap: () {
              //Accede au produit correspondant
              context.push(
                  '/catalogue/${liste[index].nom.replaceAll(" ", "_").toLowerCase()}',
                  extra: liste[index]);
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOutQuart,
              padding: EdgeInsets.only(left: 16, right: 8, bottom: 16),
              child:
                  Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                SizedBox(
                  height: 20 + largeurEcran * 0.14,
                  child: Image.asset(
                    //Image de l'article
                    liste[index].images[0],
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      //Nom de l'article
                      liste[index].nom,
                      style: Texte.sousTitre.copyWith(
                        fontSize: 12 + largeurEcran * 0.006,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${formatPrix.format(liste[index].prix)} FCFA",
                          style: Texte.prix.copyWith(
                            fontSize: 12 + largeurEcran * 0.0064,
                          ),
                        ),
                        //Affichage de la reduction
                        if (liste[index].prix < liste[index].prixBase)
                          Reduction(produit: liste[index])
                        else
                          SizedBox(),
                      ],
                    ),
                  ],
                ),
              ]),
            ),
          ),
        );
      },
    );
  }
}
