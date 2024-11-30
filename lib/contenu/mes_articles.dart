import 'package:hn_tech/contenu/classes_elements.dart';

List<Produits> produits = [
  Produits(
    id: 1,
    nom: "Manette PS4",
    description: "Découvrez la superbe manette PS4 pour vos jeux",
    categorie: 1,
    images: ["assets/images/accessoires/Manette_PS4.png"],
    prix: 8500,
    prixBase: 10000,
  ),
  Produits(
    id: 2,
    nom: "Manette PS3",
    description: "Découvrez la superbe manette PS3 pour vos jeux",
    categorie: 1,
    images: ["assets/images/accessoires/Manette_PS4.png"],
    prix: 5000,
    prixBase: 7500,
  ),
  Produits(
    id: 3,
    nom: "HP Envy",
    description: "Découvrez la superbe manette PS4 pour vos jeux",
    categorie: 2,
    images: ["assets/images/ordinateurs/HP_envy.png"],
    prix: 220000,
    prixBase: 240000,
  ),
  Produits(
    id: 4,
    nom: "DELL Latitude 5580",
    description: "Découvrez la satan 2",
    categorie: 2,
    images: ["assets/images/ordinateurs/Dell_latitude_5580.png"],
    prix: 200000,
    prixBase: 215000,
  ),
  Produits(
    id: 5,
    nom: "MacBook 2020",
    description: "Découvrez le MacBook 2020",
    categorie: 2,
    images: ["assets/images/ordinateurs/Macbook_2020.png"],
    prix: 450000,
    prixBase: 500000,
  ),
  Produits(
    id: 6,
    nom: "Lenovo Thinkpad",
    description: "Découvrez le Lonovo Thinkpad",
    categorie: 2,
    images: ["assets/images/ordinateurs/Lenovo.png"],
    prix: 8500,
    prixBase: 10000,
  ),
];

void supprimerProduit(Produits produit) {
  produits.remove(produit); // Retire le produit de la liste
}
