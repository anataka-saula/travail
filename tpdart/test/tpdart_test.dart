import 'package:tpdart/tpdart.dart';
import 'package:test/test.dart';

import '../bin/tpdart.dart';

void main() {
 int nombre = 1987;
 //test arabe vers romain
 String romain = arabeversromain(nombre);
 print("arabe vers romain : $nombre = $romain");

 //test romain vers arabe
 int resultat = romversarabe(romain);
 print("romain vers arabe : $romain = $nombre");
}
