import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class NavPage extends StatefulWidget {
  const NavPage({super.key});

  @override
  State<NavPage> createState() => _NavPageState();
}

class _NavPageState extends State<NavPage> {
  final TextEditingController _destinationController = TextEditingController();
  final MapController _mapController = MapController();

  final LatLng currentVehicleLocation = const LatLng(37.7749, -122.4194);

  @override
  void dispose() {
    _destinationController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<LatLng> routeCoordinates = [
      currentVehicleLocation,
      LatLng(
        currentVehicleLocation.latitude + 0.001,
        currentVehicleLocation.longitude + 0.001,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Map Layer (Keep it strictly independent)
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: currentVehicleLocation,
              initialZoom: 15.0,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'com.piplay.shell',
              ),

              PolylineLayer(
                polylines: [
                  Polyline(
                    points: routeCoordinates,
                    color: Colors.blueAccent,
                    strokeWidth: 5.0,
                  ),
                ],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: currentVehicleLocation,
                    width: 40,
                    height: 40,
                    child: const Icon(
                      Icons.navigation,
                      color: Colors.red,
                      size: 35,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // 2. Turn-by-Turn HUD (Top Left)
          Positioned(top: 15, left: 15, child: _buildHUD()),

          // 3. FLOATING DESTINATION INPUT (Top Center/Right)
          Positioned(top: 15, left: 290, right: 15, child: _buildSearchBox()),
        ],
      ),
    );
  }

  // Extracted to prevent the Map from rebuilding when focus changes
  Widget _buildSearchBox() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: _destinationController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: "Enter destination...",
          hintStyle: const TextStyle(color: Colors.white38),
          prefixIcon: const Icon(Icons.search, color: Colors.white70),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildHUD() {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.turn_left, color: Colors.greenAccent, size: 30),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "In 300 yards",
                      style: TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                    Text(
                      "Turn Left on Market St",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white12, height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "ETA: 12:55 PM",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Text(
                "2.1 mi left",
                style: TextStyle(color: Colors.greenAccent, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
