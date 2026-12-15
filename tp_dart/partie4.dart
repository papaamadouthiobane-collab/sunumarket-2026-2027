final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

const tauxFcfa = 655.957;

void main() {
  // 4.1
  print(formaterPrix(totalLigne(22.3, 3)));
  // 4.2
  print(convertirEnFcfa(109.95));
  // 4.3
  print(formaterPrix(22.3));
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0));
  // 4.4
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2));
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2));
  // 4.5
  print(messageBienvenue('Awa'));
  print(messageBienvenue('Awa', 'Thiès'));
  // 4.6
  exo46();
}

// Exercice 4.1 : total d'une ligne de panier
double totalLigne(double prix, int quantite) {
  return prix * quantite;
}

// Exercice 4.2 : fonction fléchée
int convertirEnFcfa(double prixEuro) => (prixEuro * tauxFcfa).round();

// Exercice 4.3 : paramètres nommés avec valeur par défaut
String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

// Exercice 4.4 : required
double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix - (prix * pourcentage / 100);
}

// ✍️ Exercice 4.4
// appliquerRemise() sans argument : erreur de compilation, car le
// paramètre nommé prix est marqué required (obligatoire). Le programme
// ne se lance même pas. pourcentage, lui, a une valeur par défaut (10),
// donc on peut l'oublier.

// Exercice 4.5 : paramètre positionnel optionnel
String messageBienvenue(String prenom, [String? ville]) {
  return ville == null
      ? 'Bienvenue sur SunuMarket, $prenom !'
      : 'Bienvenue sur SunuMarket, $prenom de $ville !';
}

// Exercice 4.6 : fonctions anonymes et fonctions en argument
List<Map<String, dynamic>> filtrer(
    List<Map<String, dynamic>> produits,
    bool Function(Map<String, dynamic>) critere,
    ) {
  return produits.where(critere).toList();
}

void exo46() {
  // where : produits à moins de 100 €
  final moinsDe100 = catalogue.where((p) => p['price'] < 100).toList();
  print('Moins de 100 € : ${moinsDe100.map((p) => p['title']).toList()}');

  // map : titres en majuscules
  final majuscules = catalogue.map((p) => (p['title'] as String).toUpperCase()).toList();
  print('Majuscules : $majuscules');

  // fold : total, puis moyenne
  final total = catalogue.fold<double>(0, (somme, p) => somme + (p['price'] as double));
  final moyenne = total / catalogue.length;
  print('Total : ${total.toStringAsFixed(2)} €');
  print('Moyenne : ${moyenne.toStringAsFixed(2)} €');

  // filtrer avec un critère passé en argument
  final electronics = filtrer(catalogue, (p) => p['category'] == 'electronics');
  print('Electronics : ${electronics.map((p) => p['title']).toList()}');

  final bienNotes = filtrer(catalogue, (p) => (p['rating'] as double) >= 4);
  print('Note >= 4 : ${bienNotes.map((p) => p['title']).toList()}');
}
