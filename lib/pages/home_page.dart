import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/location_service.dart';
import 'event_list_page.dart';
import 'google_map_page.dart';
import 'osm_map_page.dart';
import 'battery_info_page.dart';
import 'package:event_kampus_locator/pages/battery_info_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Position? _pos;
  bool _tracking = false;
  StreamSubscription<Position>? sub;
  String status = 'Siap';
  bool highAcc = true;

  @override
  void dispose() {
    sub?.cancel();
    super.dispose();
  }

  Future<void> getCurrent() async {
    final p = await LocationService.getCurrent();
    if (p != null) {
      setState(() {
        _pos = p;
        status = "Lokasi berhasil diambil.";
      });
    } else {
      setState(() {
        status = "Gagal mengambil lokasi (cek izin / service).";
      });
    }
  }

  void toggleTracking() {
    if (_tracking) {
      sub?.cancel();
      setState(() {
        _tracking = false;
        status = "Tracking dihentikan.";
      });
      return;
    }

    final stream = LocationService.track(highAccuracy: highAcc);
    if (stream == null) {
      setState(() {
        status = "Tidak dapat memulai tracking (izin ditolak).";
      });
      return;
    }

    sub = stream.listen(
      (pos) {
        setState(() {
          _pos = pos;
          _tracking = true;
          status = "Tracking aktif...";
        });
      },
      onError: (e) {
        setState(() {
          status = "Error tracking: $e";
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Event Kampus Locator"), elevation: 0),
      backgroundColor: const Color(0xFFF6F8FB),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER STATUS CARD
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Status',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(status, style: const TextStyle(fontSize: 14)),
                        const SizedBox(height: 8),
                        if (_pos != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Lat: ${_pos!.latitude.toStringAsFixed(6)}'),
                              Text(
                                'Lng: ${_pos!.longitude.toStringAsFixed(6)}',
                              ),
                              Text(
                                'Akurasi: ${_pos!.accuracy.toStringAsFixed(1)} m',
                              ),
                            ],
                          )
                        else
                          const Text('Belum ada lokasi.'),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    children: [
                      Icon(
                        _pos != null ? Icons.location_on : Icons.location_off,
                        color: _pos != null ? Colors.green : Colors.grey,
                        size: 36,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // BUTTON GRID
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.05,
                children: [
                  _modernButton(
                    icon: Icons.my_location,
                    text: "Get Current",
                    onTap: getCurrent,
                  ),
                  _modernButton(
                    icon: _tracking ? Icons.stop : Icons.play_arrow,
                    text: _tracking ? "Stop Tracking" : "Start Tracking",
                    onTap: toggleTracking,
                  ),
                  _modernButton(
                    icon: Icons.speed,
                    text: highAcc ? "Accuracy: HIGH" : "Accuracy: LOW",
                    onTap: () => setState(() => highAcc = !highAcc),
                  ),
                  _modernButton(
                    icon: Icons.map,
                    text: "Google Maps",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const GoogleMapPage()),
                    ),
                  ),
                  _modernButton(
                    icon: Icons.public,
                    text: "OpenStreetMap",
                    onTap: () {
                      if (_pos == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Ambil lokasi dulu!")),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OSMMapPage(
                            lat: _pos!.latitude,
                            lng: _pos!.longitude,
                          ),
                        ),
                      );
                    },
                  ),
                  _modernButton(
                    icon: Icons.list_alt,
                    text: "Daftar Event",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const EventListPage()),
                    ),
                  ),

                  // ⭐ TOMBOL INFO BATERAI YANG BARU DITAMBAHKAN
                  _modernButton(
                    icon: Icons.battery_5_bar,
                    text: "Info Baterai",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BatteryInfoPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper button widget
  Widget _modernButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.indigo),
            const SizedBox(height: 10),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
