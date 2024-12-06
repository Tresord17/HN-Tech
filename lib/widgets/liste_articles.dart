import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';

class ListeArticle extends StatefulWidget {
  const ListeArticle({
    super.key,
    required this.liste,
  });
  final List<Produits> liste;

  @override
  State<ListeArticle> createState() => _ListeArticleState();
}

class _ListeArticleState extends State<ListeArticle> {
  final List<bool> _hovering = [];

  @override
  void initState() {
    super.initState();
    // Initialiser les états de hovering pour tous les articles
    _hovering.addAll(List<bool>.filled(widget.liste.length, false));
  }

  @override
  Widget build(BuildContext context) {
    final formatPrix =
        NumberFormat("#,##0", "fr_FR"); // Permet de formater le prix
    double largeurEcran = MediaQuery.of(context).size.width;

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300,
        childAspectRatio: 0.8,
        crossAxisSpacing: 4,
        mainAxisSpacing: 16,
      ),
      itemCount: widget.liste.length,
      itemBuilder: (context, index) {
        return MouseRegion(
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
          child: AnimatedScale(
            scale: _hovering[index] ? 1.1 : 1.0, // Zoom de la Card entière
            duration: const Duration(milliseconds: 200),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: InkWell(
                onTap: () {
                  // Accède au produit correspondant
                  context.push(
                    '/catalogue/${widget.liste[index].nom.replaceAll(" ", "_").toLowerCase()}',
                    extra: widget.liste[index],
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.only(left: 16, right: 8, bottom: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 24 + largeurEcran * 0.13,
                        child: Image.asset(
                          // Image de l'article
                          widget.liste[index].images[0],
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            // Nom de l'article
                            widget.liste[index].nom,
                            style: Texte.titre(context),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${formatPrix.format(widget.liste[index].prix)} FCFA",
                                style: Texte.prix(context).copyWith(
                                  fontSize: 12 + largeurEcran * 0.0064,
                                ),
                              ),
                              // Affichage de la réduction
                              if (widget.liste[index].prix <
                                  widget.liste[index].prixBase)
                                Reduction(produit: widget.liste[index])
                              else
                                const SizedBox(),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
