import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hn_tech/backend/categorie_hive.dart';
import 'package:hn_tech/backend/produit_hive.dart';
import 'package:hn_tech/firebase_options.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/provider/theme_provider.dart';
import 'package:hn_tech/routes.dart'; // Import des routes définies
import 'package:provider/provider.dart';

import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await Hive.initFlutter();
 await Hive.openBox<Categories>('categoriesBox');

  // Ouvre une box Hive pour les produits
  await Hive.openBox<Produits>('produitsBox');
  // Initialisation de Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Lancement de l'application avec les providers nécessaires
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ThemeProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => CartProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'HN Tech',
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).themeData,
      routerConfig: appRouter, // Configuration des routes via GoRouter
    );
  }
}
