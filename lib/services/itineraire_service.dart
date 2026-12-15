import '../models/etape.dart';

class ItineraireService {
  static final List<Etape> etapes = [
    Etape(
      ville: 'Alger',
      jour: 1,
      lieu: 'La Casbah',
      description: 'Visite de la Casbah',
      image: 'assets/images/alger_itineraire.jpg',
    ),
    Etape(
      ville: 'Tipaza',
      jour: 2,
      lieu: 'Ruines romaines',
      description: 'Découverte des ruines romaines',
      image: 'assets/images/tipaza.jpg',
    ),
    Etape(
      ville: 'Tizi-Ouzou',
      jour: 3,
      lieu: 'Montagnes du Djurdjura',
      description: 'Découverte des montagnes de Kabylie',
      image: 'assets/images/tiziouzou_montagnes.jpg',
    ),
  ];

  // Ajouter une étape
  static void ajouter(Etape etape) {
    etapes.add(etape);
  }

  // Modifier une étape
  static void modifier(int index, Etape etape) {
    etapes[index] = etape;
  }

  // Supprimer une étape
  static void supprimer(int index) {
    etapes.removeAt(index);
  }
}