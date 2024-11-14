import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/style.dart';

class ShoppingCartHeader extends StatelessWidget {
  const ShoppingCartHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(width: .5, color: Couleur.gris))),
      child: Padding(
<<<<<<< HEAD
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [Text("Panier", style: Texte.titre)],
=======
        padding: const EdgeInsets.symmetric(horizontal:20,vertical: 10 ),
>>>>>>> dcdb1ae71152b86e02500f8a57d887f26b8dae73
        ),
      ),
    );
  }
}
