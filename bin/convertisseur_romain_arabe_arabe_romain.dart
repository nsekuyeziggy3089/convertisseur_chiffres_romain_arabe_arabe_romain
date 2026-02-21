// ---------------------------------------------------------
// On importe la bibliothèque dart:io
// Elle permet d'utiliser le clavier (stdin) et l'affichage (stdout)
// ---------------------------------------------------------
import 'dart:io';

// ---------------------------------------------------------
// FONCTION PRINCIPALE
// C’est ici que le programme commence
// ---------------------------------------------------------
void main() {
  // Affichage du titre
  print("=================================");
  print("  CONVERTISSEUR ROMAIN / ARABE");
  print("  CONVERTISSEUR ARABE / ROMAIN");
  print("=================================");

  // Affichage du menu
  print("1. Romain vers Arabe");
  print("2. Arabe vers Romain");

  // Demande à l'utilisateur de choisir
  stdout.write("Choisissez une option : ");

  // Lecture de la saisie utilisateur
  String? saisie = stdin.readLineSync();

  // Vérification si l'utilisateur n’a rien saisi
  if (saisie == null) {
    print("Entrée invalide.");
    return; // On arrête le programme
  }

  // Conversion en entier (sécurisée)
  int? choix = int.tryParse(saisie);

  // ---------------------------------------------------------
  // SI L’UTILISATEUR CHOISIT 1
  // Conversion ROMAIN → ARABE
  // ---------------------------------------------------------
  if (choix == 1) {
    stdout.write("Entrez un chiffre romain : ");

    String? romain = stdin.readLineSync();

    // Vérification si vide
    if (romain == null || romain.isEmpty) {
      print("Entrée invalide.");
      return;
    }

    // On convertit en majuscule pour éviter les erreurs
    int resultat = romainVersArabe(romain.toUpperCase());

    // Si la fonction retourne -1, cela signifie qu'il y a une erreur
    if (resultat != -1) {
      print("Résultat : $resultat");
    }
  }
  // ---------------------------------------------------------
  // SI L’UTILISATEUR CHOISIT 2
  // Conversion ARABE → ROMAIN
  // ---------------------------------------------------------
  else if (choix == 2) {
    stdout.write("Entrez un chiffre arabe : ");

    String? entree = stdin.readLineSync();

    // Conversion sécurisée en entier
    int? arabe = int.tryParse(entree ?? "");

    // Vérification que le nombre est valide
    // Les chiffres romains classiques vont de 1 à 3999
    if (arabe == null || arabe <= 0 || arabe > 3999) {
      print("Veuillez entrer un nombre entre 1 et 3999.");
      return;
    }

    // Appel de la fonction de conversion
    String resultat = arabeVersRomain(arabe);

    print("Résultat : $resultat");
  }
  // ---------------------------------------------------------
  // SI L’UTILISATEUR ENTRE UNE MAUVAISE OPTION
  // ---------------------------------------------------------
  else {
    print("Option invalide. Choisissez 1 ou 2.");
  }
}

// ---------------------------------------------------------
// FONCTION ROMAIN → ARABE
// Cette fonction transforme un chiffre romain en nombre entier
// ---------------------------------------------------------
int romainVersArabe(String romain) {
  // Map = structure clé / valeur
  // Chaque lettre romaine correspond à une valeur numérique
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  // Variable pour stocker le résultat final
  int total = 0;

  // Compteur pour vérifier les répétitions (ex: IIII interdit)
  int repetition = 1;

  // On parcourt chaque caractère du mot romain
  for (int i = 0; i < romain.length; i++) {
    // Vérification si le caractère existe dans la Map
    if (!valeurs.containsKey(romain[i])) {
      print("Erreur : caractère invalide.");
      return -1;
    }

    // Valeur actuelle
    int valeurActuelle = valeurs[romain[i]]!;

    // Vérifications à partir du deuxième caractère
    if (i > 0) {
      int valeurPrecedente = valeurs[romain[i - 1]]!;

      // -------------------------------------------------
      // Vérification des répétitions
      // On ne peut pas répéter plus de 3 fois la même lettre
      // Exemple interdit : IIII
      // -------------------------------------------------
      if (valeurActuelle == valeurPrecedente) {
        repetition++;
        if (repetition > 3) {
          print("Erreur : répétition interdite.");
          return -1;
        }
      } else {
        repetition = 1;
      }

      // -------------------------------------------------
      // Vérification des soustractions autorisées
      // Seules ces combinaisons sont valides :
      // I avant V ou X
      // X avant L ou C
      // C avant D ou M
      // -------------------------------------------------
      if (valeurPrecedente < valeurActuelle) {
        bool soustractionValide =
            (valeurPrecedente == 1 &&
                (valeurActuelle == 5 || valeurActuelle == 10)) ||
            (valeurPrecedente == 10 &&
                (valeurActuelle == 50 || valeurActuelle == 100)) ||
            (valeurPrecedente == 100 &&
                (valeurActuelle == 500 || valeurActuelle == 1000));

        if (!soustractionValide) {
          print("Erreur : soustraction non autorisée.");
          return -1;
        }
      }
    }

    // -------------------------------------------------
    // Calcul du total
    // Si la valeur actuelle est plus petite que la suivante,
    // on soustrait (ex: IV)
    // Sinon on additionne
    // -------------------------------------------------
    if (i + 1 < romain.length) {
      int valeurSuivante = valeurs[romain[i + 1]]!;
      if (valeurActuelle < valeurSuivante) {
        total -= valeurActuelle;
      } else {
        total += valeurActuelle;
      }
    } else {
      total += valeurActuelle;
    }
  }

  // On retourne le résultat final
  return total;
}

// ---------------------------------------------------------
// FONCTION ARABE → ROMAIN
// Cette fonction transforme un nombre entier en chiffre romain
// ---------------------------------------------------------
String arabeVersRomain(int nombre) {
  // Liste des valeurs possibles (du plus grand au plus petit)
  List<int> valeurs = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

  // Liste des symboles correspondants
  List<String> symboles = [
    "M",
    "CM",
    "D",
    "CD",
    "C",
    "XC",
    "L",
    "XL",
    "X",
    "IX",
    "V",
    "IV",
    "I",
  ];

  // Variable qui va contenir le résultat final
  String resultat = "";

  // On parcourt toutes les valeurs
  for (int i = 0; i < valeurs.length; i++) {
    // Tant que le nombre est supérieur ou égal à la valeur
    while (nombre >= valeurs[i]) {
      // On ajoute le symbole correspondant
      resultat += symboles[i];

      // On enlève cette valeur du nombre
      nombre -= valeurs[i];
    }
  }

  // On retourne le chiffre romain obtenu
  return resultat;
}
