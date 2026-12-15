const nomApp = 'SunuMarket';
const tauxFcfa = 655.957;
final dateCommande = DateTime.now();

void main() {
  exo11();
  exo12();
  exo13();
  exo14();
  exo15();
}

void exo11() {
  String titre = 'Fjallraven Backpack';
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;

  print('$titre : $prix € ($stock en stock)');
}

void exo12() {
  var titre = 'Fjallraven Backpack';
  var prix = 109.95;
  var stock = 12;
  var enPromo = true;

  // ✍️ prix = 'cher';
  // Erreur de compilation : une String ne peut pas être affectée à un
  // double. Avec var, Dart devine le type à la déclaration, puis le
  // type est figé. Seul dynamic permet de changer de type.
  print('$titre $prix $stock $enPromo');
}

// ✍️ Exercice 1.3
// nomApp : const, texte connu à l'écriture du code.
// tauxFcfa : const, nombre fixe connu à l'écriture du code.
// dateCommande : final, sa valeur n'est connue qu'à l'exécution.
// const exige une valeur connue à la compilation, or DateTime.now()
// change à chaque lancement du programme.
void exo13() {
  print('$nomApp, taux $tauxFcfa, commande le $dateCommande');
}

void exo14() {
  double prix = 109.95;
  final prixFcfa = (prix * tauxFcfa).round();
  print('Prix : $prix € soit $prixFcfa FCFA');
}

void exo15() {
  String titre = 'Fjallraven Backpack';
  double prix = 109.95;
  bool enPromo = true;

  print('''
==== $nomApp ====
$titre
Prix : $prix €
En promo : $enPromo
====================''');
}
