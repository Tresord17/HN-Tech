import 'package:flutter/material.dart';
import 'package:hn_tech/routes.dart';
<<<<<<<< HEAD:lib/pages/page_inscription.dart
import 'package:hn_tech/widgets/style.dart';
========
import 'package:hn_tech/backend/auth.dart'; // Assurez-vous d'importer votre AuthService
>>>>>>>> dcdb1ae71152b86e02500f8a57d887f26b8dae73:lib/pages/signup.dart

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final AuthService authService = AuthService(); // Instance de AuthService

  // Méthode pour gérer la création du compte
  Future<void> _createAccount() async {
    String fullName = _fullNameController.text;
    String email = _emailController.text;
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    if (password != confirmPassword) {
      _showError("Les mots de passe ne correspondent pas.");
      return;
    }

    try {
      await authService.signUp(email, password);
      Navigator.pushNamed(context, RouteGenerator.login); // Redirection après inscription
    } catch (e) {
      _showError("Erreur : ${e.toString()}");
    }
  }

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

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
            child: Container(
              width: isWideScreen ? 500 : double.infinity,
              padding: const EdgeInsets.all(32.0),
              decoration: BoxDecoration(
<<<<<<<< HEAD:lib/pages/page_inscription.dart
                  border: Border.all(width: 2, color: Couleur.bleu),
                  borderRadius: BorderRadius.circular(16)
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.grey.withOpacity(0.3),
                  //     spreadRadius: 5,
                  //     blurRadius: 15,
                  //     offset: Offset(0, 5),
                  //   ),
                  // ],
========
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 5,
                    blurRadius: 15,
                    offset: const Offset(0, 5),
>>>>>>>> dcdb1ae71152b86e02500f8a57d887f26b8dae73:lib/pages/signup.dart
                  ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      'Créer un Compte',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Couleur.bleuClair,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Rejoignez-nous dès maintenant !',
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromRGBO(117, 117, 117, 1),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Champ "Nom complet"
                  TextField(
                    controller: _fullNameController,
                    decoration: InputDecoration(
                      labelText: 'Nom complet',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Champ "Email"
                  TextField(
                    controller: _emailController,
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
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Mot de passe',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.lock),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Champ "Confirmer mot de passe"
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Confirmer le mot de passe',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.lock_outline),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Bouton "Créer un compte"
                  ElevatedButton(
                    onPressed: _createAccount,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Créer un compte',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RouteGenerator.login);
                      },
                      child: const Text(
                        'Vous avez déjà un compte ? Connectez-vous',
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
    );
  }
}
