import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../theme/app_theme.dart';
import '../models/charger_model.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  int selectedIndex = 0;
  final MapController mapController = MapController();

  // Lahore ka default center point
  final LatLng lahoreCenter = const LatLng(31.5204, 74.3587);

  @override
  Widget build(BuildContext context) {
    List<Marker> mapMarkers = [];

    for (int i = 0; i < allChargers.length; i++) {
      ChargerStation item = allChargers[i];
      bool isSelected = (i == selectedIndex);

      mapMarkers.add(
        Marker(
          point: item.location,
          width: 45,
          height: 45,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = i;
              });
              mapController.move(item.location, 13.5);
            },
            child: CircleAvatar(
              backgroundColor: isSelected ? AppTheme.electricCyan : AppTheme.cardColor,
              child: Icon(
                Icons.ev_station,
                color: isSelected ? Colors.black : AppTheme.electricCyan,
              ),
            ),
          ),
        ),
      );
    }

    return Stack(
      children: [
        // 1. Real OpenStreetMap (Lahore)
        FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: allChargers.isNotEmpty ? allChargers[selectedIndex].location : lahoreCenter,
            initialZoom: 12.2,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.voltshare.pakistan',
            ),
            MarkerLayer(markers: mapMarkers),
          ],
        ),

        // 2. Top Search Bar
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Find a charging station...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: AppTheme.cardColor,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
              ),
            ),
          ),
        ),

        // 3. Bottom Card (Sirf tab show hoga jab koi charger add hoga)
        if (allChargers.isNotEmpty)
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: _buildStationCard(allChargers[selectedIndex]),
          ),
      ],
    );
  }

  Widget _buildStationCard(ChargerStation station) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                station.isAvailable ? 'AVAILABLE' : 'OCCUPIED',
                style: TextStyle(
                  color: station.isAvailable ? AppTheme.electricCyan : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'PKR ${station.pricePerKwh} / kWh',
                style: const TextStyle(
                  color: AppTheme.electricCyan,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            station.name,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            '${station.distance} • ${station.area}',
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.inputFill,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Connector: ${station.connector}', style: const TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.inputFill,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Power: ${station.power}', style: const TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.electricCyan,
                foregroundColor: Colors.black,
              ),
              child: const Text('Book Charger', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}