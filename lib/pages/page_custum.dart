import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/app_bar.dart';
import 'package:hn_tech/widgets/style.dart';

class MaPage extends StatelessWidget {
  MaPage({super.key, required this.child});
  final ScrollController _scrollController = ScrollController();

  void scrollEnHaut() {
    _scrollController.animateTo(0.0,
        duration: const Duration(milliseconds: 750), curve: Curves.easeIn);
  }

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Obtenir la largeur et la hauteur de l'ecran actuel
    double largeurEcran = MediaQuery.of(context).size.width;
    double hauteurEcran = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: Appbar(),
      body: SingleChildScrollView(
          controller: _scrollController,
          child: Container(
              margin: //Marges de la page
                  EdgeInsets.only(
                      top: 0.015 * hauteurEcran,
                      left: 0.025 * largeurEcran,
                      right: 0.025 * largeurEcran,
                      bottom: 0.015 * hauteurEcran),
              child: child)),
      floatingActionButton: IconButton(
        onPressed: scrollEnHaut,
        icon: const Icon(
          Icons.arrow_upward,
          size: 32,
        ),
      ),
      drawer: Drawer(
        elevation: 5,
        shadowColor: Couleur.bleu,
        child: ListView(
          children: [],
        ),
      ),
    );
  }
}
