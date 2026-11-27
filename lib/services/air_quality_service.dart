import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/air_quality.dart';
import '../models/pollutant.dart';

class AirQualityService {
  static const String _geocodingUrl = 'geocoding-api.open-meteo.com';

  static const String _airQualityUrl = 'air-quality-api.open-meteo.com';

  Future<AirQuality> getAirQuality(String cityName) async {
    final city = cityName.trim();

    if (city.length < 2) {
      throw Exception('City name must contain at least 2 characters.');
    }

    // STEP 1: Search city coordinates
    final geocodingUri = Uri.https(_geocodingUrl, '/v1/search', {
      'name': city,
      'count': '1',
      'language': 'id',
    });

    final geocodingResponse = await http
        .get(geocodingUri)
        .timeout(const Duration(seconds: 15));

    if (geocodingResponse.statusCode != 200) {
      throw Exception('Failed to search city.');
    }

    final geocodingData =
        jsonDecode(geocodingResponse.body) as Map<String, dynamic>;

    final results = geocodingData['results'] as List?;

    if (results == null || results.isEmpty) {
      throw Exception('City "$city" was not found.');
    }

    final location = results.first as Map<String, dynamic>;

    final latitude = (location['latitude'] as num).toDouble();
    final longitude = (location['longitude'] as num).toDouble();

    final resolvedCity = location['name'] as String? ?? city;
    final country = location['country'] as String? ?? '';

    // STEP 2: Request air quality data
    final airQualityUri = Uri.https(_airQualityUrl, '/v1/air-quality', {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'current': [
        'us_aqi',
        'pm2_5',
        'pm10',
        'carbon_monoxide',
        'nitrogen_dioxide',
        'sulphur_dioxide',
        'ozone',
      ].join(','),
      'timezone': 'auto',
    });

    final airQualityResponse = await http
        .get(airQualityUri)
        .timeout(const Duration(seconds: 15));

    if (airQualityResponse.statusCode != 200) {
      throw Exception('Failed to retrieve air quality data.');
    }

    final responseData =
        jsonDecode(airQualityResponse.body) as Map<String, dynamic>;

    if (responseData['error'] == true) {
      throw Exception(responseData['reason'] ?? 'Air quality API error.');
    }

    final current = responseData['current'] as Map<String, dynamic>?;

    final units = responseData['current_units'] as Map<String, dynamic>?;

    if (current == null || units == null) {
      throw Exception('Invalid air quality response.');
    }

    final aqiValue = current['us_aqi'];

    if (aqiValue == null) {
      throw Exception('AQI data is unavailable for this location.');
    }

    // STEP 3: Convert API data into Pollutant objects
    final pollutants = [
      _createPollutant('PM2.5', 'pm2_5', current, units),
      _createPollutant('PM10', 'pm10', current, units),
      _createPollutant('CO', 'carbon_monoxide', current, units),
      _createPollutant('NO₂', 'nitrogen_dioxide', current, units),
      _createPollutant('SO₂', 'sulphur_dioxide', current, units),
      _createPollutant('O₃', 'ozone', current, units),
    ];

    // STEP 4: Return structured data
    return AirQuality(
      city: resolvedCity,
      country: country,
      aqi: (aqiValue as num).round(),
      updatedAt: DateTime.parse(current['time'] as String),
      timezone: responseData['timezone'] as String? ?? '',
      pollutants: pollutants,
    );
  }

  Pollutant _createPollutant(
    String name,
    String key,
    Map<String, dynamic> current,
    Map<String, dynamic> units,
  ) {
    final value = current[key];
    final unit = units[key] as String? ?? '';

    return Pollutant(
      name: name,
      value: value is num ? value.toStringAsFixed(1) : 'N/A',
      unit: unit,
    );
  }
}
