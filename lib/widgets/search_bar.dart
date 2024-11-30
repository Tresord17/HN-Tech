import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_recherche.dart';
import 'package:hn_tech/widgets/style.dart';

class Searchbar extends StatelessWidget {
  const Searchbar({super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    String saisi = "";
    return SizedBox(
      height: 60,
      width: largeurEcran > 700 ? largeurEcran * 0.5 : double.infinity,
      child: TextField(
        onChanged: (text) {
          saisi = text;
        },
        onSubmitted: (saisi) {
          context.push('/recherche', extra: saisi);
        },
        textAlignVertical: TextAlignVertical(y: 0),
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
                  context.push('/recherche', extra: saisi);
                },
                icon: Icon(
                  Icons.search,
                  color: Couleur.bleu,
                ))),
      ),
    );
  }
}

class TextAutoCompletion extends StatelessWidget {
  const TextAutoCompletion({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> nomArticle = produits.map((produit) => produit.nom).toList();
    return Autocomplete<String>(
      optionsBuilder: (textEditingValue) {
        if (textEditingValue.text == "") {
          return Iterable<String>.empty();
        }
        return nomArticle.where((String item) {
          return item.contains(textEditingValue.text.toLowerCase());
        });
      },
    );
  }
}
