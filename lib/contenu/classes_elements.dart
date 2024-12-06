DateTime aujourdhui = DateTime.now();

class Categories {
  int id;
  String nom;
  String image;
  Categories({required this.id, required this.nom, required this.image});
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

  // Ajouter une méthode fromJson pour convertir un JSON en un objet Produits
  factory Produits.fromJson(Map<String, dynamic> json) {
    return Produits(
      id: json['id'],
      nom: json['nom'],
      description: json['description'],
      categorie: json['categorie'],
      images: List<String>.from(json['images']),
      prix: json['prix'],
      prixBase: json['prixBase'],
    );
  }

  // Méthode toJson pour convertir l'objet Produits en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'categorie': categorie,
      'images': images,
      'prix': prix,
      'prixBase': prixBase,
    };
  }
}

class ElementsPanier {
  Produits produit;
  int quantite;

  ElementsPanier({required this.produit, this.quantite = 1});

  // Méthode toJson pour convertir un objet ElementsPanier en JSON
  Map<String, dynamic> toJson() {
    return {
      'produit': produit.toJson(), // Utilise la méthode toJson de Produits
      'quantite': quantite,
    };
  }

  // Ajouter une méthode fromJson pour convertir un JSON en un objet ElementsPanier
  factory ElementsPanier.fromJson(Map<String, dynamic> json) {
    return ElementsPanier(
      produit: Produits.fromJson(
          json['produit']), // Créer un objet Produits à partir du JSON
      quantite: json['quantite'],
    );
  }

  // Calcul du prix total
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
