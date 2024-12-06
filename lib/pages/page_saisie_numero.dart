import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/provider/card_provider.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:provider/provider.dart';

class PageSaisieNumero extends StatefulWidget {
  final String titre;
  final double montant;

  const PageSaisieNumero({
    Key? key,
    required this.titre,
    required this.montant,
  }) : super(key: key);

  @override
  _PageSaisieNumeroState createState() => _PageSaisieNumeroState();
}

class _PageSaisieNumeroState extends State<PageSaisieNumero> {
  String numeroComplet = '';
  bool isLoading = false;

  Future<void> _processPayment(BuildContext context) async {
  // Afficher un indicateur de chargement
  showDialog(
    
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(child: CircularProgressIndicator()),
  );

  // Simuler un délai
  await Future.delayed(const Duration(seconds: 3));

  // Accéder au CartProvider pour vider le panier
  final cartProvider = context.read<CartProvider>();
  cartProvider.viderPanier();

  // Fermer le dialogue de chargement
  Navigator.pop(context);

  // Afficher un message de succès
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Paiement réussi ! Merci.")),
  );

  // Retourner à la page d'accueil
  context.go('/');
}


  @override
  Widget build(BuildContext context) {
    PhoneNumber initialNumber = PhoneNumber(isoCode: 'CM'); // Cameroun par défaut

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titre),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Montant : ${widget.montant.toStringAsFixed(2)} FCFA",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              "Entrez votre numéro de téléphone :",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            InternationalPhoneNumberInput(
              onInputChanged: (PhoneNumber number) {
                numeroComplet = number.phoneNumber ?? '';
                debugPrint("Numéro complet saisi : $numeroComplet");
              },
              initialValue: initialNumber,
              selectorConfig: const SelectorConfig(
                selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                showFlags: true,
              ),
              inputDecoration: const InputDecoration(
                labelText: 'Numéro de téléphone',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () {
                        if (numeroComplet.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Veuillez entrer un numéro valide."),
                            ),
                          );
                          return;
                        }
                        _processPayment(context);
                      },
                      child: const Text("Confirmer"),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
