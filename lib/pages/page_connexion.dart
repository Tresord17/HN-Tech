import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/backend/auth.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  AuthService authService = AuthService();
  TextEditingController emailID = TextEditingController();
  TextEditingController password = TextEditingController();

  // Méthode pour afficher un message d'erreur
  void _showError(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Erreur'),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // Méthode pour afficher l'indicateur de chargement
  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Empêche de fermer en cliquant à l'extérieur
      builder: (context) => Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation(Couleur.bleu),
        ),
      ),
    );
  }

  // Méthode pour masquer l'indicateur de chargement
  void _hideLoadingDialog() {
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    emailID.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isWideScreen = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              elevation: 12,
              child: Container(
                width: isWideScreen ? 500 : double.infinity,
                padding: const EdgeInsets.all(32.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bienvenue',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Couleur.bleu,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Connectez-vous pour continuer',
                      style: TextStyle(
                        fontSize: 16,
                        color: Couleur.gris,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Champ "Email"
                    TextField(
                      controller: emailID,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.email),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Champ "Mot de passe"
                    TextField(
                      controller: password,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Mot de passe',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.lock),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Bouton de connexion
                    ElevatedButton(
                      onPressed: () async {
                        String email = emailID.text;
                        String pwd = password.text;

                        // Afficher le spinner de chargement
                        _showLoadingDialog();

                        try {
                          // Appel de la méthode signIn du service AuthService
                          User? user = await authService.signIn(email, pwd);

                          if (user != null) {
                            // Connexion réussie, récupérer les données utilisateur
                            DocumentSnapshot userDoc = await FirebaseFirestore.instance
                                .collection('users')
                                .doc(user.uid)
                                .get();

                            String userRole = userDoc.get('role');

                            // Fermer le spinner avant la navigation
                            _hideLoadingDialog();

                            // Redirection selon le rôle
                            if (userRole == 'vendor') {
                              context.push('/vendeur');
                            } else {
                              context.push('/');
                            }
                          } else {
                            // Fermer le spinner et afficher un message d'erreur
                            _hideLoadingDialog();
                            _showError('Erreur de connexion. Vérifiez vos identifiants.');
                          }
                        } catch (e) {
                          // Fermer le spinner et afficher une erreur
                          _hideLoadingDialog();
                          _showError("Erreur lors de la connexion : ${e.toString()}");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Couleur.bleu,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Se connecter',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          // Gérer l'oubli du mot de passe
                        },
                        child: const Text(
                          'Mot de passe oublié ?',
                          style: TextStyle(color: Couleur.rouge),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Bouton de connexion avec Google
                    ElevatedButton.icon(
  onPressed: () async {
    // Afficher l'indicateur de chargement
    _showLoadingDialog();

    try {
      // Appel de la méthode signInWithGoogle
      User? user = await authService.signInWithGoogle();

      if (user != null) {
        // Vérifier ou récupérer les données utilisateur dans Firestore
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        String userRole = userDoc.get('role');

        // Fermer le spinner avant la navigation
        _hideLoadingDialog();

        // Redirection selon le rôle
        if (userRole == 'vendor') {
          context.push('/vendeur');
        } else {
          context.push('/');
        }
      } else {
        _hideLoadingDialog();
        _showError('Connexion Google échouée.');
      }
    } catch (e) {
      // Fermer le spinner et afficher une erreur
      _hideLoadingDialog();
      _showError("Erreur lors de la connexion avec Google : ${e.toString()}");
    }
  },
  icon: const FaIcon(
    FontAwesomeIcons.google,
    color: Colors.white,
  ),
  label: const Text(
    'Se connecter avec Google',
    style: TextStyle(color: Colors.white),
  ),
  style: ElevatedButton.styleFrom(
    backgroundColor: Couleur.rouge,
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  ),
),
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          context.push('/signup');
                        },
                        child: const Text(
                          'Vous n\'avez pas de compte ? Créez-en un',
                          style: TextStyle(color: Couleur.bleuClair),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
