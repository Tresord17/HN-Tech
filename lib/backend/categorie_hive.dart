import 'package:hive/hive.dart';

part 'categorie_hive.g.dart'; // Génère le fichier avec build_runner

@HiveType(typeId: 0) // TypeId unique pour cette classe
class Categories {
  @HiveField(0) // Champs indexés pour la sérialisation
  int id;

  @HiveField(1)
  String nom;

  Categories({required this.id, required this.nom});
}
