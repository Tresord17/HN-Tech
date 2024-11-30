import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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
  Map<String, dynamic>? _userInfo; // Pour stocker les informations de l'utilisateur depuis Firestore

  @override
  void initState() {
    super.initState();
    // Initialiser l'utilisateur
    _user = _auth.currentUser;
    if (_user != null) {
      // Récupérer les informations de l'utilisateur depuis Firestore
      _fetchUserInfo();
    }
  }

  // Récupérer les informations utilisateur depuis Firestore
  Future<void> _fetchUserInfo() async {
    try {
      // Utiliser l'UID de l'utilisateur pour récupérer les informations supplémentaires
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(_user!.uid)
          .get();

      if (userDoc.exists) {
        setState(() {
          _userInfo = userDoc.data() as Map<String, dynamic>;
        });
      } else {
        print("Aucune donnée utilisateur trouvée");
      }
    } catch (e) {
      print("Erreur lors de la récupération des informations utilisateur: $e");
    }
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
              context.push('/login'); // Redirection vers la page de connexion
            },
          ),
        ],
      ),
      body: _user == null || _userInfo == null
          ? const Center(child: CircularProgressIndicator()) // Afficher un indicateur de chargement si l'utilisateur ou les infos sont null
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
                  // const SizedBox(height: 16),
                  // Text(
                  //   'Nom : ${_userInfo?['displayName'] ?? "Non disponible"}', // Utilisation des données Firestore
                  //   style: const TextStyle(fontSize: 18),
                  // ),
                  const SizedBox(height: 8),
                  Text(
                    'Email : ${_user?.email ?? "Non disponible"}', // Utilisation de l'email Firebase
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rôle : ${_userInfo?['role'] ?? "Non défini"}', // Affichage du rôle si disponible
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Date de création du compte : ${_userInfo?['createdAt']?.toDate().toString() ?? "Non disponible"}', // Affichage de la date de création
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }
}
