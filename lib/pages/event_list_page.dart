import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/event_model.dart';
import '../utils/distance.dart';
import '../services/location_service.dart';
import 'event_detail_page.dart';

class EventListPage extends StatefulWidget {
  const EventListPage({super.key});

  @override
  State<EventListPage> createState() => _EventListPageState();
}

class _EventListPageState extends State<EventListPage> {
  Position? pos;
  List<Map<String, dynamic>> eventWithDistance = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final p = await LocationService.getCurrent();
    if (p == null) return;

    setState(() => pos = p);

    eventWithDistance = eventList.map((event) {
      final d = calculateDistance(
        p.latitude,
        p.longitude,
        event.lat,
        event.lng,
      );//hai nico disini

      return {
        "title": event.title,
        "lat": event.lat,
        "lng": event.lng,
        "distance": d,
      };
    }).toList();

    eventWithDistance.sort((a, b) => a['distance'].compareTo(b['distance']));

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Event Kampus")),
      body: pos == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: eventWithDistance.length,
              itemBuilder: (context, i) {
                final e = eventWithDistance[i];
                return ListTile(
                  leading: const Icon(Icons.event),
                  title: Text(e['title']),
                  subtitle: Text("${e['distance'].toStringAsFixed(0)} meter"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EventDetailPage(
                          name: e['title'],
                          distance: e['distance'],
                          lat: e['lat'],
                          lng: e['lng'],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
