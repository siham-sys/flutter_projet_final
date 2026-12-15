import '../models/destination.dart';

class DestinationService {
  static final List<Destination> destinations = [
    Destination(
      nom: 'Alger',
      categorie: 'Culture',
      image: 'assets/images/alger.jpg',
      description: 'Alger est la capitale de l’Algérie. Elle est connue pour sa Casbah, son histoire et ses magnifiques vues sur la mer Méditerranée.',
      note: 4.8,
      lieux: [
        'La Casbah',
        'Jardin d’Essai',
        'Monument des Martyrs',
      ],
    ),
    Destination(
      nom: 'Béjaïa',
      categorie: 'Nature',
      image: 'assets/images/bejaia.jpg',
      description: 'Béjaïa est une ville connue pour ses montagnes, ses plages et ses paysages naturels.',
      note: 4.7,
      lieux: [
        'Cap Carbon',
        'Pic des Singes',
        'Gouraya',
      ],
    ),
    Destination(
      nom: 'Oran',
      categorie: 'Plage',
      image: 'assets/images/oran.jpg',
      description: 'Oran est une magnifique ville côtière de l’Algérie.',
      note: 4.6,
      lieux: [
        'Santa Cruz',
        'Front de mer',
        'Place du 1er Novembre',
      ],
    ),
    Destination(
      nom: 'Tizi-Ouzou',
      categorie: 'Nature',
      image: 'assets/images/tiziouzou.jpg',
      description: 'Découvrez les montagnes et les villages traditionnels de Kabylie.',
      note: 4.7,
      lieux: [
        'Djurdjura',
        'Tigzirt',
        'Aït Yenni',
      ],
    ),
    Destination(
      nom: 'Tipaza',
      categorie: 'Histoire',
      image: 'assets/images/tipaza.jpg',
      description: 'Tipaza est connue pour ses ruines romaines et ses paysages méditerranéens.',
      note: 4.8,
      lieux: [
        'Ruines romaines',
        'Port de Tipaza',
        'Musée archéologique',
      ],
    ),
  ];
}