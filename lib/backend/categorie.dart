import 'package:flutter/material.dart';
import 'categorie_service.dart';

class CategoriePage extends StatefulWidget {
  const CategoriePage({super.key});

  @override
  _CategoriePageState createState() => _CategoriePageState();
}

class _CategoriePageState extends State<CategoriePage> {
  final TextEditingController _categorieController = TextEditingController();
  final CategorieService _categorieService = CategorieService();

  List<Map<String, dynamic>> categories = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final loadedCategories = await _categorieService.loadCategories();
      setState(() {
        categories = loadedCategories;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur lors du chargement des catégories")),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showCategoryForm([String? id]) {
    if (id != null) {
      final category = categories.firstWhere((cat) => cat['id'] == id);
      _categorieController.text = category['name'];
    } else {
      _categorieController.clear();
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(id == null ? 'Ajouter une catégorie' : 'Modifier une catégorie'),
          content: TextField(
            controller: _categorieController,
            decoration: const InputDecoration(hintText: 'Nom de la catégorie'),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () async {
                if (id == null) {
                  await _addCategory();
                } else {
                  await _editCategory(id);
                }
                Navigator.pop(context);
              },
              child: Text(id == null ? 'Ajouter' : 'Modifier'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _addCategory() async {
    try {
      await _categorieService.addCategory(_categorieController.text.trim());
      _loadCategories();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : ${e.toString()}")),
      );
    }
  }

  Future<void> _editCategory(String id) async {
    try {
      await _categorieService.editCategory(id, _categorieController.text.trim());
      _loadCategories();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : ${e.toString()}")),
      );
    }
  }

  Future<void> _deleteCategory(String id) async {
    try {
      await _categorieService.deleteCategory(id);
      _loadCategories();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : ${e.toString()}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des Catégories'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            ElevatedButton(
              onPressed: () => _showCategoryForm(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('Ajouter une catégorie'),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : Expanded(
                    child: ListView.builder(
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return Card(
                          elevation: 5,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            title: Text(category['name']),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {
                                    _showCategoryForm(category['id']);
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () {
                                    _deleteCategory(category['id']);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
