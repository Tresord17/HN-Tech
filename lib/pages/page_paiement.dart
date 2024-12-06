<<<<<<< HEAD
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';

class PagePaiementTest extends StatelessWidget {
  const PagePaiementTest({Key? key}) : super(key: key);
=======
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/backend/paypalService.dart';
import 'package:url_launcher/url_launcher.dart'; // Assurez-vous que le chemin est correct.

class PagePaiement extends StatelessWidget {
  const PagePaiement({super.key});
>>>>>>> 8ddb00c331d3544ce92c1bc76ea901b9083fb344

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test de paiement PayPal'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            log("Bouton pressé, ouverture de PayPal...");
            _navigateToPaypalCheckout(context);
          },
          child: const Text('Payer avec PayPal'),
        ),
      ),
    );
  }

  void _navigateToPaypalCheckout(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (BuildContext context) => PaypalCheckoutView(
        sandboxMode: true, // Test en mode Sandbox
        clientId: "VOTRE_CLIENT_ID", // Remplacez par vos vraies clés
        secretKey: "VOTRE_SECRET_KEY",
        transactions: [
          {
            "amount": {
              "total": '20.00',
              "currency": "USD",
              "details": {
                "subtotal": '20.00',
                "shipping": '0',
                "shipping_discount": 0
              }
            },
            "description": "Test de paiement simple",
            "item_list": {
              "items": [
                {
                  "name": "Produit de Test",
                  "quantity": 1,
                  "price": '20.00',
                  "currency": "USD"
                }
              ]
            }
          }
        ],
        note: "Test de commande PayPal",
        onSuccess: (Map params) async {
          log("Paiement réussi : $params");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Paiement réussi ! Merci !")),
          );
          Navigator.pop(context);
        },
        onError: (error) {
          log("Erreur : $error");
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
}
