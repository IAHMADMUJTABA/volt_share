import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({super.key});

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {
  List myListings = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'My Listings',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Baad mein yahan Add Charger screen open hogi
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.electricCyan,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('+ Add Charger'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: myListings.isEmpty
                  ? const Center(
                      child: Text(
                        'You have not listed any chargers yet.\nClick "+ Add Charger" to get started!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                    )
                  : ListView.builder(
                      itemCount: myListings.length,
                      itemBuilder: (context, index) {
                        var item = myListings[index];
                        Color statusColor = Colors.greenAccent;
                        if (item['status'] == 'Pending') statusColor = Colors.amber;
                        if (item['status'] == 'Rejected') statusColor = Colors.redAccent;

                        return Card(
                          color: AppTheme.cardColor,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(
                              item['name']!,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '${item['area']} • ${item['price']}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                            trailing: Text(
                              item['status']!,
                              style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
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