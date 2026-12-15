import '../models/destination.dart';

class FavorisService {
  static final List<Destination> favoris = [];

  // Vérifier si une destination est dans les favoris
  static bool estFavori(Destination destination) {
    return favoris.any((element) => element.nom == destination.nom);
  }

  // Ajouter une destination
  static void ajouter(Destination destination) {
    if (!estFavori(destination)) {
      favoris.add(destination);
    }
  }

  // Supprimer une destination
  static void supprimer(Destination destination) {
    favoris.removeWhere(
      (element) => element.nom == destination.nom,
    );
  }

  // Ajouter ou retirer un favori
  static void basculerFavori(Destination destination) {
    if (estFavori(destination)) {
      supprimer(destination);
    } else {
      ajouter(destination);
    }
  }
}