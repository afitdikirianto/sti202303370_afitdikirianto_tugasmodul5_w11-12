import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/event_model.dart';
import '../services/location_service.dart';

class GoogleMapPage extends StatefulWidget {
  const GoogleMapPage({super.key});

  @override
  State<GoogleMapPage> createState() => _GoogleMapPageState();
}

class _GoogleMapPageState extends State<GoogleMapPage> {
  GoogleMapController? controller;
  LatLng? myPos;
  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final pos = await LocationService.getCurrent();
    if (pos == null) return;

    myPos = LatLng(pos.latitude, pos.longitude);

    markers.add(
      Marker(
        markerId: const MarkerId("me"),
        position: myPos!,
        infoWindow: const InfoWindow(title: "Posisi Saya"),
      ),
    );

    for (var e in eventList) {
      markers.add(
        Marker(
          markerId: MarkerId(e.title),
          position: LatLng(e.lat, e.lng),
          infoWindow: InfoWindow(title: e.title),
        ),
      );
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final fallback = const LatLng(-7.4246, 109.2332);

    return Scaffold(
      appBar: AppBar(title: const Text("Google Maps")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: myPos ?? fallback,
          zoom: 15,
        ),
        markers: markers,
        myLocationEnabled: true,
        onMapCreated: (c) => controller = c,
      ),
    );
  }
}
