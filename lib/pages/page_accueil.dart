import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/pages/page_catalogue.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/widgets/liste_categories.dart';
import 'package:hn_tech/widgets/style.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return MaPage(
      margeHorizontal: true,
      child: Column(
        children: [
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                cursor: "",
                curve: Curves.easeOutCubic,
                "Bienvenu(e) sur HN Tech... Le N° 1 dans le E-Commerce au cameroun !!!",
                textStyle: Texte.titre(context)
                    .copyWith(fontWeight: FontWeight.normal),
                speed: Duration(milliseconds: 60),
              ),
            ],
            totalRepeatCount: 10, // Répète l'animation 5 fois
            pause:
                Duration(milliseconds: 1000), // Pause entre chaque répétition
          ),
          SizedBox(height: 24),
          const ListeCategories(estAcceuil: true),
          const SizedBox(height: 20),
          Column(
            children: List.generate(
              categories.length,
              (indice) => CategorieArticles(indice: indice),
            ),
          ),
        ],
      ),
    );
  }
}
