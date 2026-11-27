import 'package:flutter/material.dart';

class AqiCard extends StatelessWidget {
  final int aqi;

  const AqiCard({super.key, required this.aqi});

  Color get aqiColor {
    if (aqi <= 50) return const Color(0xFF16A36A);
    if (aqi <= 100) return const Color(0xFFFFC107);
    if (aqi <= 150) return const Color(0xFFFF9800);
    if (aqi <= 200) return const Color(0xFFE53935);
    if (aqi <= 300) return const Color(0xFF8E24AA);
    return const Color(0xFF7E0023);
  }

  String get aqiCategory {
    if (aqi <= 50) return 'Good';
    if (aqi <= 100) return 'Moderate';
    if (aqi <= 150) return 'Unhealthy for Sensitive Groups';
    if (aqi <= 200) return 'Unhealthy';
    if (aqi <= 300) return 'Very Unhealthy';
    return 'Hazardous';
  }

  String get aqiDescription {
    if (aqi <= 50) {
      return 'Air quality is satisfactory. Enjoy your outdoor activities!';
    }
    if (aqi <= 100) {
      return 'Air quality is acceptable, but sensitive individuals should take care.';
    }
    if (aqi <= 150) {
      return 'Sensitive groups may experience health effects.';
    }
    if (aqi <= 200) {
      return 'Everyone may begin to experience health effects.';
    }
    if (aqi <= 300) {
      return 'Health warnings are necessary for everyone.';
    }
    return 'Health alert: everyone may experience serious health effects.';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: aqiColor,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AIR QUALITY INDEX',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$aqi',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 12, left: 8),
                child: Text(
                  'AQI',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            aqiCategory,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            aqiDescription,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
