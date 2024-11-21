import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import pour Firebase Auth
import 'package:flutter/material.dart';
import 'package:hn_tech/firebase_options.dart';
import 'package:hn_tech/pages/page_accueil.dart';
import 'package:hn_tech/pages/page_connexion.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/provider/theme_provider.dart';
import 'package:hn_tech/routes.dart'; // Assurez-vous d'importer vos pages
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ThemeProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => CartProvider(),
        )
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HN Tech',
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).themeData,
      initialRoute: RouteGenerator.pageAccueil,
      onGenerateRoute: RouteGenerator.generateRoute,
      // Ajoutez le StreamBuilder ici
      home: AuthStateHandler(),
    );
  }
}

class AuthStateHandler extends StatelessWidget {
  const AuthStateHandler({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
              child:
                  CircularProgressIndicator()); // Affiche un indicateur de chargement
        } else if (snapshot.hasData) {
          return const PageAccueil(); // Affiche la page d'accueil si l'utilisateur est connecté
        } else {
          return const LoginPage(); // Affiche la page de connexion si l'utilisateur n'est pas connecté
        }
      },
    );
  }
}
