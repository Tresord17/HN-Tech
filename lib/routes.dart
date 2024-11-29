import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Firebase Auth
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_connexion.dart';
import 'package:hn_tech/pages/page_inscription.dart';
import 'package:hn_tech/pages/page_profile.dart';
import 'package:hn_tech/pages/page_recherche.dart';
import 'package:hn_tech/pages/page_panier.dart';
import 'package:hn_tech/pages/page_vendeur.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/', // Définir la page d'accueil comme route initiale
  routes: [
    // Route publique : Page d'accueil
    GoRoute(
      path: '/',
      builder: (context, state) => const PageAccueil(),
    ),

    // Route publique : Recherche
    GoRoute(
      path: '/recherche',
      builder: (context, state) => const PageRecherche(),
    ),

    // Route publique : Panier
    GoRoute(
      path: '/panier',
      builder: (context, state) => const ShoppingCartPage(),
    ),

    // Route publique : Connexion
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),

    // Route publique : Inscription
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpPage(),
    ),

    // Route privée : Profil
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfilePage(),
    ),

    // Route privée : Page vendeur
    GoRoute(
      path: '/vendeur',
      builder: (context, state) => const PageVendeur(),
    ),
  ],
  redirect: (context, state) {
    final isLoggedIn = FirebaseAuth.instance.currentUser != null; // Vérifie si l'utilisateur est connecté
    final goingToLogin = state.uri.toString() == '/login';

    // Si l'utilisateur est connecté et essaie d'accéder à /login, on le redirige vers l'accueil
    if (isLoggedIn && goingToLogin) {
      return '/';
    }

    // Si l'utilisateur n'est pas connecté et essaie d'accéder à une route privée
    if (!isLoggedIn &&
        ['/profile', '/vendeur','/panier'].contains(state.uri.toString())) {
      return '/login'; // Redirection vers la page de connexion
    }

    // Sinon, pas de redirection
    return null;
  },
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text(
        '404: Page introuvable',
        style: TextStyle(fontSize: 20, color: Colors.red),
      ),
    ),
  ),
);
