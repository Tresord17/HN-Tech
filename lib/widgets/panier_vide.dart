//Panier vide
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/widgets/style.dart';

class ShoppingCartEmpty extends StatelessWidget {
  const ShoppingCartEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        buildImage(),
        const SizedBox(height: 20),
        const Text(
          "Votre panier est vide",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        CustomButton(
          text: "Voir le catalogue",
          onPressed: () {
            // Logique de navigation vers la page de produits
            // Navigator.pushNamed(context, RouteGenerator.pageAccueil);
            context.go('/');
          },
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget buildImage() {
    return Image.network(
      "assets/images/panier/empty_cart.webp",
      width: 400,
      height: 400,
      fit: BoxFit.contain,
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({required this.text, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        backgroundColor: Couleur.bleuClair, // Couleur de fond
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Bordures arrondies
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
