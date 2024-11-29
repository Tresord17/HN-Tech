DateTime aujourdhui = DateTime.now();

class Categories {
  int id;
  String nom;
  Categories({required this.id, required this.nom});
}

class Produits {
  int id;
  String nom;
  String description;
  int categorie;
  List<String> images;
  double prix;
  double prixBase;

  Produits({
    required this.id,
    required this.nom,
    required this.description,
    required this.categorie,
    required this.images,
    required this.prix,
    required this.prixBase,
  });
}

class ElementsPanier {
  Produits produit;
  int quantite;

  ElementsPanier({required this.produit, this.quantite = 1});
  double get prixTotal => produit.prix * quantite;
}



// class Panier {
//   final List<ElementsPanier> _articles = [];
//   List<ElementsPanier> get articles => _articles;
//   void ajouterPanier(ElementsPanier produits) {
//     // final indice = _articles
//     //     .indexWhere((article) => article.produits.id == produits.produits.id);
//   }
// }
