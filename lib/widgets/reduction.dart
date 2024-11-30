import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';

class Reduction extends StatelessWidget {
  const Reduction({
    super.key,
    required this.produit,
  });

  final Produits produit;

  @override
  Widget build(BuildContext context) {
    final largeurEcran = MediaQuery.of(context).size.width;
    final formatPrix = NumberFormat("#,##0", "fr_FR");
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("${formatPrix.format(produit.prixBase)} FCFA",
            style: TextStyle(
                fontSize: 10 + largeurEcran * 0.006,
                color: Couleur.gris,
                decoration: TextDecoration.lineThrough)),
        SizedBox(
          width: largeurEcran * 0.01,
        ),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          decoration: BoxDecoration(
              color: Couleur.jaune, borderRadius: BorderRadius.circular(8)),
          child: Text(
            //Calcul de la reduction
            "\t${((((produit.prixBase) - (produit.prix)) * 100 / produit.prixBase)).toInt()}%\t",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 10 + largeurEcran * 0.005,
                color: Couleur.bleu),
          ),
        )
      ],
    );
  }
}
