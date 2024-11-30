import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/backend/produit.dart';
import 'package:hn_tech/widgets/style.dart';

class PageVendeur extends StatelessWidget {
  const PageVendeur({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tableau de bord vendeur',
          style: Texte.entete,
        ),
        backgroundColor: Couleur.bleu,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Gérer les notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Gérer les paramètres
            },
          ),
          IconButton(
              onPressed: () {
                context.push('/');
              },
              icon: const Icon(Icons.home))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenue dans votre espace vendeur',
              style: Texte.titre,
            ),
            const SizedBox(height: 8),
            Text(
              'Ici, vous pouvez gérer vos produits, consulter vos ventes et accéder à d’autres fonctionnalités.',
              style: Texte.texteNormal,
            ),
            const SizedBox(height: 24),
            // Exemple de carte pour une fonctionnalité
            Expanded(
              child: GridView.count(
                crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildFeatureCard(
                    context,
                    title: 'Produits',
                    description: 'Ajoutez, modifiez ou supprimez vos produits.',
                    icon: Icons.shopping_cart,
                    color: Couleur.bleuClair,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ListeProduitsPage(),
                        ),
                      );
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    title: 'Commandes',
                    description: 'Consultez les commandes de vos clients.',
                    icon: Icons.list_alt,
                    color: Couleur.jaune,
                    onTap: () {
                      // Action pour voir les commandes
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    title: 'Statistiques',
                    description: 'Analysez vos ventes et vos performances.',
                    icon: Icons.bar_chart,
                    color: Couleur.rouge,
                    onTap: () {
                      // Action pour afficher les statistiques
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    title: 'Messages',
                    description: 'Communiquez avec vos clients.',
                    icon: Icons.message,
                    color: Couleur.gris,
                    onTap: () {
                      // Action pour gérer les messages
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    title: 'Paramètres',
                    description: 'Configurez votre compte vendeur.',
                    icon: Icons.settings,
                    color: Couleur.bleuFonce,
                    onTap: () {
                      // Action pour accéder aux paramètres
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 20 + largeurEcran * 0.01,
                backgroundColor: color,
                child: Icon(
                  icon,
                  size: 20 + largeurEcran * 0.01,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Texte.sousTitre
                    .copyWith(fontSize: 12 + largeurEcran * 0.004),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: Texte.description
                    .copyWith(fontSize: 10 + largeurEcran * 0.004),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
