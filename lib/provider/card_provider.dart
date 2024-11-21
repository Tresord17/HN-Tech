import 'package:flutter/material.dart';
import 'package:hn_tech/contenu/classes_elements.dart';

class CartProvider extends ChangeNotifier {
  final List<ElementsPanier> _cartItems = [];

  // Récupérer la liste des articles dans le panier
  List<ElementsPanier> get cartItems => _cartItems;

  // Calculer le prix total des articles dans le panier
  double get prixTotal {
    return _cartItems.fold(0.0, (sum, item) => sum + item.prixTotal);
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
    notifyListeners();
  }

  // Retirer un produit du panier
  void retirerPanier(Produits produit) {
    _cartItems.removeWhere((item) => item.produit.id == produit.id);
    notifyListeners();
  }

  // Ajouter une quantité pour un produit
  void ajouterQuantite(int idProduit) {
    final index = _cartItems.indexWhere((item) => item.produit.id == idProduit);
    if (index >= 0) {
      _cartItems[index].quantite += 1;
      notifyListeners();
    }
  }

  // Réduire la quantité d'un produit
  void reduireQuantite(int idProduit) {
    final index = _cartItems.indexWhere((item) => item.produit.id == idProduit);
    if (index >= 0) {
      if (_cartItems[index].quantite > 1) {
        _cartItems[index].quantite -= 1;
      } else {
        _cartItems.removeAt(index); // Supprime le produit si quantité = 0
      }
      notifyListeners();
    }
  }

  // Vider le panier
  void viderPanier() {
    _cartItems.clear(); // Correct : ajoutez les parenthèses
    notifyListeners();
  }

  // Obtenir la liste des articles du panier
  List<ElementsPanier> getCartItemsList() {
    return List<ElementsPanier>.from(_cartItems);
  }
}
