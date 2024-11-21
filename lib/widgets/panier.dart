import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/mes_articles.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ShoppingCartHeader extends StatelessWidget {
  const ShoppingCartHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(width: .5, color: Couleur.bleu20))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [Text("Panier", style: Texte.titre)],
        ),
      ),
    );
  }
}

//Panier non vide
class ShoppingCardBody extends StatelessWidget {
  const ShoppingCardBody({super.key});

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;
    final panier = Provider.of<CartProvider>(context);
    final formatPrix = NumberFormat("#,##0", "fr_FR");
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          height: 480,
          child: ListView.builder(
            itemCount: panier.cartItems.length,
            itemBuilder: (context, index) {
              final item = panier.cartItems[index];
              return Card(
                elevation: 8,
                child: Row(
                  children: [
                    Container(
                      // Image de l'article
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(8)),
                      height: 120,
                      width: 120,
                      child: Image.asset(item.produit.images[0]),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.produit.nom,
                          style: Texte.sousTitre,
                          overflow: TextOverflow.clip,
                        ),
                        Row(
                          children: [
                            Text(
                              // Prix de l'article
                              "${formatPrix.format(item.produit.prix)} FCFA",
                              style: Texte.prix,
                            ),
                          ],
                        ),
                        Row(
                          // Bouttons ajouter, retirer, supprimer
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              style: IconButton.styleFrom(
                                  backgroundColor: Couleur.bleu,
                                  iconSize: 12 + largeurEcran * 0.01),
                              icon: Icon(
                                Icons.add,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                panier.ajouterQuantite(index);
                              },
                            ),
                            Container(
                                // Quantite
                                padding: EdgeInsets.symmetric(
                                    horizontal: 4 + largeurEcran * 0.005),
                                margin: EdgeInsets.symmetric(
                                    horizontal: 4 + largeurEcran * 0.005),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                        width: 2, color: Couleur.bleu)),
                                child: Text(
                                  "${item.quantite}",
                                  style: Texte.sousTitre
                                      .copyWith(color: Couleur.rouge),
                                )),
                            IconButton(
                              style: IconButton.styleFrom(
                                  backgroundColor: Couleur.bleu,
                                  iconSize: 12 + largeurEcran * 0.01),
                              icon: Icon(
                                Icons.remove,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                panier.reduireQuantite(index);
                              },
                            ),
                            IconButton(
                              style: IconButton.styleFrom(
                                  backgroundColor: Couleur.rouge,
                                  iconSize: 12 + largeurEcran * 0.01),
                              icon: Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                panier.retirerPanier(produits[index]);
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Container(
          decoration: BoxDecoration(
              border: Border.symmetric(
                  horizontal: BorderSide(width: 4, color: Couleur.bleu))),
          alignment: Alignment.center,
          padding: EdgeInsets.only(left: 4, top: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Total  ${formatPrix.format(panier.prixTotal)} FCFA",
                    style: Texte.prix,
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                      style:
                          IconButton.styleFrom(backgroundColor: Couleur.rouge),
                      onPressed: () {
                        panier.viderPanier();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Votre panier a été vidé")),
                        );
                      },
                      icon: Icon(
                        Icons.delete_rounded,
                        color: Colors.white,
                      ))
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    backgroundColor: Couleur.bleu,
                    elevation: 8,
                    minimumSize: Size(largeurEcran * 0.84, 60),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8))),
                onPressed: () {},
                child: Text(
                  "Valider le paiement",
                  style: Texte.sousTitre.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
