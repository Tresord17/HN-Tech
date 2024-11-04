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
}
