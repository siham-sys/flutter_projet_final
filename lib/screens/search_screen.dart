import 'package:flutter/material.dart';
import '../services/destination_service.dart';
import 'details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String recherche = '';
  String categorieSelectionnee = '';

  Widget boutonCategorie(
    String categorie,
    String emoji,
    Color couleur,
  ) {
    final selectionne = categorieSelectionnee == categorie;

    return GestureDetector(
      onTap: () {
        setState(() {
          categorieSelectionnee = selectionne ? '' : categorie;
        });
      },
      child: Container(
        width: 145,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: couleur,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selectionne ? Colors.green : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            '$emoji $categorie',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  String photoDestination(String nom, String image) {
    switch (nom) {
      case 'Alger':
        return 'assets/images/alger_detail.jpg';
      case 'Béjaïa':
        return 'assets/images/bejaia_detail.jpg';
      case 'Oran':
        return 'assets/images/oran_detail.jpg';
      default:
        return image;
    }
  }

  @override
  Widget build(BuildContext context) {
    final destinations = DestinationService.destinations
        .where((destination) {
      final nomCorrespond = destination.nom
          .toLowerCase()
          .contains(recherche.toLowerCase().trim());

      final categorieCorrespond =
          categorieSelectionnee.isEmpty ||
          destination.categorie == categorieSelectionnee;

      return nomCorrespond && categorieCorrespond;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Recherche',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher une ville...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFD1F5D5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'Filtrer par catégories',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Wrap(
                spacing: 20,
                runSpacing: 15,
                children: [
                  boutonCategorie(
                    'Plage',
                    '🏖️',
                    const Color(0xFFDCEAF5),
                  ),
                  boutonCategorie(
                    'Nature',
                    '🌿',
                    const Color(0xFFD1F5D5),
                  ),
                  boutonCategorie(
                    'Culture',
                    '🏛️',
                    const Color(0xFFFFF0BA),
                  ),
                  boutonCategorie(
                    'Histoire',
                    '📜',
                    const Color(0xFFF8DFDF),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'Résultats',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: destinations.isEmpty
                  ? const Center(
                      child: Text('Aucune destination trouvée'),
                    )
                  : ListView.builder(
                      itemCount: destinations.length,
                      itemBuilder: (context, index) {
                        final destination = destinations[index];

                        return Card(
                          color: Colors.white,
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailsScreen(
                                    destination: destination,
                                  ),
                                ),
                              );
                            },
                            contentPadding: const EdgeInsets.all(10),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                photoDestination(
                                  destination.nom,
                                  destination.image,
                                ),
                                width: 100,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return Image.asset(
                                    destination.image,
                                    width: 100,
                                    fit: BoxFit.cover,
                                  );
                                },
                              ),
                            ),
                            title: Text(
                              destination.nom,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${destination.categorie}\n⭐ ${destination.note}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}