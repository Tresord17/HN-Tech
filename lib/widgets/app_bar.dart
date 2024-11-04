import 'package:flutter/material.dart';
import 'package:hn_tech/provider/theme_provider.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:provider/provider.dart';

class Appbar extends StatelessWidget implements PreferredSizeWidget {
  const Appbar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(100);
  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    return PreferredSize(
        preferredSize: preferredSize,
        child: Column(
          children: [
            Container(
              height: 100,
              color: Couleur.bleu,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 40,
                    width: 40,
                    child: Image.asset(
                      "assets/images/HN_Tech.png",
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    label: const Text(
                      "Accueil",
                      style: Texte.entete,
                    ),
                    icon: const Icon(Icons.home),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    label: const Text(
                      "Nos produits",
                      style: Texte.entete,
                    ),
                    icon: const Icon(Icons.shop_2),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    label: const Text(
                      "S'identifier",
                      style: Texte.entete,
                    ),
                    icon: const Icon(Icons.person),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    label: const Text(
                      "Panier",
                      style: Texte.entete,
                    ),
                    icon: const Icon(
                      Icons.shopping_cart,
                    ),
                  ),
                  largeurEcran > 600
                      ? Row(
                          children: [
                            SizedBox(
                              height: 40,
                              width: 50 + largeurEcran * 0.25,
                              child: TextField(
                                decoration: InputDecoration(
                                    hintText: "Tapez une recherche ici",
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        borderSide: BorderSide.none),
                                    suffixIcon: IconButton(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                    Couleur.jaune)),
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.search,
                                          color: Couleur.bleu,
                                        ))),
                              ),
                            ),
                          ],
                        )
                      : const Text("HN Tech"),
                  const ThemeIcon()
                ],
              ),
            )
          ],
        ));
  }
}

class ThemeIcon extends StatefulWidget {
  const ThemeIcon({
    super.key,
  });

  @override
  State<ThemeIcon> createState() => _ThemeIconState();
}

class _ThemeIconState extends State<ThemeIcon> {
  @override
  Widget build(BuildContext context) {
    bool isDark = Provider.of<ThemeProvider>(context).isDark;
    void changerTheme() {
      setState(() {
        isDark = !isDark;
        Provider.of<ThemeProvider>(context, listen: false).changeTheme();
      });
    }

    return IconButton(
        onPressed: () {
          changerTheme();
        },
        icon: isDark
            ? const Icon(
                Icons.light_mode,
                color: Couleur.jaune,
              )
            : const Icon(
                Icons.dark_mode,
                color: Colors.grey,
              ));
  }
}
