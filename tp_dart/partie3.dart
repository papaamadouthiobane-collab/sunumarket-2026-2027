final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

final nouveautes = [
  {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "women's clothing", 'rating': 3.8},
  {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jewelery', 'rating': 3.0},
];

void main() {
  exo31();
  exo32();
  exo33();
  exo34();
}

// Exercice 3.1 : les catégories
void exo31() {
  List<String> categories = ['electronics', 'jewelery', "men's clothing", "women's clothing"];

  print('Nombre : ${categories.length}');
  print('Première : ${categories.first}');
  print('Dernière : ${categories.last}');

  categories.add('alimentation');
  print('Contient jewelery : ${categories.contains('jewelery')}');

  categories.remove("women's clothing");
  print(categories);
}

// Exercice 3.2 : un produit sous forme de map
void exo32() {
  // On fait une copie pour ne pas modifier le catalogue d'origine
  Map<String, dynamic> produit = Map<String, dynamic>.from(catalogue[0]);

  print('Titre : ${produit['title']}');
  print('Prix : ${produit['price']}');

  produit['price'] = 99.95;
  produit['stock'] = 12;

  print('Clé description existe : ${produit.containsKey('description')}');

  produit.forEach((cle, valeur) {
    print('$cle -> $valeur');
  });
}

// Exercice 3.3 : afficher le catalogue
void exo33() {
  for (var i = 0; i < catalogue.length; i++) {
    final p = catalogue[i];
    final prix = (p['price'] as double).toStringAsFixed(2);
    print('${i + 1}. ${p['title']} : $prix €');
  }
}

// Exercice 3.4 : l'opérateur spread
void exo34() {
  final List<Map<String, dynamic>> catalogueComplet = [...nouveautes, ...catalogue];

  print('Taille : ${catalogueComplet.length}'); // 8
  print('Originaux : ${nouveautes.length} et ${catalogue.length}'); // 2 et 6
}
