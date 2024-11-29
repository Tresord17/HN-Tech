import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_connexion.dart'; // Importez votre page d'accueil

class AuthService {
  // Cette méthode retourne un StreamBuilder pour gérer l'état de l'utilisateur
  final FirebaseAuth _auth = FirebaseAuth.instance;
   Widget loginService() {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData) {
          return const PageAccueil(); // Si l'utilisateur est connecté, rediriger vers PageAccueil
        } else {
          return const LoginPage(); // Sinon, rediriger vers la page de connexion
        }
      },
    );
  }

  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print('Erreur FirebaseAuth: ${e.code}');
      rethrow;  // Renvoyer l'erreur
    } catch (e) {
      print('Erreur générique: $e');
      rethrow;  // Renvoyer toute autre erreur
    }
  }

  // Méthode pour la création d'un compte utilisateur
  Future<void> signUp(String emailID, String password, String role) async {
    try {
      // Crée un compte utilisateur avec Firebase Auth
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: emailID, password: password);

      // Ajoute des informations supplémentaires dans Firestore
      await FirebaseFirestore.instance
          .collection('users') // Nom de la collection
          .doc(userCredential.user!.uid) // ID utilisateur unique
          .set({
        'email': emailID, // L'email de l'utilisateur
        'role': role, // Rôle (user ou vendor)
        'createdAt': DateTime.now(), // Date de création
      });

      debugPrint("Compte créé avec succès et rôle défini !");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        debugPrint('Le mot de passe est trop faible.');
        throw 'Le mot de passe est trop faible';
      } else if (e.code == 'email-already-in-use') {
        debugPrint('Un compte existe déjà pour cet email.');
        throw 'Un compte existe déjà pour cet email';
      }
    } catch (e) {
      debugPrint('Erreur : $e');
      throw 'Une erreur s\'est produite : $e';
    }
  }

  // Méthode pour se déconnecter
  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      debugPrint("Déconnexion réussie !");
    } catch (e) {
      debugPrint('Erreur : $e');
    }
  }
}

