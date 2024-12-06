import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/pages/page_custum.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/widgets/reduction.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:hn_tech/widgets/voir_aussi.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class PageDetailsProduit extends StatelessWidget {
  final Produits produit;

  const PageDetailsProduit({required this.produit, super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;

    // Filtrer les produits similaires pour exclure l'article en cours
    final produitsSimilaires =
        produits.where((p) => p.id != produit.id).toList();

    return MaPage(
      margeHorizontal: true,
      child: Column(
        children: [
          largeurEcran > 700
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ImagesArticle(produit: produit),
                    const SizedBox(width: 20),
                    Expanded(
                        child: Container(
                            constraints: BoxConstraints(maxWidth: 720),
                            child: DetailsArticle(produit: produit))),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImagesArticle(produit: produit),
                    const SizedBox(height: 16),
                    DetailsArticle(produit: produit),
                  ],
                ),
          // Passer uniquement les produits filtrés à VoirAussi
          VoirAussi(liste: produitsSimilaires, produitActuel: produit),
        ],
      ),
    );
  }
}

class ImagesArticle extends StatefulWidget {
  const ImagesArticle({super.key, required this.produit});
  final Produits produit;

  @override
  _ImagesArticleState createState() => _ImagesArticleState();
}

class _ImagesArticleState extends State<ImagesArticle> {
  late String imagePrincipale;

  @override
  void initState() {
    super.initState();
    imagePrincipale = widget.produit.images[0]; // Image principale par défaut
  }

  void changerImage(String nouvelleImage) {
    setState(() {
      imagePrincipale = nouvelleImage;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;
    return Container(
      constraints: BoxConstraints(maxWidth: 120 + largeurEcran * 0.2),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10, left: 8),
            width: 120 + largeurEcran * 0.2,
            height: (120 + largeurEcran * 0.2) / 1.4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(imagePrincipale),
            ),
          ),
          if (widget.produit.images.length > 1)
            Container(
              margin: const EdgeInsets.only(top: 10, left: 8, bottom: 4),
              constraints: BoxConstraints(maxHeight: 54 + largeurEcran * 0.032),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.produit.images.length,
                itemBuilder: (BuildContext context, int index) {
                  final image = widget.produit.images[index];
                  return InkWell(
                    onTap: () => changerImage(image),
                    onHover: (isHovering) {
                      if (isHovering) changerImage(image);
                    },
                    child: Container(
                      width: 48 + largeurEcran * 0.032,
                      height: 48 + largeurEcran * 0.032,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: imagePrincipale == image
                              ? Couleur.bleuClair
                              : Colors.transparent,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          image,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class DetailsArticle extends StatelessWidget {
  DetailsArticle({super.key, required this.produit});

  final formatPrix = NumberFormat("#,##0", "fr_FR");
  final Produits produit;

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre de l'article
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Text(
              produit.nom,
              style: Texte.titre(context),
            ),
          ),

          // Section d'informations
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Informations sur cet article",
                style: Texte.sousTitre(context),
              ),
              const SizedBox(height: 8),
              Text(
                produit.description,
                style: Texte.description(context),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Section du prix et des réductions
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${formatPrix.format(produit.prix)} FCFA",
                  style: Texte.prix(context)),
              const SizedBox(height: 8),
              if (produit.prix < produit.prixBase) Reduction(produit: produit),
            ],
          ),

          const SizedBox(height: 16),

          // Bouton Ajouter au panier
          Tooltip(
            message: "Ajouter le produit ${produit.nom} au panier",
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                backgroundColor: Couleur.bleu,
                elevation: 8,
                minimumSize: Size(
                  largeurEcran > 700 ? largeurEcran * 0.5 : double.infinity,
                  48,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Provider.of<CartProvider>(context, listen: false)
                    .ajouterPanier(produit);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Produit ajouté au panier avec succès"),
                  ),
                );
              },
              icon: const Icon(Icons.shopping_cart, color: Colors.white),
              label: Text(
                "Ajouter au panier",
                style: Texte.sousTitre(context).copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
