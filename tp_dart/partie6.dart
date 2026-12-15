final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

const tauxFcfa = 655.957;

// ---- Fonctions réutilisées des parties 4 et 5 ----

double totalLigne(double prix, int quantite) => prix * quantite;

int convertirEnFcfa(double prixEuro) => (prixEuro * tauxFcfa).round();

String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;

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

// ---- Partie 6 : le panier ----

// Retourne le produit, ou null s'il n'existe pas
Map<String, dynamic>? trouverProduit(int id) {
  for (final p in catalogue) {
    if (p['id'] == id) return p;
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print('Produit introuvable');
    return;
  }
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}

void retirerDuPanier(Map<int, int> panier, int idProduit) {
  final quantite = panier[idProduit];
  if (quantite == null) return; // pas dans le panier : rien à faire
  if (quantite <= 1) {
    panier.remove(idProduit);
  } else {
    panier[idProduit] = quantite - 1;
  }
}

double sousTotal(Map<int, int> panier) {
  double total = 0;
  for (final ligne in panier.entries) {
    final produit = trouverProduit(ligne.key);
    if (produit != null) {
      total += totalLigne(produit['price'], ligne.value);
    }
  }
  return total;
}

void afficherRecu(Map<int, int> panier, {String? codePromo}) {
  print('==== Reçu SunuMarket ====');

  for (final ligne in panier.entries) {
    final produit = trouverProduit(ligne.key);
    if (produit == null) continue;
    final montant = totalLigne(produit['price'], ligne.value);
    print('${produit['title']} x${ligne.value} : ${formaterPrix(montant)}');
  }

  final st = sousTotal(panier);
  final reduction = codePromo == null ? 0.0 : reductionPromo(codePromo, st);
  final apresReduction = st - reduction;
  // La livraison se calcule sur le montant après réduction
  final livraison = fraisLivraison(apresReduction);
  final total = apresReduction + livraison;

  print('Sous-total : ${formaterPrix(st)}');
  if (codePromo != null) {
    print('Réduction ($codePromo) : -${formaterPrix(reduction)}');
  }
  print('Livraison : ${livraison == 0 ? 'offerte' : formaterPrix(livraison)}');
  print('Total : ${formaterPrix(total)} soit ${convertirEnFcfa(total)} FCFA');
  print('=========================');
}

void main() {
  final Map<int, int> panier = {};

  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2, quantite: 3);
  ajouterAuPanier(panier, 5, quantite: 2);
  ajouterAuPanier(panier, 5); // 3e disque dur
  retirerDuPanier(panier, 5); // on en retire un : il en reste 2
  ajouterAuPanier(panier, 42); // n'existe pas : pas de plantage

  afficherRecu(panier, codePromo: 'TABASKI');

  // Bonus : les 3 produits les moins chers
  final copie = List<Map<String, dynamic>>.from(catalogue);
  copie.sort((a, b) => (a['price'] as double).compareTo(b['price'] as double));
  print('Les 3 moins chers :');
  for (final p in copie.take(3)) {
    print('- ${p['title']} : ${formaterPrix(p['price'])}');
  }
}
