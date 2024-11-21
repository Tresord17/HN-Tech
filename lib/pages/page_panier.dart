import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/widgets/panier.dart';
import 'package:hn_tech/widgets/panier_vide.dart';
import 'package:provider/provider.dart';

class ShoppingCartPage extends StatelessWidget {
  const ShoppingCartPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool estVide = Provider.of<CartProvider>(context).cartItems.isEmpty;
    return MaPage(
      avecMarge: false,
      child: Column(
        children: [
          ShoppingCartHeader(),
          estVide ? ShoppingCartEmpty() : ShoppingCardBody()
        ],
      ),
    );
  }
}
