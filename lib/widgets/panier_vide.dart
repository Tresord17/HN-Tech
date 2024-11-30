//Panier vide
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/widgets/style.dart';

class ShoppingCartEmpty extends StatelessWidget {
  const ShoppingCartEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          "assets/images/empty_cart.png",
          width: 120 + largeurEcran * 0.24,
          height: 120 + largeurEcran * 0.24,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        Text(
          "Votre panier est vide",
          style: TextStyle(
              fontSize: 20 + largeurEcran * 0.004, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        CustomButton(
          text: "Voir le catalogue",
          onPressed: () {
            // Logique de navigation vers la page de produits
            // Navigator.pushNamed(context, RouteGenerator.pageAccueil);
            context.push('/');
          },
        ),
        const SizedBox(height: 30),
      ],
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
        backgroundColor: Couleur.bleu, // Couleur de fond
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
