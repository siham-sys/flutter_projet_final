import 'package:flutter/material.dart';
import '../models/etape.dart';
import '../services/destination_service.dart';
import '../services/itineraire_service.dart';

class ModifierEtapeScreen extends StatefulWidget {
  final int index;
  final Etape etape;

  const ModifierEtapeScreen({
    super.key,
    required this.index,
    required this.etape,
  });

  @override
  State<ModifierEtapeScreen> createState() =>
      _ModifierEtapeScreenState();
}

class _ModifierEtapeScreenState
    extends State<ModifierEtapeScreen> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController jourController;
  late TextEditingController lieuController;
  late TextEditingController descriptionController;

  late String villeSelectionnee;

  @override
  void initState() {
    super.initState();

    villeSelectionnee = widget.etape.ville;

    jourController = TextEditingController(
      text: widget.etape.jour.toString(),
    );

    lieuController = TextEditingController(
      text: widget.etape.lieu,
    );

    descriptionController = TextEditingController(
      text: widget.etape.description,
    );
  }

  void modifier() {
    if (formKey.currentState!.validate()) {
      final destination = DestinationService.destinations
          .firstWhere((d) => d.nom == villeSelectionnee);

      final nouvelleEtape = Etape(
        ville: villeSelectionnee,
        jour: int.parse(jourController.text.trim()),
        lieu: lieuController.text.trim(),
        description: descriptionController.text.trim(),
        image: villeSelectionnee == widget.etape.ville
            ? widget.etape.image
            : destination.image,
      );

      ItineraireService.modifier(
        widget.index,
        nouvelleEtape,
      );

      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    jourController.dispose();
    lieuController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  InputDecoration decoration(String titre, IconData icone) {
    return InputDecoration(
      labelText: titre,
      prefixIcon: Icon(icone),
      filled: true,
      fillColor: const Color(0xFFE7F4E8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Modifier une étape',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '✏️ Modifier mon voyage',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF116B29),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Modifiez les informations de votre étape.',
              ),

              const SizedBox(height: 30),

              DropdownButtonFormField<String>(
                initialValue: villeSelectionnee,
                decoration: decoration(
                  'Choisir une ville',
                  Icons.location_city,
                ),
                items: DestinationService.destinations
                    .map(
                      (destination) => DropdownMenuItem(
                        value: destination.nom,
                        child: Text(destination.nom),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      villeSelectionnee = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: jourController,
                keyboardType: TextInputType.number,
                decoration: decoration(
                  'Numéro du jour',
                  Icons.calendar_today,
                ),
                validator: (value) {
                  final jour = int.tryParse(value?.trim() ?? '');

                  if (jour == null || jour <= 0) {
                    return 'Entrez un numéro de jour valide';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: lieuController,
                decoration: decoration(
                  'Lieu à visiter',
                  Icons.location_on,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer un lieu';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: descriptionController,
                maxLines: 4,
                decoration: decoration(
                  'Description',
                  Icons.description,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer une description';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF116B29),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: modifier,
                  child: const Text(
                    'Enregistrer les modifications',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Annuler',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}