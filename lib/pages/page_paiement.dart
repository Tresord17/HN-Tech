import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hn_tech/contenu/classes_elements.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:hn_tech/backend/paypalService.dart';
import 'package:url_launcher/url_launcher.dart'; // Assurez-vous que le chemin est correct.

class PagePaiement extends StatelessWidget {
  const PagePaiement({Key? key}) : super(key: key);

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total : ${prixTotal.toStringAsFixed(2)} FCFA',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Choisissez votre méthode de paiement :',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    _initiatePaypalPayment(context, prixTotal, cartProvider);
                  },
                  
                  label: const Text('Payer avec PayPal'),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white, backgroundColor: Colors.blue[800],
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    _initiatePayment(context, prixTotal, cartProvider);
                  },
                  child: const Text('Payer par une autre méthode'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _initiatePayment(BuildContext context, double prixTotal,
      CartProvider cartProvider) async {
    try {
      final result = await Future.delayed(
          const Duration(seconds: 2), () => 'Paiement validé');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );

      cartProvider.viderPanier();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du paiement : $e')),
      );
    }
  }

  void _initiatePaypalPayment(BuildContext context, double prixTotal,
      CartProvider cartProvider) async {
    final paypalServices = PaypalServices();

    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Connexion à PayPal...')),
      );

      // Obtenez l'access token depuis PayPal
      final accessToken = await paypalServices.getAccessToken();

      if (accessToken == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Erreur lors de l\'authentification PayPal.')),
        );
        return;
      }

      // Créez une requête de paiement
      final paymentResponse = await paypalServices.createPaypalPayment({
        "intent": "sale",
        "payer": {"payment_method": "paypal"},
        "transactions": [
          {
            "amount": {
              "total": prixTotal.toStringAsFixed(2),
              "currency": "USD",
            },
            "description": "Paiement de la commande"
          }
        ],
        "redirect_urls": {
          "return_url": "https://example.com/return", // Mettez votre URL de retour
          "cancel_url": "https://example.com/cancel", // Mettez votre URL d'annulation
        }
      }, accessToken);

      if (paymentResponse != null) {
        final approvalUrl = paymentResponse['approvalUrl'];
        if (approvalUrl != null && approvalUrl.isNotEmpty) {
          // Redirection vers l'URL d'approbation de PayPal
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Redirection vers PayPal...')),
          );
          // Utilisez un package comme `url_launcher` pour ouvrir l'URL
           await launchUrl(Uri.parse(approvalUrl));
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Erreur lors de la création du paiement PayPal.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du paiement PayPal : $e')),
      );
    }
  }
}
