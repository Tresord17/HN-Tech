import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hn_tech/contenu/classes_elements.dart';

class CartProvider extends ChangeNotifier {
  final List<ElementsPanier> _cartItems = [];

  // Récupérer la liste des articles dans le panier
  List<ElementsPanier> get cartItems => _cartItems;

  // Calculer le prix total des articles dans le panier
  double get prixTotal {
    return _cartItems.fold(0.0, (sum, item) => sum + item.prixTotal);
  }

  // Constructor pour charger le panier depuis shared_preferences
  CartProvider() {
    _loadCartItems();
  }

  // Charger les articles du panier depuis shared_preferences
  Future<void> _loadCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartData = prefs.getString('cart_items');
    
    if (cartData != null) {
      List<dynamic> decodedData = jsonDecode(cartData);
      _cartItems.addAll(
        decodedData.map((item) => ElementsPanier.fromJson(item)).toList(),
      );
    }
    notifyListeners();
  }

  // Sauvegarder les articles du panier dans shared_preferences
  Future<void> _saveCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> cartJson = _cartItems.map((item) => item.toJson()).toList();
    await prefs.setString('cart_items', jsonEncode(cartJson));
  }

  // Ajouter un produit au panier
  void ajouterPanier(Produits produit) {
    final index =
        _cartItems.indexWhere((item) => item.produit.id == produit.id);
    if (index >= 0) {
      _cartItems[index].quantite += 1;
    } else {
      _cartItems.add(ElementsPanier(produit: produit));
    }
    _saveCartItems(); // Sauvegarder après modification
    notifyListeners();
  }

  // Retirer un produit du panier
  void retirerPanier(int index) {
    _cartItems.removeAt(index);
    _saveCartItems(); // Sauvegarder après modification
    notifyListeners();
  }

  // Ajouter une quantité pour un produit
  void ajouterQuantite(int index) {
    if (index >= 0) {
      _cartItems[index].quantite++;
      _saveCartItems(); // Sauvegarder après modification
      notifyListeners();
    }
  }

  // Réduire la quantité d'un produit
  void reduireQuantite(int index) {
    if (index >= 0) {
      if (_cartItems[index].quantite > 1) {
        _cartItems[index].quantite--;
      } else {
        _cartItems.removeAt(index); // Supprime le produit si quantité = 0
      }
      _saveCartItems(); // Sauvegarder après modification
      notifyListeners();
    }
  }

  // Vider le panier
  void viderPanier() {
    _cartItems.clear(); // Correct : ajoutez les parenthèses
    _saveCartItems(); // Sauvegarder après modification
    notifyListeners();
  }

  // Obtenir la liste des articles du panier
  List<ElementsPanier> getCartItemsList() {
    return List<ElementsPanier>.from(_cartItems);
  }
}
