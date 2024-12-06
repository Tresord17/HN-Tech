import 'dart:math' show Random;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/widgets/style.dart';

// Fonction pour générer des indices uniques et aléatoires
List<int> indicesExclusifs(int length, int count, int excluIndex) {
  var random = Random();
  var indices = List<int>.generate(length, (i) => i)..remove(excluIndex);
  indices.shuffle(random);
  return indices.take(count).toList();
}

class VoirAussi extends StatelessWidget {
  final Produits produitActuel;
  final List<Produits> liste;

  const VoirAussi(
      {super.key, required this.produitActuel, required this.liste});

  @override
  Widget build(BuildContext context) {
    const int itemCount = 3; // Nombre d'éléments à afficher
    final int excluIndex = liste.indexWhere((p) => p.id == produitActuel.id);

    // Obtenir les indices aléatoires en excluant le produit actuel
    final randomIndices = indicesExclusifs(liste.length, itemCount, excluIndex);

    final double largeurEcran = MediaQuery.of(context).size.width;
    double imageSize = 100 + largeurEcran * 0.02;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("VOIR AUSSI", style: Texte.titre(context)),
          const SizedBox(height: 4),
          SizedBox(
            height: 160 + largeurEcran * 0.02,
            child: ListView.separated(
              itemCount: randomIndices.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final produit = liste[randomIndices[index]];
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(5),
                    onTap: () {
                      context.push(
                          '/catalogue/${produit.nom.replaceAll(" ", "_").toLowerCase()}',
                          extra: produit);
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
                            produit.images[0], // Image de l'article
                          ),
                        ),
                        Text(
                          produit.nom,
                          style: Texte.texteNormal(context),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(
                width: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
