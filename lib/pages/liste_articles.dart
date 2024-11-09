import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/categories_produits.dart';
import 'package:hn_tech/widgets/style.dart';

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
    double largeurEcran = MediaQuery.of(context).size.width;
    return SizedBox(
      height: 1200,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: largeurEcran > 700 ? 5 : 2,
            childAspectRatio: 0.68,
            crossAxisSpacing: 8,
            mainAxisSpacing: 32),
        itemCount: nbreElements,
        itemBuilder: (context, nbreElements) => Card(
          elevation: 8,
          child: InkWell(
            onTap: () {},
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
                      height: 256,
                      width: 256,
                      child: Image.asset(
                        //Image de l'article
                        liste[nbreElements].images[0],
                      ),
                    ),
                    Text(
                      //Nom de l'article
                      liste[nbreElements].nom,
                      style: Texte.sousTitre,
                    ),
                    Text(
                      "${liste[nbreElements].prix} FCFA",
                      style: Texte.prix,
                    ),
                    //Affichage de la reduction
                    if (liste[nbreElements].prix < liste[nbreElements].prixBase)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("${liste[nbreElements].prixBase} FCFA",
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Couleur.gris,
                                  decoration: TextDecoration.lineThrough)),
                          SizedBox(width: 16),
                          Text(
                            //Calsul de la reduction
                            "\t${((((liste[nbreElements].prixBase) - (liste[nbreElements].prix)) * 100 / liste[nbreElements].prixBase)).toInt()}%\t",
                            style: TextStyle(
                                backgroundColor: Couleur.jaune,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Couleur.bleu),
                          )
                        ],
                      )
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
