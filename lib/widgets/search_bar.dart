import 'package:flutter/material.dart';
import 'package:hn_tech/pages/search_page.dart';
import 'package:hn_tech/widgets/style.dart';

class Searchbar extends StatelessWidget {
  const Searchbar({super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    String saisi = "";
    return SizedBox(
      height: 40,
      width: 50 + largeurEcran * 0.25,
      child: TextField(
        onChanged: (text) {
          saisi = text;
        },
        decoration: InputDecoration(
            hintText: "Tapez une recherche ici",
            fillColor: Colors.white,
            filled: true,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none),
            suffixIcon: IconButton(
                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Couleur.jaune)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PageRecherche(query: saisi)),
                  );
                },
                icon: Icon(
                  Icons.search,
                  color: Couleur.bleu,
                ))),
      ),
    );
  }
}
