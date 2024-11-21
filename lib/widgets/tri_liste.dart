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
  _TriElementsState();
  late List<Produits> liste = widget.liste;
  int tri = 0;
  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    void ranger() {
      switch (tri) {
        case 0:
          liste.sort((a, b) => a.nom.compareTo(b.nom));
          break;
        case 1:
          liste.sort((a, b) => a.prix.compareTo(b.prix));
          break;
        case 2:
          liste.sort((a, b) => b.prix.compareTo(a.prix));
          break;
      }
      setState(() {});
    }

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            children: [
              Text("Trier par:",
                  style: TextStyle(fontSize: 10 + largeurEcran * 0.005)),
              SizedBox(width: largeurEcran * 0.02),
              Row(
                children: [
                  Text("Nom:",
                      style: TextStyle(fontSize: 10 + largeurEcran * 0.005)),
                  Radio<int>(
                      value: 0,
                      groupValue: tri,
                      onChanged: (value) {
                        setState(() {
                          tri = value!;
                          ranger();
                        });
                      }),
                ],
              ),
              SizedBox(width: largeurEcran * 0.01),
              Row(
                children: [
                  Text("Prix Asc:",
                      style: TextStyle(fontSize: 10 + largeurEcran * 0.005)),
                  Radio<int>(
                      value: 1,
                      groupValue: tri,
                      onChanged: (value) {
                        setState(() {
                          tri = value!;
                          ranger();
                        });
                      }),
                ],
              ),
              SizedBox(width: largeurEcran * 0.01),
              Row(
                children: [
                  Text("Prix Desc",
                      style: TextStyle(fontSize: 10 + largeurEcran * 0.005)),
                  Radio<int>(
                      value: 2,
                      groupValue: tri,
                      onChanged: (value) {
                        setState(() {
                          tri = value!;
                          ranger();
                        });
                      }),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          height: 24,
        ),
        SizedBox(height: 1024, child: ListeArticle(liste: liste))
      ],
    );
  }
}
