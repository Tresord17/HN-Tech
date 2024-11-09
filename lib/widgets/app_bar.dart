import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/provider/theme_provider.dart';
import 'package:hn_tech/widgets/search_bar.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:provider/provider.dart';

class Appbar extends StatelessWidget implements PreferredSizeWidget {
  const Appbar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(128);
  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    return PreferredSize(
        preferredSize: preferredSize,
        child: Column(
          children: [
            Container(
              height: 96,
              color: Couleur.bleu,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  largeurEcran > 700
                      ? SizedBox(
                          height: 40,
                          width: 40,
                          child: Image.asset(
                            "assets/images/HN_Tech.png",
                          ),
                        )
                      : IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
                  bouttonEntete("Accueil", Icon(Icons.home)),
                  bouttonEntete("Nos Produits", Icon(Icons.shop_2)),
                  bouttonEntete("S'identifier", Icon(Icons.person)),
                  Searchbar(),
                  ThemeIcon(),
                  AnimatedScale(
                    duration: Duration(microseconds: 500),
                    scale: 1.5,
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.shopping_cart,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
                height: 32,
                color: Couleur.bleuFonce,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Categories",
                      style: Texte.entete,
                    ),
                    SizedBox(
                      width: largeurEcran * 0.75,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, int index) => TextButton(
                            onPressed: () {},
                            child: Text(
                              categories[index].nom,
                              style: Texte.entete.copyWith(fontSize: 14),
                            )),
                        separatorBuilder: (context, index) => SizedBox(
                          width: 40,
                        ),
                        itemCount: categories.length,
                      ),
                    )
                  ],
                ))
          ],
        ));
  }

  TextButton bouttonEntete(String nom, Icon icone) {
    return TextButton.icon(
      onPressed: () {},
      label: Text(
        nom,
        style: Texte.entete,
      ),
      icon: icone,
    );
  }
}

class ThemeIcon extends StatelessWidget {
  const ThemeIcon({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Provider.of<ThemeProvider>(context).isDark;

    return TextButton.icon(
      style:
          ButtonStyle(overlayColor: WidgetStatePropertyAll(Colors.transparent)),
      label: Text(
        "Theme",
        style: Texte.entete,
      ),
      iconAlignment: IconAlignment.end,
      onPressed: () {
        Provider.of<ThemeProvider>(context, listen: false).changeTheme();
      },
      icon: isDark
          ? const Icon(
              Icons.light_mode,
              color: Couleur.jaune,
            )
          : const Icon(
              Icons.dark_mode,
              color: Colors.grey,
            ),
    );
  }
}
