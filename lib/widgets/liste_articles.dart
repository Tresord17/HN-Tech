import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/categories_produits.dart';
import 'package:hn_tech/pages/article.dart';
import 'package:hn_tech/routes.dart';
import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';

class ListeArticle extends StatefulWidget {
  const ListeArticle({
    super.key,
    required this.liste,
    required this.nbreElements,
  });

  final List<Produits> liste;
  final int nbreElements;

  @override
  State<ListeArticle> createState() => _ListeArticleState();
}

class _ListeArticleState extends State<ListeArticle> {
  _ListeArticleState();
  late List<Produits> liste = widget.liste;
  late int nbreElements = widget.nbreElements;
  @override
  Widget build(BuildContext context) {
    final formatPrix =
        NumberFormat("#,##0", "fr_FR"); //Permet de formater le prix
    double largeurEcran = MediaQuery.of(context).size.width;
    return SizedBox(
      height: 1200,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 320,
            childAspectRatio: 0.68,
            crossAxisSpacing: 8,
            mainAxisSpacing: 32),
        itemCount: nbreElements,
        itemBuilder: (context, index) => Card(
          elevation: 8,
          child: InkWell(
            onTap: () {
              //Accede au produit correspondant
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Article(indice: index)));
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
                      width: 120 + largeurEcran * 0.1,
                      child: Image.asset(
                        //Image de l'article
                        liste[index].images[0],
                      ),
                    ),
                    Text(
                      //Nom de l'article
                      liste[index].nom,
                      style: Texte.sousTitre,
                    ),
                    Text(
                      "${formatPrix.format(liste[index].prix)} FCFA",
                      style: Texte.prix,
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
