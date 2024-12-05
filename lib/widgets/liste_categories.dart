import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/widgets/style.dart';

class ListeCategories extends StatefulWidget {
  const ListeCategories({super.key});

  @override
  State<ListeCategories> createState() => _ListeCategoriesState();
}

class _ListeCategoriesState extends State<ListeCategories> {
  final List<bool> _hovering = [];

  @override
  void initState() {
    super.initState();
    // Initialiser les états de hovering à false pour toutes les catégories
    _hovering.addAll(List<bool>.filled(categories.length, false));
  }

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Nos catégories",
          style: Texte.titre(context),
        ),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.only(bottom: 8),
          height: 128 + largeurEcran * 0.08,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () {
                  context.push(
                    '/categorie/${categories[index].nom.toLowerCase().replaceAll(" ", "_")}',
                    extra: categories[index],
                  );
                },
                child: MouseRegion(
                  onEnter: (_) {
                    setState(() {
                      _hovering[index] = true;
                    });
                  },
                  onExit: (_) {
                    setState(() {
                      _hovering[index] = false;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        AnimatedScale(
                          scale: _hovering[index] ? 1.2 : 1.0, // Zoom au survol
                          duration: const Duration(milliseconds: 200),
                          child: CircleAvatar(
                            radius: 60 + largeurEcran * 0.02,
                            backgroundColor:
                                Colors.grey.shade200, // Fond du cercle
                            backgroundImage:
                                AssetImage(categories[index].image),
                          ),
                        ),
                        const SizedBox(height: 8),
                        largeurEcran > 700
                            ? Text(
                                categories[index].nom,
                                style: Texte.sousTitre(context),
                                textAlign: TextAlign.center,
                              )
                            : SizedBox(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
