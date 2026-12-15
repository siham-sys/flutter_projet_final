import 'package:flutter/material.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TransformationController controller =
      TransformationController();

  double zoom = 1.0;

  void agrandir() {
    if (zoom < 4.0) {
      setState(() {
        zoom += 0.5;
        controller.value = Matrix4.diagonal3Values(
          zoom, zoom, 1.0,
        );
      });
    }
  }

  void reduire() {
    if (zoom > 1.0) {
      setState(() {
        zoom -= 0.5;
        controller.value = Matrix4.diagonal3Values(
          zoom, zoom, 1.0,
        );
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  onPressed: agrandir,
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
                  onPressed: reduire,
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