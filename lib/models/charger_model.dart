import 'package:latlong2/latlong.dart';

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
}

// Khaali list (ab is mein real database se data aayega)
List<ChargerStation> allChargers = [];