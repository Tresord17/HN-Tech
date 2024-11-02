import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/style.dart';

class Appbar extends StatelessWidget implements PreferredSizeWidget {
  final bool _isDark = false;
  const Appbar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(60);
  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.height;
    return PreferredSize(
        preferredSize: preferredSize,
        child: Column(
          children: [
            largeurEcran > 600
                ? Container(
                    height: 60,
                    color: Couleur.bleu,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(
                          "HN_Tech.png",
                          scale: 10,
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
                          icon: const Icon(Icons.shopping_cart),
                        ),
                        largeurEcran > 600
                            ? Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: Colors.white),
                                height: 40,
                                width: 200 + largeurEcran * 0.2,
                                child: const TextField(),
                              )
                            : const Text("HN Tech"),
                        _isDark
                            ? IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.light_mode))
                            : IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.dark_mode))
                      ],
                    ),
                  )
                : Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.white),
                    height: 40,
                    width: 400,
                    child: const TextField(),
                  ),
          ],
        ));
  }
}
