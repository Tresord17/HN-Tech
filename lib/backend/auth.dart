import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart'; // Import Google Sign-In
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_connexion.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// Gérer l'état de connexion de l'utilisateur
  Widget loginService() {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData) {
          return const PageAccueil(); // Si l'utilisateur est connecté
        } else {
          return const LoginPage(); // Si l'utilisateur est déconnecté
        }
      },
    );
  }

  /// Connexion avec email et mot de passe
  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint('Erreur FirebaseAuth: ${e.code}');
      rethrow;
    } catch (e) {
      debugPrint('Erreur générique: $e');
      rethrow;
    }
  }

  /// Création de compte utilisateur avec email et mot de passe
  Future<void> signUp(String emailID, String password, String role) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: emailID, password: password);

      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
        'email': emailID,
        'role': role,
        'createdAt': DateTime.now(),
      });

      debugPrint("Compte créé avec succès et rôle défini !");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw 'Le mot de passe est trop faible';
      } else if (e.code == 'email-already-in-use') {
        throw 'Un compte existe déjà pour cet email';
      }
    } catch (e) {
      debugPrint('Erreur : $e');
      throw 'Une erreur s\'est produite : $e';
    }
  }

  /// Déconnexion
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      debugPrint("Déconnexion réussie !");
    } catch (e) {
      debugPrint('Erreur : $e');
    }
  }

  Future<User?> signInWithGoogle() async {
    final googleProvider = GoogleAuthProvider();

    try {
      // Utiliser signInWithPopup pour une authentification web
      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithPopup(googleProvider);

      // Retourner l'utilisateur
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      // Gestion plus spécifique des erreurs d'authentification
      print('Erreur de connexion Google : ${e.message}');
      return null;
    } catch (e) {
      // Gestion des autres types d'erreurs
      print('Erreur inattendue lors de la connexion Google : $e');
      return null;
    }
  }

  /// Déconnexion Google
  Future<void> signOutFromGoogle() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      debugPrint("Déconnexion Google réussie !");
    } catch (e) {
      debugPrint('Erreur : $e');
    }
  }
}
