import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/provider/theme_provider.dart';
import 'package:hn_tech/routes.dart'; // Assurez-vous que RouteGenerator est importé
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
            height: 92,
            color: Couleur.bleu,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //Botton Menu
                IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: Icon(
                    Icons.menu,
                    size: 24 + largeurEcran * 0.0125,
                  ),
                  highlightColor: Couleur.bleuClair,
                ),
                largeurEcran <= 700 || largeurEcran > 800
                    ? Container(
                        margin: EdgeInsets.only(left: 0),
                        height: 40,
                        width: 40,
                        child: Image.asset(
                          "assets/images/HN_Tech.png",
                        ),
                      )
                    : SizedBox(),
                //Boutton Catalogue
                bouttonEntete("Catalogue", Icon(Icons.shop_2), context,
                    RouteGenerator.pageAccueil),
                largeurEcran > 700 ? Searchbar() : SizedBox(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ThemeIcon(),
                    // Boutton d'identification  d'utilisateur
                    bouttonEntete("S'identifier", Icon(Icons.person), context,
                        RouteGenerator.login),
                    IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RouteGenerator.panier);
                      },
                      icon: Icon(
                        color: Couleur.jaune,
                        size: 28 + largeurEcran * 0.01,
                        Icons.shopping_cart,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          largeurEcran > 700
              ? Container(
                  height: 36,
                  color: Couleur.bleuFonce,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                              style: ButtonStyle(
                                  overlayColor: WidgetStatePropertyAll(
                                      Couleur.bleuClair)),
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
                  ),
                )
              : SizedBox(height: 32, child: Searchbar()),
        ],
      ),
    );
  }

  // Mise à jour de la méthode bouttonEntete pour inclure la navigation
  TextButton bouttonEntete(
      String nom, Icon icone, BuildContext context, String route) {
    double largeurEcran = MediaQuery.of(context).size.width;
    return TextButton.icon(
      onPressed: () {
        Navigator.pushNamed(context, route);
      },
      label: largeurEcran > 700
          ? Text(
              nom,
              style: Texte.entete.copyWith(fontSize: 12 + largeurEcran * 0.004),
            )
          : SizedBox(),
      icon: icone,
      style: ButtonStyle(
          overlayColor: WidgetStatePropertyAll(Couleur.bleuClair),
          iconSize: WidgetStatePropertyAll(20 + largeurEcran * 0.01)),
    );
  }
}

class ThemeIcon extends StatelessWidget {
  const ThemeIcon({super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    bool isDark = Provider.of<ThemeProvider>(context).isDark;

    return TextButton.icon(
      style: ButtonStyle(
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          iconSize: WidgetStatePropertyAll(20 + largeurEcran * 0.01)),
      label: largeurEcran > 870
          ? Text(
              "Theme",
              style: Texte.entete.copyWith(fontSize: 12 + largeurEcran * 0.004),
            )
          : SizedBox(),
      iconAlignment:
          largeurEcran > 700 ? IconAlignment.end : IconAlignment.start,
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
