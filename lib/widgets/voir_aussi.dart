import 'dart:math' show Random;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/widgets/style.dart';

// Fonction pour générer des indices uniques et aléatoires
List<int> indices(int length, int count) {
  var random = Random();
  var indices = List<int>.generate(length, (i) => i)..shuffle(random);
  return indices.take(count).toList();
}

class VoirAussi extends StatelessWidget {
  const VoirAussi({super.key, required this.liste});
  final List<Produits> liste;
  @override
  Widget build(BuildContext context) {
    const int itemCount = 3; // Nombre d'éléments à afficher
    final randomIndices = indices(produits.length, itemCount);
    final double largeurEcran = MediaQuery.of(context).size.width;
    double imageSize = 100 + largeurEcran * 0.02;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("VOIR AUSSI",
              style: Texte.titre.copyWith(fontSize: 14 + largeurEcran * 0.004)),
          const SizedBox(height: 4),
          SizedBox(
            height: 120 + largeurEcran * 0.2,
            child: ListView.separated(
              itemCount: randomIndices.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(5),
                    onTap: () {
                      context.push(
                          '/catalogue/${liste[index].nom.replaceAll(" ", "_").toLowerCase()}',
                          extra: liste[index]);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: imageSize,
                          height: imageSize,
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Image.asset(
                            produits[index].images[0], // Image de l'article'
                          ),
                        ),
                        Text(
                          produits[index].nom,
                          style: Texte.texteNormal,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(
                width: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
