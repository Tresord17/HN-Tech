import 'dart:math' show Random;
import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/article.dart';
import 'package:hn_tech/widgets/style.dart';

// Fonction pour générer des indices uniques et aléatoires
List<int> indices(int length, int count) {
  var random = Random();
  var indices = List<int>.generate(length, (i) => i)..shuffle(random);
  return indices.take(count).toList();
}

class VoirAussi extends StatelessWidget {
  const VoirAussi({super.key});

  @override
  Widget build(BuildContext context) {
    const int itemCount = 2; // Nombre d'éléments à afficher
    final randomIndices = indices(produits.length, itemCount);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("VOIR AUSSI", style: Texte.titre),
          const SizedBox(height: 16.0),
          SizedBox(
            height: 180,
            child: ListView.separated(
              itemCount: randomIndices.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return VoirElement(indice: randomIndices[index]);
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

class VoirElement extends StatelessWidget {
  final int indice;
  const VoirElement({super.key, required this.indice});

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    final double imageSize = 100 + largeurEcran * 0.02;

    return InkWell(
      borderRadius: BorderRadius.circular(5),
      hoverColor: Couleur.bleuClair,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => Article(indice: indice, liste: produits)),
        );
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
              produits[indice].images[0], // Image de l'article'
            ),
          ),
          Text(
            produits[indice].nom,
            style: Texte.texteNormal,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
