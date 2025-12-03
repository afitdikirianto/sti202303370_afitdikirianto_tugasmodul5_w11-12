import 'package:flutter/material.dart';
import 'osm_map_page.dart';

class EventDetailPage extends StatelessWidget {
  final String name;
  final double distance;
  final double lat;
  final double lng;

  const EventDetailPage({
    super.key,
    required this.name,
    required this.distance,
    required this.lat,
    required this.lng,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Text(
              "Jarak dari posisi Anda:",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "${distance.toStringAsFixed(2)} meter",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            const Text(
              "Koordinat Event",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text("Lat: $lat"),
            Text("Lng: $lng"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.map),
                label: const Text("Lihat di Peta"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OSMMapPage(lat: lat, lng: lng),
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
