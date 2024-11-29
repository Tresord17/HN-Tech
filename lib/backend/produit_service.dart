import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';

class DetailsProduitsPage extends StatelessWidget {
  final Produits produit;
  final VoidCallback onDelete;

  const DetailsProduitsPage({
    super.key,
    required this.produit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails du produit"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                produit.images[0],
                height: 100,
                width: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              produit.nom,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(produit.description),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Naviguer vers une page de modification
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text("Modifier"),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    _confirmerSuppression(context);
                  },
                  icon: const Icon(Icons.delete),
                  label: const Text("Supprimer"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _confirmerSuppression(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmer la suppression"),
        content: Text("Voulez-vous vraiment supprimer ${produit.nom} ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Annuler
            child: const Text("Annuler"),
          ),
          TextButton(
            onPressed: () {
              onDelete(); // Appelle la fonction de suppression
              Navigator.pop(context); // Fermer le dialogue
              Navigator.pop(context); // Retour à la liste
            },
            child: const Text("Supprimer"),
          ),
        ],
      ),
    );
  }
}
