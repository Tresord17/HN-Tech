import 'package:cloud_firestore/cloud_firestore.dart';

class CategorieService {
  final CollectionReference _categorieCollection =
      FirebaseFirestore.instance.collection('categorie');

  Future<List<Map<String, dynamic>>> loadCategories() async {
    QuerySnapshot snapshot = await _categorieCollection.get();
    return snapshot.docs.map((doc) {
      return {'id': doc.id, 'name': doc['name']};
    }).toList();
  }

  Future<void> addCategory(String name) async {
    if (name.isEmpty) {
      throw Exception("Le nom de la catégorie ne peut pas être vide.");
    }
    await _categorieCollection.add({'name': name.trim()});
  }

  Future<void> editCategory(String id, String name) async {
    if (name.isEmpty) {
      throw Exception("Le nom de la catégorie ne peut pas être vide.");
    }
    await _categorieCollection.doc(id).update({'name': name.trim()});
  }

  Future<void> deleteCategory(String id) async {
    await _categorieCollection.doc(id).delete();
  }
}
