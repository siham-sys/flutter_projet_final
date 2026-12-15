import 'package:flutter/material.dart';
import '../services/destination_service.dart';
import 'details_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TransformationController controller =
      TransformationController();

  double zoom = 1.0;
  String recherche = '';

  void modifierZoom(double valeur) {
    setState(() {
      zoom = (zoom + valeur).clamp(1.0, 4.0).toDouble();
      controller.value = Matrix4.diagonal3Values(
        zoom, zoom, 1.0,
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultats = DestinationService.destinations
        .where((destination) =>
            destination.nom.toLowerCase().contains(
                  recherche.toLowerCase().trim(),
                ))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Carte des destinations',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 480,
                width: double.infinity,
                child: InteractiveViewer(
                  transformationController: controller,
                  minScale: 1.0,
                  maxScale: 4.0,
                  onInteractionEnd: (details) {
                    setState(() {
                      zoom = controller.value.getMaxScaleOnAxis();
                    });
                  },
                  child: Image.asset(
                    'assets/images/carte.jpg',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Recherche un lieu...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF2F2F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            if (recherche.trim().isNotEmpty)
              Column(
                children: [
                  if (resultats.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(15),
                      child: Text('Aucune destination trouvée'),
                    ),

                  ...resultats.map(
                    (destination) => Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: const Icon(
                          Icons.location_on,
                          color: Colors.red,
                        ),
                        title: Text(destination.nom),
                        trailing: const Icon(Icons.chevron_right),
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
                      ),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF75D657),
                    foregroundColor: Colors.black,
                    minimumSize: const Size(55, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () => modifierZoom(0.5),
                  child: const Icon(Icons.add),
                ),

                const SizedBox(width: 60),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF75D657),
                    foregroundColor: Colors.black,
                    minimumSize: const Size(55, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () => modifierZoom(-0.5),
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}