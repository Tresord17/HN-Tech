import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/widgets/style.dart'; // Assurez-vous que RouteGenerator est importé

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Récupérer l'utilisateur actuellement connecté
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;

  @override
  void initState() {
    super.initState();
    // Initialiser l'utilisateur
    _user = _auth.currentUser;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Mes informations",
          style: Texte.entete,
        ),
        backgroundColor: Couleur.bleu,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () async {
              // Déconnexion
              await _auth.signOut();
              context.go('/login');
              // Navigator.pushReplacementNamed(context, RouteGenerator.login);
            },
          ),
        ],
      ),
      body: _user == null
          ? const Center(
              child:
                  CircularProgressIndicator()) // Afficher un indicateur de chargement si l'utilisateur est null
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informations personnelles',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nom : ${_user?.displayName ?? "Non disponible"}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Email : ${_user?.email ?? "Non disponible"}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }
}
