import 'package:flutter/material.dart';

class ReturnPage extends StatelessWidget {
  final String? paymentId;
  final String? payerId;

  const ReturnPage({Key? key, this.paymentId, this.payerId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paiement Réussi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Merci pour votre achat !',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text('ID de paiement : ${paymentId ?? "Non disponible"}'),
            Text('ID du payeur : ${payerId ?? "Non disponible"}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Retour à la page précédente
              },
              child: const Text('Retourner à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}
