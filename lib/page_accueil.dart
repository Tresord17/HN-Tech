import 'package:flutter/material.dart';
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
        duration: const Duration(microseconds: 750), curve: Curves.easeIn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Appbar(),
      body: ListView(
        controller: _scrollController,
      ),
      floatingActionButton: IconButton(
        onPressed: scrollEnHaut,
        icon: const Icon(Icons.arrow_upward),
        style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Couleur.bleu)),
      ),
    );
  }
}
