import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/widgets/style.dart'; // Assurez-vous d'importer ce fichier

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Drawer(
      child: Column(
        children: [
          // Header du Drawer avec les informations de l'utilisateur
          UserAccountsDrawerHeader(
            accountName: Text(
              user?.displayName ?? '',
              style: Texte.entete.copyWith(fontSize: 16), // Taille réduite
            ),
            accountEmail: Text(
              user?.email ?? 'Email non disponible',
              style: Texte.texteNormal.copyWith(fontSize: 12), // Taille réduite
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Couleur.bleu), // Icône plus petite
            ),
            decoration: BoxDecoration(
              color: Couleur.bleu, // Couleur du header
            ),
          ),
          // Menus dans le Drawer
          ListTile(
            leading: Icon(Icons.home, color: Couleur.bleuClair, size: 20), // Icône plus petite
            title: Text(
              'Accueil',
              style: TexteS.entete(context).copyWith(fontSize: 14), // Taille réduite
            ),
            onTap: () {
              context.push('/');
              Navigator.pop(context); // Fermer le Drawer après la sélection
            },
          ),
          ListTile(
            leading: Icon(Icons.shop, color: Couleur.bleuClair, size: 20), // Icône plus petite
            title: Text(
              'Catalogue',
              style: TexteS.entete(context).copyWith(fontSize: 14), // Taille réduite
            ),
            onTap: () {
              context.push('/catalogue');
              Navigator.pop(context); // Fermer le Drawer après la sélection
            },
          ),
          ListTile(
            leading: Icon(Icons.shopping_cart, color: Couleur.bleuClair, size: 20), // Icône plus petite
            title: Text(
              'Panier',
              style: TexteS.entete(context).copyWith(fontSize: 14), // Taille réduite
            ),
            onTap: () {
              context.push('/panier');
              Navigator.pop(context); // Fermer le Drawer après la sélection
            },
          ),
          ListTile(
            leading: Icon(Icons.person, color: Couleur.bleuClair, size: 20), // Icône plus petite
            title: Text(
              'Mon Profil',
              style: TexteS.entete(context).copyWith(fontSize: 14), // Taille réduite
            ),
            onTap: () {
              context.push('/profile');
              Navigator.pop(context); // Fermer le Drawer après la sélection
            },
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app, color: Couleur.bleuClair, size: 20), // Icône plus petite
            title: Text(
              'Se déconnecter',
              style: TexteS.entete(context).copyWith(fontSize: 14), // Taille réduite
            ),
            onTap: () async {
              await FirebaseAuth.instance.signOut(); // Déconnexion
              context.push('/login'); // Redirige vers la page de connexion
              Navigator.pop(context); // Fermer le Drawer après la sélection
            },
          ),
        ],
      ),
    );
  }
}
