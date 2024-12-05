import 'package:flutter/material.dart';
import 'package:hn_tech/backend/produit_service.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/widgets/style.dart';

class ListeProduitsPage extends StatelessWidget {
  const ListeProduitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des produits"),
        backgroundColor: Couleur.bleu,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200, // Largeur max de chaque carte
            childAspectRatio: 0.75, // Ratio hauteur/largeur des cartes
            crossAxisSpacing: 16, // Espacement horizontal
            mainAxisSpacing: 16, // Espacement vertical
          ),
          itemCount: produits.length, // Nombre total de produits
          itemBuilder: (context, index) {
            final produit = produits[index]; // Récupération d’un produit

            return Card(
              elevation: 8,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsProduitsPage(
                        produit: produit,
                        onDelete: () {},
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Image.asset(
                        produit.images[0], // Affiche l’image du produit
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      produit.nom, // Affiche le nom du produit
                      style: Texte.sousTitre(context),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${produit.prix} FCFA", // Affiche le prix
                      style: Texte.prix(context),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
