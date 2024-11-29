import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/routes.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:hn_tech/backend/auth.dart'; // Assurez-vous d'importer votre AuthService

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final AuthService authService = AuthService(); // Instance de AuthService

  // Nouveau champ pour le rôle de l'utilisateur
  String _selectedRole = 'user'; // Valeur par défaut (user)

  // Liste des rôles disponibles
  final List<String> _roles = ['user', 'vendor'];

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
      // Appel à AuthService pour créer l'utilisateur avec le rôle
      await authService.signUp(email, password, _selectedRole);

      // Ajouter l'utilisateur dans Firestore avec son rôle
      await FirebaseFirestore.instance.collection('users').add({
        'fullName': fullName,
        'email': email,
        'role': _selectedRole, // Ajouter le rôle
        'createdAt': DateTime.now(),
      });

      // Redirection après inscription réussie
      // Navigator.pushNamed(context, RouteGenerator.login);
      context.go('/login');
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
            child: Card(
              elevation: 12,
              child: Container(
                width: isWideScreen ? 500 : double.infinity,
                padding: const EdgeInsets.all(32.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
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
                    const SizedBox(height: 16),
                    // Sélection du rôle
                    DropdownButton<String>(
                      value: _selectedRole,
                      onChanged: (String? newRole) {
                        setState(() {
                          _selectedRole = newRole!;
                        });
                      },
                      items: _roles
                          .map<DropdownMenuItem<String>>((String role) {
                        return DropdownMenuItem<String>(
                          value: role,
                          child: Text(role),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                    // Bouton "Créer un compte"
                    ElevatedButton(
                      onPressed: _createAccount,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Couleur.bleu,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Créer un compte',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          context.go('/login');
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
      ),
    );
  }
}
