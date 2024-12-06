import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/widgets/panier.dart';
import 'package:hn_tech/widgets/panier_vide.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:provider/provider.dart';

class ShoppingCartPage extends StatelessWidget {
  const ShoppingCartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final estVide = context.watch<CartProvider>().cartItems.isEmpty;

    return MaPage(
      margeHorizontal: false,
      child: Column(
        children: [
          const ShoppingCartHeader(),
          estVide ? const ShoppingCartEmpty() : const ShoppingCardBody(),
        ],
      ),
    );
  }
}

class ShoppingCartHeader extends StatelessWidget {
  const ShoppingCartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final estVide = context.watch<CartProvider>().cartItems.isEmpty;

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 0.5, color: Couleur.bleu20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Panier", style: Texte.titre(context)),
            if (!estVide)
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                  backgroundColor: Couleur.rouge,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  // Vider le panier et afficher un SnackBar
                  context.read<CartProvider>().viderPanier();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Votre panier a été vidé"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                label: Text(
                  "Vider le panier",
                  style:
                      Texte.texteNormal(context).copyWith(color: Colors.white),
                ),
                icon: const Icon(
                  Icons.delete_rounded,
                  color: Colors.white,
                ),
              )
          ],
        ),
      ),
    );
  }
}
