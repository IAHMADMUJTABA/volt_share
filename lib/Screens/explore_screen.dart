import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/charger_model.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    List<ChargerStation> filteredChargers = [];
    for (int i = 0; i < allChargers.length; i++) {
      ChargerStation s = allChargers[i];
      if (s.name.toLowerCase().contains(searchText.toLowerCase()) ||
          s.area.toLowerCase().contains(searchText.toLowerCase())) {
        filteredChargers.add(s);
      }
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore Chargers',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              style: const TextStyle(color: Colors.white),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search area or station...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredChargers.isEmpty
                  ? const Center(
                      child: Text(
                        'No chargers found.',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredChargers.length,
                      itemBuilder: (context, index) {
                        ChargerStation station = filteredChargers[index];
                        return Card(
                          color: AppTheme.cardColor,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: const Icon(Icons.ev_station, color: AppTheme.electricCyan, size: 32),
                            title: Text(
                              station.name,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '${station.area} • ${station.connector} (${station.power})\nPKR ${station.pricePerKwh}/kWh',
                              style: const TextStyle(color: Colors.grey),
                            ),
                            trailing: Text(
                              station.isAvailable ? 'Available' : 'Busy',
                              style: TextStyle(
                                color: station.isAvailable ? Colors.greenAccent : Colors.redAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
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