# HN Tech

HN Tech est une application e-commerce dédiée à la vente d'équipements électroniques.
Elle permet aux utilisateurs de parcourir un catalogue, rechercher des produits, consulter
les fiches détaillées et gérer leur panier.

> Le code source de l'application est actuellement maintenu sur la branche [`master`](https://github.com/Tresord17/HN-Tech/tree/master).

## Fonctionnalités

- Catalogue et navigation par catégories
- Recherche de produits
- Fiches détaillées des produits
- Panier et gestion du compte
- Inscription et connexion avec Firebase Authentication
- Produits et catégories stockés dans Firebase / Cloud Firestore
- Paiement via PayPal
- Interface responsive avec prise en charge du thème clair/sombre
- Stockage local avec Hive

## Technologies

- Flutter / Dart
- Firebase Core, Authentication, Cloud Firestore et Storage
- Provider et Flutter Bloc
- GoRouter
- Hive
- PayPal Payment
- Firebase Hosting

## Démarrage

Le projet Flutter se trouve sur la branche `master`.

```bash
git clone https://github.com/Tresord17/HN-Tech.git
cd HN-Tech
git switch master
flutter pub get
flutter run
```

### Configuration Firebase

Le projet utilise Firebase. Pour exécuter une copie locale :

1. Installer le CLI Flutter et [Firebase CLI](https://firebase.google.com/docs/cli).
2. Se connecter à Firebase avec `firebase login`.
3. Configurer le projet avec les options de votre application via
   `flutterfire configure`.
4. Activer Authentication, Cloud Firestore et les autres services nécessaires
   dans la console Firebase.

## Organisation du code

- `lib/pages` : écrans de l'application
- `lib/widgets` : composants réutilisables
- `lib/backend` : modèles et services Firebase / Hive
- `lib/provider` : gestion de l'état et du thème
- `lib/routes.dart` : configuration de la navigation
- `assets` : images et polices

## Déploiement web

Le projet est configuré pour Firebase Hosting avec le dossier de sortie
`build/web`.

```bash
flutter build web
firebase deploy --only hosting
```

## Licence

Aucune licence n'est actuellement définie pour ce dépôt.
