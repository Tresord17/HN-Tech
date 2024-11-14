import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_connexion.dart'; // Importez votre page d'accueil

class AuthService {
  // Cette méthode retourne un StreamBuilder pour gérer l'état de l'utilisateur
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

  // Méthode pour la création d'un compte utilisateur
  Future<void> signUp(String emailID, String password) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailID,
        password: password,
      );
      debugPrint("Compte créé avec succès !");
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'weak-password':
          debugPrint('Le mot de passe fourni est trop faible.');
          break;
        case 'email-already-in-use':
          debugPrint('Un compte existe déjà pour cet email.');
          break;
        default:
          debugPrint('Erreur lors de l\'inscription: ${e.message}');
      }
    } catch (e) {
      debugPrint('Erreur : $e');
    }
  }

  // Méthode pour se connecter avec email et mot de passe
  Future<User?> signIn(String emailID, String password) async {
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailID,
        password: password,
      );
      debugPrint("Connexion réussie !");
      return userCredential.user; // Retourne l'utilisateur connecté
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          debugPrint('Aucun utilisateur trouvé pour cet email.');
          break;
        case 'wrong-password':
          debugPrint('Le mot de passe est incorrect.');
          break;
        default:
          debugPrint('Erreur lors de la connexion: ${e.message}');
      }
      return null; // En cas d'échec, retourne null
    } catch (e) {
      debugPrint('Erreur inconnue : $e');
      return null;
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
