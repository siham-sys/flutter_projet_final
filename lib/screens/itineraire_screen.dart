import 'package:flutter/material.dart';
import '../services/itineraire_service.dart';
import 'ajouter_etape_screen.dart';
import 'modifier_etape_screen.dart';

class ItineraireScreen extends StatefulWidget {
  const ItineraireScreen({super.key});

  @override
  State<ItineraireScreen> createState() =>
      _ItineraireScreenState();
}

class _ItineraireScreenState extends State<ItineraireScreen> {
  int? indexSelectionne;

  void afficherMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> modifierEtape() async {
    if (indexSelectionne == null) {
      afficherMessage('Veuillez sélectionner une étape');
      return;
    }

    final index = indexSelectionne!;

    final resultat = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => ModifierEtapeScreen(
          index: index,
          etape: ItineraireService.etapes[index],
        ),
      ),
    );

    if (resultat == true && mounted) {
      setState(() {
        indexSelectionne = null;
      });

      afficherMessage('Étape modifiée avec succès !');
    }
  }

  // Suppression avec confirmation
  Future<void> supprimerEtape() async {
    if (indexSelectionne == null) {
      afficherMessage('Veuillez sélectionner une étape');
      return;
    }

    final index = indexSelectionne!;
    final etape = ItineraireService.etapes[index];

    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Supprimer une étape'),
        content: Text(
          'Voulez-vous vraiment supprimer l’étape de ${etape.ville} ?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text(
              'Supprimer',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmation == true && mounted) {
      setState(() {
        ItineraireService.supprimer(index);
        indexSelectionne = null;
      });

      afficherMessage('Étape supprimée avec succès !');
    }
  }

  @override
  Widget build(BuildContext context) {
    final etapes = ItineraireService.etapes;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Mon voyage',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFD4EED5),
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Text(
                    '🧳',
                    style: TextStyle(fontSize: 32),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Voyage en Algérie – 5 jours',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFF116B29),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('Mon itinéraire'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'Sélectionnez une étape pour la modifier ou la supprimer.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 15),

            if (etapes.isEmpty)
              const Padding(
                padding: EdgeInsets.all(30),
                child: Text('Aucune étape dans votre voyage'),
              ),

            ...List.generate(etapes.length, (index) {
              final etape = etapes[index];
              final selectionne = indexSelectionne == index;

              return Card(
                color: selectionne
                    ? const Color(0xFFD4EED5)
                    : Colors.white,
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    color: selectionne
                        ? Colors.green
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ListTile(
                  onTap: () {
                    setState(() {
                      indexSelectionne = index;
                    });
                  },
                  contentPadding: const EdgeInsets.all(8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      etape.image,
                      width: 110,
                      height: 85,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    'Jour ${etape.jour}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        '📍 ${etape.ville}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(etape.lieu),
                      Text(etape.description),
                    ],
                  ),
                  trailing: selectionne
                      ? const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        )
                      : null,
                ),
              );
            }),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF116B29),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  final resultat = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const AjouterEtapeScreen(),
                    ),
                  );

                  if (resultat == true && mounted) {
                    setState(() {
                      indexSelectionne = null;
                    });

                    afficherMessage('Étape ajoutée avec succès !');
                  }
                },
                child: const Text(
                  '+ Ajouter une étape',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB9E5D1),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: modifierEtape,
                  child: const Text('Modifier'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF4C1C1),
                    foregroundColor: Colors.red,
                  ),
                  onPressed: supprimerEtape,
                  child: const Text('Supprimer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}