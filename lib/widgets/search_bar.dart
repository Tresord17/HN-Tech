import 'package:flutter/material.dart';
import 'package:hn_tech/pages/page_recherche.dart';
import 'package:hn_tech/widgets/style.dart';

class Searchbar extends StatefulWidget {
  const Searchbar({super.key});

  @override
  State<Searchbar> createState() => _SearchbarState();
}

class _SearchbarState extends State<Searchbar> {
  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    String saisi = "";
    return SizedBox(
      height: 40,
      width: largeurEcran > 700 ? largeurEcran * 0.4 : double.infinity,
      child: TextField(
        onChanged: (text) {
          saisi = text;
        },
        onSubmitted: (saisi) {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => PageRecherche(query: saisi)),
          );
        },
        textAlignVertical: TextAlignVertical(y: 1),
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
