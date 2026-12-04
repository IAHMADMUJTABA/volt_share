import 'package:latlong2/latlong.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChargerStation {
  final String id;
  final String name;
  final String area;
  final String distance;
  final String connector;
  final String power;
  final int pricePerKwh;
  final String availabilityText;
  final bool isAvailable;
  final LatLng location;

  ChargerStation({
    required this.id,
    required this.name,
    required this.area,
    required this.distance,
    required this.connector,
    required this.power,
    required this.pricePerKwh,
    required this.availabilityText,
    required this.isAvailable,
    required this.location,
  });

  factory ChargerStation.fromMap(Map<String, dynamic> map) {
    return ChargerStation(
      id: map['id'].toString(),
      name: map['name'] ?? '',
      area: map['area'] ?? '',
      distance: map['distance'] ?? '1.0 km',
      connector: map['connector'] ?? 'Type 2',
      power: map['power'] ?? '22 kW',
      pricePerKwh: (map['price_per_kwh'] as num?)?.toInt() ?? 0,
      availabilityText: map['availability_text'] ?? 'Available',
      isAvailable: map['is_available'] ?? true,
      location: LatLng(
        (map['latitude'] as num).toDouble(),
        (map['longitude'] as num).toDouble(),
      ),
    );
  }
}

List<ChargerStation> allChargers = [];

Future<void> fetchChargersFromSupabase() async {
  final response = await Supabase.instance.client
      .from('chargers')
      .select()
      .order('created_at', ascending: false);

  allChargers = (response as List)
      .map((row) => ChargerStation.fromMap(row as Map<String, dynamic>))
      .toList();
}