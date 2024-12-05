import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/provider/theme_provider.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:provider/provider.dart';

class BouttonPanier extends StatelessWidget {
  const BouttonPanier({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    final nombreArticlePanier =
        Provider.of<CartProvider>(context).cartItems.length;
    return Tooltip(
      message: "Panier",
      child: Stack(
        children: [
          IconButton(
            onPressed: () {
              // Navigator.pushNamed(context, RouteGenerator.panier);
              context.push('/panier');
            },
            icon: Icon(
              nombreArticlePanier == 0
                  ? Icons.shopping_cart_outlined
                  : Icons.shopping_cart,
              size: 32 + largeurEcran * 0.01,
            ),
          ),
          Positioned(
              bottom: 20 + largeurEcran * 0.01,
              left: 20 + largeurEcran * 0.01,
              child: Container(
                decoration:
                    BoxDecoration(color: Couleur.jaune, shape: BoxShape.circle),
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: Text(
                  "$nombreArticlePanier",
                  style: Texte.sousTitre(context),
                ),
              ))
        ],
      ),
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
      label: (largeurEcran <= 600 && largeurEcran > 380) || largeurEcran > 874
          ? Text(
              "Theme",
              style: Texte.entete(context),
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
