import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/app_bar.dart';
import 'package:hn_tech/widgets/drawer.dart';
import 'package:hn_tech/widgets/pied_page.dart';

class MaPage extends StatelessWidget {
  MaPage({
    super.key,
    required this.child,
    this.avecPiedPage = true,
    this.margeHorizontal = true,
    this.margeVertical = true,
    this.avecAppbar = true,
  });

  final ScrollController _scrollController = ScrollController();
  final bool margeHorizontal;
  final bool margeVertical;
  final bool avecAppbar;
  final bool avecPiedPage;
  final Widget child;

  /// Fonction pour remonter jusqu'en haut de la page
  void scrollEnHaut() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    double hauteurEcran = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: avecAppbar
          ? Appbar()
          : null, // Utilisation de Appbar personnalisé ou AppBar par défaut
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(
                    vertical: margeVertical ? 0.015 * hauteurEcran : 0,
                    horizontal: margeHorizontal ? 0.025 * largeurEcran : 0,
                  ),
                  child: child,
                ),
                if (avecPiedPage)
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: const PiedPage(),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: "Remonter en haut de la page",
        onPressed: scrollEnHaut,
        child: Icon(
          Icons.arrow_upward,
          size: 20 + largeurEcran * 0.01,
        ),
      ),
      drawer: MonDrawer(), // Ajout de MonDrawer comme prévu
    );
  }
}
