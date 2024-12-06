import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:hn_tech/pages/page_saisie_numero.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:provider/provider.dart';

import 'package:hn_tech/provider/card_provider.dart';

class PagePaiement extends StatelessWidget {
  const PagePaiement({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItems = cartProvider.cartItems;
    final prixTotal = cartProvider.prixTotal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Résumé du panier',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return ListTile(
                  title: Text(item.produit.nom),
                  subtitle: Text(
                      'Quantité : ${item.quantite} - Prix total : ${item.prixTotal.toStringAsFixed(2)} FCFA'),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Total : ${prixTotal.toStringAsFixed(2)} FCFA',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Bouton PayPal
                    ElevatedButton.icon(
                      onPressed: () => _navigateToPaypalCheckout(
                          context, prixTotal, cartProvider),
                      label: const Text('Payer avec PayPal'),
                      icon: const Icon(Icons.payment),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.blue[800],
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 24),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Bouton MTN Mobile Money
                    ElevatedButton(
                      onPressed: () =>
                          _processMTNMobileMoney(context, prixTotal),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 255, 204, 74),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 24),
                      ),
                      child: Text(
                        'MTN Mobile Money',
                        style: Texte.texteNormal(context),
                      ),
                      child: const Text(
                        'MTN Mobile Money',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Bouton Orange Mobile Money
                    ElevatedButton(
                      onPressed: () =>
                          _processOrangeMobileMoney(context, prixTotal),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 255, 115, 0),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 24),
                      ),
                      child: Text(
                        'Orange Money',
                        style: Texte.texteNormal(context),
                      ),
                      child: const Text(
                        'Orange Money',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToPaypalCheckout(
      BuildContext context, double prixTotal, CartProvider cartProvider) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (BuildContext context) => PaypalCheckoutView(
        sandboxMode: true, // Test en mode Sandbox
        clientId:
            "AQwcWwzgBwqQxiS_Aq7TSkOE9_YvQJuW2hSMKvden3zjTRw5o50pb1sfH_Vga3G1ey63AaQ78qBo9HKi",
        secretKey:
            "ED34Pz7DKRGU-Uc_p41q9dNoNuL-hXM2Qu6UhjiUfMuVnCq2yqreti8Sfx9lbO9W0bZzMmwwx8wkYIwD",
        transactions: [
          {
            "amount": {
              "total": prixTotal.toStringAsFixed(2),
              "currency": "USD",
              "details": {
                "subtotal": prixTotal.toStringAsFixed(2),
                "shipping": '0',
                "shipping_discount": 0
              }
            },
            "description": "Paiement de la commande",
            "item_list": {
              "items": cartProvider.cartItems.map((item) {
                return {
                  "name": item.produit.nom,
                  "quantity": item.quantite,
                  "price": (item.prixTotal / item.quantite).toStringAsFixed(2),
                  "currency": "USD"
                };
              }).toList()
            },
          }
        ],
        note: "Merci pour votre commande. Contactez-nous si besoin.",
        onSuccess: (Map params) async {
          log("Paiement réussi : $params");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Paiement réussi ! Merci !")),
          );

          // Videz le panier après un succès
          cartProvider.viderPanier();
          Navigator.pop(context);
        },
        onError: (error) {
          log("Erreur de paiement : $error");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Erreur de paiement : $error")),
          );
          Navigator.pop(context);
        },
        onCancel: () {
          log("Paiement annulé");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Paiement annulé.")),
          );
          Navigator.pop(context);
        },
      ),
    ));
  }

  void _processMTNMobileMoney(BuildContext context, double prixTotal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PageSaisieNumero(
          titre: "Paiement MTN Mobile Money",
          montant: prixTotal,
        ),
      ),
    );
  }

  void _processOrangeMobileMoney(BuildContext context, double prixTotal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PageSaisieNumero(
          titre: "Paiement Orange Money",
          montant: prixTotal,
        ),
      ),
    );
  }
}
