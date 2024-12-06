<<<<<<< HEAD
=======
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import 'package:http_auth/http_auth.dart';

class PaypalServices {
  final String domain = "https://api.sandbox.paypal.com"; // Testing mode
  // final String domain = "https://api.paypal.com"; // Production mode

  final String clientId =
      'AQwcWwzgBwqQxiS_Aq7TSkOE9_YvQJuW2hSMKvden3zjTRw5o50pb1sfH_Vga3G1ey63AaQ78qBo9HKi'; // Remplacez par vos identifiants
  final String secret =
      'ED34Pz7DKRGU-Uc_p41q9dNoNuL-hXM2Qu6UhjiUfMuVnCq2yqreti8Sfx9lbO9W0bZzMmwwx8wkYIwD'; // Remplacez par vos identifiants

  /// Obtient un token d'accès depuis PayPal
  Future<String?> getAccessToken() async {
    try {
      var client = BasicAuthClient(clientId, secret);
      var response = await client.post(
        Uri.parse('$domain/v1/oauth2/token?grant_type=client_credentials'),
      );

      if (response.statusCode == 200) {
        final body = convert.jsonDecode(response.body);
        return body["access_token"];
      } else {
        // Gestion des erreurs en cas de réponse non 200
        final errorBody = convert.jsonDecode(response.body);
        throw Exception(
            "Erreur lors de la récupération du token : ${errorBody['error_description'] ?? 'Erreur inconnue'}. Code HTTP : ${response.statusCode}");
      }
    } catch (e) {
      // Log spécifique à la méthode `getAccessToken`
      print("Erreur dans getAccessToken : $e");
      rethrow;
    }
  }

  /// Génère une demande de paiement PayPal
  Future<Map<String, String>?> createPaypalPayment(
      Map<String, dynamic> transactions, String accessToken) async {
    try {
      var response = await http.post(
        Uri.parse("$domain/v1/payments/payment"),
        body: convert.jsonEncode(transactions),
        headers: {
          "content-type": "application/json",
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 201) {
        final body = convert.jsonDecode(response.body);
        if (body["links"] != null && body["links"].isNotEmpty) {
          List links = body["links"];

          String executeUrl = "";
          String approvalUrl = "";
          final approvalLink = links.firstWhere(
              (o) => o["rel"] == "approval_url",
              orElse: () => null);
          if (approvalLink != null) {
            approvalUrl = approvalLink["href"];
          }
          final executeLink = links.firstWhere((o) => o["rel"] == "execute",
              orElse: () => null);
          if (executeLink != null) {
            executeUrl = executeLink["href"];
          }
          return {"executeUrl": executeUrl, "approvalUrl": approvalUrl};
        }
        return null;
      } else {
        // Gestion des erreurs
        final errorBody = convert.jsonDecode(response.body);
        throw Exception(
            "Erreur lors de la création du paiement : ${errorBody['message'] ?? 'Erreur inconnue'}. Code HTTP : ${response.statusCode}");
      }
    } catch (e) {
      // Log spécifique à la méthode `createPaypalPayment`
      print("Erreur dans createPaypalPayment : $e");
      rethrow;
    }
  }

  /// Effectue le processus de paiement
  Future<String?> executePayment(
      String url, String payerId, String accessToken) async {
    try {
      var response = await http.post(
        Uri.parse(url),
        body: convert.jsonEncode({"payer_id": payerId}),
        headers: {
          "content-type": "application/json",
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final body = convert.jsonDecode(response.body);
        return body["id"];
      } else {
        // Gestion des erreurs
        final errorBody = convert.jsonDecode(response.body);
        throw Exception(
            "Erreur lors de l'exécution du paiement : ${errorBody['message'] ?? 'Erreur inconnue'}. Code HTTP : ${response.statusCode}");
      }
    } catch (e) {
      // Log spécifique à la méthode `executePayment`
      print("Erreur dans executePayment : $e");
      rethrow;
    }
  }
}
>>>>>>> 8ddb00c331d3544ce92c1bc76ea901b9083fb344
