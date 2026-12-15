void main() {
  exo21(null);
  exo21('Sac à dos pour ordinateur 15 pouces');
  exo22(null);
  exo22(4.5);
  exo23();
}

// Exercice 2.1 : description facultative
void exo21(String? description) {
  print(description?.length);                 // null, ou la longueur
  print(description ?? 'Pas de description'); // texte par défaut si null
}

// Exercice 2.2 : note client (sans if, avec le ternaire)
void exo22(double? note) {
  print(note != null ? 'Note : $note/5' : 'Pas encore noté');
}

// Exercice 2.3 : l'opérateur !
void exo23() {
  String? description;
  try {
    print(description!.length);
  } catch (e) {
    print('Erreur : $e');
  }
}

// ✍️ Exercice 2.3
// description!.length quand description vaut null : le programme plante
// à l'exécution avec "Null check operator used on a null value".
// Le ! dit à Dart "je suis sûr que ce n'est pas null", donc Dart ne
// vérifie plus rien. On peut l'utiliser sans risque seulement quand on
// est certain que la valeur existe (par exemple juste après l'avoir
// affectée). Sinon on préfère ?. , ?? ou un if.
