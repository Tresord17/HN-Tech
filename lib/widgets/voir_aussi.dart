import 'dart:math' show Random;
import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_accueil.dart';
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
    final double largeurEcran = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "VOIR AUSSI",
            style: Texte.titre.copyWith(
                fontWeight: FontWeight.bold, fontFamily: "RobotoBlack"),
          ),
          const SizedBox(height: 25.0),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListView.builder(itemBuilder: (context, index) {
                return Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: largeurEcran * 0.01),
                    child: VoirElement(indice: randomIndices[index]),
                  ),
                );
              }),
            ],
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
    final Size ecran = MediaQuery.of(context).size;
    final double largeurEcran = ecran.width;
    final double imageSize = 100 + largeurEcran * 0.02;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(imageSize / 2),
          hoverColor: Couleur.jaune,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PageAccueil()),
            );
          },
          child: Container(
            width: imageSize,
            height: imageSize,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                  width: 3, color: Couleur.bleu, style: BorderStyle.solid),
            ),
            child: Image.asset(
              produits[indice].images[1], // Image de la recette ou de l'astuce
              fit: BoxFit.fill,
            ),
          ),
        ),
        Text(
          produits[indice].nom,
          style: Texte.texteNormal.copyWith(
              fontWeight: FontWeight.bold, fontSize: 10 + largeurEcran * 0.01),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
