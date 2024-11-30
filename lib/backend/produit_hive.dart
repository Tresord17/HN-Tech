import 'package:hive/hive.dart';

part 'produit_hive.g.dart'; // Hive générera du code pour cela

@HiveType(typeId: 1) // L'ID de type doit être unique
class Produits {
  @HiveField(0) // Indiquer l'index du champ
  final int id;
  
  @HiveField(1)
  final String nom;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final int categorie;
  
  @HiveField(4)
  final List<String> images;
  
  @HiveField(5)
  final double prix;
  
  @HiveField(6)
  final double prixBase;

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
