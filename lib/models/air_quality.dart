import 'pollutant.dart';

class AirQuality {
  final String city;
  final String country;
  final int aqi;
  final DateTime updatedAt;
  final String timezone;
  final List<Pollutant> pollutants;

  const AirQuality({
    required this.city,
    required this.country,
    required this.aqi,
    required this.updatedAt,
    required this.timezone,
    required this.pollutants,
  });
}
