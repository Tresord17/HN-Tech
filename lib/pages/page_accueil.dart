import 'package:flutter/material.dart';
import 'package:hn_tech/pages/liste_articles.dart';
import 'package:hn_tech/widgets/app_bar.dart';
import 'package:hn_tech/widgets/style.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});
  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  final ScrollController _scrollController = ScrollController();
  void scrollEnHaut() {
    _scrollController.animateTo(0.0,
        duration: const Duration(milliseconds: 750), curve: Curves.easeIn);
  }

  @override
  Widget build(BuildContext context) {
    // Obtenir la largeur et la hauteur de l'ecran actuel
    double largeurEcran = MediaQuery.of(context).size.width;
    double hauteurEcran = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const Appbar(),
      body: ListView(
        controller: _scrollController,
        children: [
          Container(
            margin: //Marges de la page
                EdgeInsets.only(
                    top: 0.015 * hauteurEcran,
                    left: 0.075 * largeurEcran,
                    right: 0.075 * largeurEcran,
                    bottom: 0.015 * hauteurEcran),
            child: Column(
              children: [
                Text(
                    "Bienvenu(e) sur notre plateforme de eComerce HN TECH spécialisé dans la vente des appareils et equipements informatiques"),
                SizedBox(
                  height: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      textAlign: TextAlign.left,
                      "Produits Populaires",
                      style: Texte.titre,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ListeArticle(largeurEcran: largeurEcran)
                  ],
                )
              ],
            ),
          )
        ],
      ),
      //Bouton pour remonter en haut de la page
      floatingActionButton: IconButton(
        onPressed: scrollEnHaut,
        icon: const Icon(
          Icons.arrow_upward,
          size: 32,
        ),
      ),
    );
  }
}
