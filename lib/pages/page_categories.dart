import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/widgets/style.dart';

class PageCategories extends StatelessWidget {
  const PageCategories({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenir la largeur et la hauteur de l'ecran actuel
    double largeurEcran = MediaQuery.of(context).size.width;
    return SizedBox(
      height: 100,
      child: ListView.separated(
        //Affichage des categories populaires
        // scrollDirection: Axis.horizontal,
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => SizedBox(
          width: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(125)),
              hoverColor:
                  largeurEcran > 800 ? Couleur.jaune : Colors.transparent,
              onTap: () {
                // final route = liste[index].categorie == "Recette"
                //     ? Recette(indice: index, liste: liste)
                //     : Astuce(indice: index, liste: liste);
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => route));
              },
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        //Cercle devant contenir les images de miniature
                        width: 140 + largeurEcran * 0.003,
                        height: 140 + largeurEcran * 0.003,
                        decoration: const BoxDecoration(
                            border: Border.symmetric(
                          vertical: BorderSide(
                              width: 2,
                              color: Couleur.bleu,
                              style: BorderStyle.solid),
                        )),
                        child: Image.asset(
                          fit: BoxFit.fitHeight,
                          //Image de la recette ou de l'astuce
                          categories[index].image[1],
                        )),
                    Text(categories[index].nom),
                  ]));
        },
      ),
    );
  }
}
