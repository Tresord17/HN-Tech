import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/style.dart';

class ShoppingCartHeader extends StatelessWidget {
  const ShoppingCartHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Container(
          decoration: const BoxDecoration(
            border: Border(
              bottom:BorderSide(
                width: .5,
                color: Couleur.gris)
                 )
                 ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal:20,vertical: 10 ),
          child: Row(
            children: [
              Text("Panier",
              style:TextStyle(fontSize: 32))
            ],
          ),
        ),
      ),
    );
  }
}