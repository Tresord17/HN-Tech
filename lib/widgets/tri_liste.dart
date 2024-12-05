import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/widgets/liste_articles.dart';

class TriElements extends StatefulWidget {
  const TriElements({super.key, required this.liste});
  final List<Produits> liste;

  @override
  State<TriElements> createState() => _TriElementsState();
}

class _TriElementsState extends State<TriElements> {
  int tri = 0; // Déplacement de la variable tri ici pour conserver son état

  void ranger() {
    switch (tri) {
      case 0: // Trier par nom (ordre alphabétique croissant)
        widget.liste.sort((a, b) => a.nom.compareTo(b.nom));
        break;
      case 1: // Trier par prix croissant
        widget.liste.sort((a, b) => a.prix.compareTo(b.prix));
        break;
      case 2: // Trier par prix décroissant
        widget.liste.sort((a, b) => b.prix.compareTo(a.prix));
        break;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            children: [
              Text(
                "Trier par:",
                style: TextStyle(fontSize: 10 + largeurEcran * 0.005),
              ),
              SizedBox(width: largeurEcran * 0.02),
              Row(
                children: [
                  Text(
                    "Nom:",
                    style: TextStyle(fontSize: 10 + largeurEcran * 0.005),
                  ),
                  Radio<int>(
                    value: 0,
                    groupValue: tri,
                    onChanged: (value) {
                      setState(() {
                        tri = value!;
                        ranger();
                      });
                    },
                  ),
                ],
              ),
              SizedBox(width: largeurEcran * 0.01),
              Row(
                children: [
                  Text(
                    "Prix Asc:",
                    style: TextStyle(fontSize: 10 + largeurEcran * 0.005),
                  ),
                  Radio<int>(
                    value: 1,
                    groupValue: tri,
                    onChanged: (value) {
                      setState(() {
                        tri = value!;
                        ranger();
                      });
                    },
                  ),
                ],
              ),
              SizedBox(width: largeurEcran * 0.01),
              Row(
                children: [
                  Text(
                    "Prix Desc",
                    style: TextStyle(fontSize: 10 + largeurEcran * 0.005),
                  ),
                  Radio<int>(
                    value: 2,
                    groupValue: tri,
                    onChanged: (value) {
                      setState(() {
                        tri = value!;
                        ranger();
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          height:
              1024, // Assurez-vous que cette taille est appropriée pour vos besoins
          child: ListeArticle(liste: widget.liste),
        ),
      ],
    );
  }
}
