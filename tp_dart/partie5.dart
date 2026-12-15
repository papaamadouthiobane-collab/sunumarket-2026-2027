final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

void main() {
  exo51();
  exo52();
  exo53();
  exo54();
}

// Exercice 5.1 : badge de prix
String badgePrix(double prix) {
  if (prix < 20) {
    return 'Petit prix';
  } else if (prix < 100) {
    return 'Prix moyen';
  } else {
    return 'Premium';
  }
}

void exo51() {
  for (final p in catalogue) {
    print('${p['title']} : ${badgePrix(p['price'])}');
  }
}

// Exercice 5.2 : frais de livraison (ternaire sur une seule ligne)
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;

void exo52() {
  print('Livraison pour 30 € : ${fraisLivraison(30)} €');
  print('Livraison pour 120 € : ${fraisLivraison(120)} €');
}

// Exercice 5.3 : les boucles
void exo53() {
  // for classique, avec l'index
  for (var i = 0; i < catalogue.length; i++) {
    final p = catalogue[i];
    print('${i + 1}. ${p['title']} : ${(p['price'] as double).toStringAsFixed(2)} €');
  }

  // for-in : compter les produits notés 4 ou plus
  var nbBienNotes = 0;
  for (final p in catalogue) {
    if (p['rating'] >= 4) {
      nbBienNotes++;
    }
  }
  print('Produits notés >= 4 : $nbBienNotes');

  // while : stock de 5, chaque client en achète 2
  var stock = 5;
  while (stock >= 2) {
    stock -= 2;
    print('Stock restant : $stock');
  }
  print('Rupture de stock');
}

// Exercice 5.4 : codes promo (switch / case)
double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;
    case 'TABASKI':
      return sousTotal * 0.20;
    case 'SUNU5':
      return 5;
    default:
      print('Code promo invalide');
      return 0;
  }
}

void exo54() {
  print(reductionPromo('BIENVENUE', 100).toStringAsFixed(2));
  print(reductionPromo('TABASKI', 304.85).toStringAsFixed(2));
  print(reductionPromo('SUNU5', 100).toStringAsFixed(2));
  print(reductionPromo('XYZ', 100).toStringAsFixed(2));
}
