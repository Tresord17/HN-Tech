import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/panier.dart';

class ShoppingCartPage extends StatelessWidget {
  const ShoppingCartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaPage(
      avecMarge: false,
      child: Column(
        children: [
          ShoppingCartHeader(),
          ShoppingCartEmpty(),
        ],
      ),
    );
  }
}
