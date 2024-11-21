import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';

class Reduction extends StatelessWidget {
  const Reduction({
    super.key,
    required this.indice,
    required this.liste,
  });
  final int indice;
  final List<Produits> liste;

  @override
  Widget build(BuildContext context) {
    final largeurEcran = MediaQuery.of(context).size.width;
    final formatPrix = NumberFormat("#,##0", "fr_FR");
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("${formatPrix.format(liste[indice].prixBase)} FCFA",
            style: TextStyle(
                fontSize: 12 + largeurEcran * 0.006,
                color: Couleur.gris,
                decoration: TextDecoration.lineThrough)),
        SizedBox(
          width: 4 + largeurEcran * 0.005,
        ),
        Container(
          alignment: Alignment.center,
          height: 28,
          width: 24 + largeurEcran * 0.024,
          decoration: BoxDecoration(
              color: Couleur.jaune, borderRadius: BorderRadius.circular(8)),
          child: Text(
            //Calcul de la reduction
            "\t${((((liste[indice].prixBase) - (liste[indice].prix)) * 100 / liste[indice].prixBase)).toInt()}%\t",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12 + largeurEcran * 0.004,
                color: Couleur.bleu),
          ),
        )
      ],
    );
  }
}
