void main() {
  int nombre = 8;
  //test arabe vers romain
  String romain = arabeversromain(nombre);
  print("arabe -> romain : $nombre = $romain");

  //test romain vers arabe
  int resultat = romversarabe(romain);
  print("romain -> arabe : $romain = $resultat");
}

//conversion romain vers arabe
int romversarabe(String rom) {
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };
  int total = 0;
  for (int i = 0; i < rom.length; i++) {
    int val1 = valeurs[rom[i]] ?? 0;
    int val2 = 0;

    if (i + 1 < rom.length) {
      val2 = valeurs[rom[i + 1]] ?? 0;
    }
    if (val1 < val2) {
      total = val1;
    } else {
      total += val1;
    }
  }
  return total;
}

//conversion arabe vers romain
String arabeversromain(int nombre) {
  List<Map<String, dynamic>> table = [
    {'valeur': 1000, 'romain': 'M'},
    {'valeur': 900, 'romain': 'CM'},
    {'valeur': 500, 'romain': 'D'},
    {'valeur': 400, 'romain': 'CD'},
    {'valeur': 100, 'romain': 'C'},
    {'valeur': 90, 'romain': 'XC'},
    {'valeur': 50, 'romain': 'L'},
    {'valeur': 40, 'romain': 'XL'},
    {'valeur': 10, 'romain': 'X'},
    {'valeur': 9, 'romain': 'IX'},
    {'valeur': 5, 'romain': 'V'},
    {'valeur': 4, 'romain': 'IV'},
    {'valeur': 1, 'romain': 'I'},
  ];
  String res = "";
  for (var element in table) {
    while (nombre >= element['valeur']) {
      res += element['romain'];
      nombre -= element['valeur'] as int;
    }
  }
  return res;
}
