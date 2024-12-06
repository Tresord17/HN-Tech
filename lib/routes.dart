import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Firebase Auth
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/pages/cancel.dart';
import 'package:hn_tech/pages/details_prooduit.dart';
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_apropos.dart';
import 'package:hn_tech/pages/page_catalogue.dart';
import 'package:hn_tech/pages/page_categorie.dart';
import 'package:hn_tech/pages/page_connexion.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/pages/page_inscription.dart';
import 'package:hn_tech/pages/page_paiement.dart';
import 'package:hn_tech/pages/page_profile.dart';
import 'package:hn_tech/pages/page_recherche.dart';
import 'package:hn_tech/pages/page_panier.dart';
import 'package:hn_tech/pages/page_vendeur.dart';
import 'package:hn_tech/pages/return.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/', // Définir la page d'accueil comme route initiale
  routes: [
    // Route publique : Page d'accueil
    GoRoute(
      path: '/',
      builder: (context, state) => const PageAccueil(),
    ),

    // Route catalogue : page catalogue
    GoRoute(
      path: '/catalogue',
      builder: (context, state) => const PageCatalogue(),
    ),

    // Route categorie : Categorie
    GoRoute(
      path: '/categorie/:nom',
      builder: (context, state) {
        final categorie = state.extra as Categories?;
        final nom = state.pathParameters['nom'];
        if (categorie == null) {
          return ErrorPage();
        }
        return PageCategorie(categorie: categorie, nom: nom!);
      },
    ),

// Route produit : Page les details d'un produit
    GoRoute(
      path: '/catalogue/:nom',
      builder: (context, state) {
        final nom = state.pathParameters['nom'];
        final produit = state.extra as Produits?;
        if (produit == null) {
          return ErrorPage();
        }
        return PageDetailsProduit(produit: produit);
      },
    ),

    // Route publique : Recherche
    GoRoute(
      path: '/recherche',
      builder: (context, state) {
        final query = state.extra as String;
        return PageRecherche(
          query: query,
        );
      },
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
    ), // Route privée : Page vendeur
    GoRoute(
      path: '/apropos',
      builder: (context, state) => const PageAPropos(),
    ),
    GoRoute(
      path: '/paiement',
      builder: (context, state) => const PagePaiement(),
    ),
    GoRoute(
      path: '/return',
      builder: (context, state) {
        final paymentId = state.uri.queryParameters['paymentId'];
        final payerId = state.uri.queryParameters['PayerID'];
        return ReturnPage(paymentId: paymentId, payerId: payerId);
      },
    ),

    // Route pour la page Cancel
    GoRoute(
      path: '/cancel',
      builder: (context, state) => const CancelPage(),
    ),
  ],
  redirect: (context, state) {
    final isLoggedIn = FirebaseAuth.instance.currentUser !=
        null; // Vérifie si l'utilisateur est connecté
    final goingToLogin = state.uri.toString() == '/login';

    // Si l'utilisateur est connecté et essaie d'accéder à /login, on le redirige vers l'accueil
    if (isLoggedIn && goingToLogin) {
      return '/';
    }

    // Si l'utilisateur n'est pas connecté et essaie d'accéder à une route privée
    if (!isLoggedIn &&
        ['/profile', '/vendeur', '/panier', '/paiement']
            .contains(state.uri.toString())) {
      return '/login'; // Redirection vers la page de connexion
    }

    // Sinon, pas de redirection
    return null;
  },
  errorBuilder: (context, state) => ErrorPage(),
);

class ErrorPage extends StatelessWidget {
  const ErrorPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaPage(
      avecPiedPage: false,
      child: Text(
        '404: Page introuvable',
        style: TextStyle(fontSize: 20, color: Colors.red),
      ),
    );
  }
}
