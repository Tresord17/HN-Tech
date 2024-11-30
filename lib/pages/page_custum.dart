import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/app_bar.dart';
import 'package:hn_tech/widgets/drawer.dart';
import 'package:hn_tech/widgets/pied_page.dart';
import 'package:hn_tech/widgets/style.dart';

class MaPage extends StatelessWidget {
  MaPage(
      {super.key,
      required this.child,
      this.avecPiedPage = true,
      this.avecMarge = true,
      this.avecAppbar = true});
  final ScrollController _scrollController = ScrollController();
  final bool avecMarge;
  final bool avecAppbar;
  final bool avecPiedPage;

  void scrollEnHaut() {
    _scrollController.animateTo(0,
        duration: const Duration(milliseconds: 750), curve: Curves.easeIn);
  }

  final Widget child;

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    double hauteurEcran = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: avecAppbar ? Appbar() : AppBar(),
      body: CustomScrollView(
        // Utilisation de CustomScrollView
        controller: _scrollController,
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Container(
                  margin: avecMarge
                      ? EdgeInsets.only(
                          top: 0.015 * hauteurEcran,
                          left: 0.025 * largeurEcran,
                          right: 0.025 * largeurEcran,
                          bottom: 0.015 * hauteurEcran)
                      : EdgeInsets.only(),
                  child: child,
                ),
                if (avecPiedPage) PiedPage(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: "Remonter au dessus de la page",
        onPressed: scrollEnHaut,
        child: Icon(
          Icons.arrow_upward,
          size: 20 + largeurEcran * 0.01,
        ),
      ),
      // drawer: Drawer(
      //   elevation: 5,
      //   shadowColor: Couleur.bleu,
      //   child: ListView(
      //     children: [],
      //   ),
      // ),
      drawer: CustomDrawer(),
    );
  }
}
