import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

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
        // Liste des articles
        SizedBox(
          height: 420,
          child: ListView.builder(
            itemCount: panier.cartItems.length,
            itemBuilder: (context, index) {
              final item = panier.cartItems[index];
              return Card(
                elevation: 8,
                child: Row(
                  children: [
                    // Image de l'article
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      height: 120,
                      width: 120,
                      child: Image.asset(item.produit.images[0]),
                    ),
                    const SizedBox(width: 16),
                    // Détails de l'article
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.produit.nom,
                            style: Texte.sousTitre
                                .copyWith(fontSize: 14 + largeurEcran * 0.004),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              // Boutons d'action
                              iconActionButton(
                                context,
                                () => panier.ajouterQuantite(index),
                                Couleur.bleu,
                                Icons.add,
                              ),
                              Card(
                                margin: EdgeInsets.symmetric(horizontal: 8),
                                elevation: 8,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 16),
                                  child: Text(
                                    "${item.quantite}",
                                    style: Texte.sousTitre.copyWith(
                                      fontSize: 12 + largeurEcran * 0.004,
                                      color: Couleur.rouge,
                                    ),
                                  ),
                                ),
                              ),
                              iconActionButton(
                                context,
                                () => panier.reduireQuantite(index),
                                Couleur.bleu,
                                Icons.remove,
                              ),
                              iconActionButton(
                                context,
                                () => panier.retirerPanier(index),
                                Couleur.rouge,
                                Icons.delete,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          RichText(
                            text: TextSpan(
                              style: Texte.sousTitre.copyWith(
                                  fontSize: 14 + largeurEcran * 0.004),
                              children: [
                                TextSpan(
                                    text:
                                        "${formatPrix.format(item.produit.prix)} x "),
                                TextSpan(
                                  text: "${item.quantite} ",
                                  style: TextStyle(
                                      color: Couleur.rouge,
                                      fontWeight: FontWeight.bold),
                                ),
                                const TextSpan(text: "= "),
                                TextSpan(
                                  text:
                                      "${formatPrix.format(item.prixTotal)} FCFA",
                                  style: Texte.sousTitre.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16 + largeurEcran * 0.004,
                                      color: Couleur.bleuClair),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        // Résumé du panier
        Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.only(top: 16),
          child: Column(
            children: [
              Container(
                width: largeurEcran * 0.64,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  border: Border.all(color: Couleur.bleu),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(8)),
                ),
                child: Text(
                  textAlign: TextAlign.center,
                  "Total  ${formatPrix.format(panier.prixTotal)} FCFA",
                  style: Texte.prix.copyWith(
                    fontSize: 14 + largeurEcran * 0.006,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  backgroundColor: Couleur.bleu,
                  foregroundColor: Couleur.bleuClair,
                  elevation: 8,
                  minimumSize: Size(largeurEcran * 0.64, 60),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(8),
                    ),
                  ),
                ),
                onPressed: () {
                  context.push('/paiement');
                },
                child: Text(
                  "Passer au paiement",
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

  Widget iconActionButton(BuildContext context, VoidCallback action,
      Color couleur, IconData icone) {
    double largeurEcran = MediaQuery.of(context).size.width;
    return IconButton(
      constraints: BoxConstraints(
        minWidth: 16 + largeurEcran * 0.01, // Largeur minimale du bouton
        minHeight: 16 + largeurEcran * 0.01, // Hauteur minimale du bouton
      ),
      iconSize: 12 + largeurEcran * 0.01,
      style: IconButton.styleFrom(
        backgroundColor: couleur,
      ),
      icon: Icon(
        icone,
        color: Colors.white,
      ),
      onPressed: action,
    );
  }
}
