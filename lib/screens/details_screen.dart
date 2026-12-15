import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../models/etape.dart';
import '../services/favoris_service.dart';
import '../services/itineraire_service.dart';
import 'map_screen.dart';

class DetailsScreen extends StatefulWidget {
  final Destination destination;

  const DetailsScreen({
    super.key,
    required this.destination,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  String obtenirPhoto() {
    switch (widget.destination.nom) {
      case 'Alger':
        return 'assets/images/alger_detail.jpg';
      case 'Béjaïa':
        return 'assets/images/bejaia_detail.jpg';
      case 'Oran':
        return 'assets/images/oran_detail.jpg';
      default:
        return widget.destination.image;
    }
  }

  void ajouterAuVoyage() {
    final destination = widget.destination;

    int prochainJour = 1;

    for (final etape in ItineraireService.etapes) {
      if (etape.jour >= prochainJour) {
        prochainJour = etape.jour + 1;
      }
    }

    final etape = Etape(
      ville: destination.nom,
      jour: prochainJour,
      lieu: destination.lieux.isNotEmpty
          ? destination.lieux.first
          : destination.nom,
      description: 'Découverte de ${destination.nom}',
      image: obtenirPhoto(),
    );

    ItineraireService.ajouter(etape);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF116B29),
        content: Text(
          '${destination.nom} ajoutée à votre voyage !',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final destination = widget.destination;
    final estFavori = FavorisService.estFavori(destination);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Détails',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    obtenirPhoto(),
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(
                        estFavori
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          FavorisService.basculerFavori(destination);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              FavorisService.estFavori(destination)
                                  ? 'Destination ajoutée aux favoris'
                                  : 'Destination retirée des favoris',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              destination.nom,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              '⭐ ${destination.note}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              destination.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFD1EED5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'À découvrir :',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  ...destination.lieux.map(
                    (lieu) => Text(
                      '• $lieu',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF116B29),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MapScreen(),
                    ),
                  );
                },
                child: const Text(
                  '📍 Voir sur la carte',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            Center(
              child: SizedBox(
                width: 250,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD5F0E2),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: ajouterAuVoyage,
                  child: const Text(
                    '+ Ajouter à mon voyage',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}