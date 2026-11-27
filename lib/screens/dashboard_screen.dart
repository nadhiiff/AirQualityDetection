import 'package:flutter/material.dart';

import '../models/air_quality.dart';
import '../services/air_quality_service.dart';
import '../widgets/aqi_card.dart';
import '../widgets/city_search.dart';
import '../widgets/pollutant_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final AirQualityService _service = AirQualityService();
  final TextEditingController _cityController = TextEditingController();

  AirQuality? _airQuality;

  String _selectedCity = 'Makassar';
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchAirQuality('Makassar');
  }

  Future<void> _fetchAirQuality(String city) async {
    final trimmedCity = city.trim();

    if (trimmedCity.isEmpty || _isLoading) return;

    setState(() {
      _selectedCity = trimmedCity;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _service.getAirQuality(trimmedCity);

      if (!mounted) return;

      setState(() {
        _airQuality = result;
        _selectedCity = result.city;
        _cityController.clear();
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _searchCity() {
    _fetchAirQuality(_cityController.text);
  }

  void _refreshData() {
    _fetchAirQuality(_airQuality?.city ?? _selectedCity);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedCity = _airQuality?.city ?? _selectedCity;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.air, color: Color(0xFF16A36A), size: 28),
            SizedBox(width: 8),
            Text('AirQuality', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _isLoading ? null : _refreshData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh air quality',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Air Quality Monitor',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Monitor the air quality around you.',
              style: TextStyle(color: Colors.grey.shade600),
            ),

            const SizedBox(height: 24),

            CitySearch(controller: _cityController, onSearch: _searchCity),

            const SizedBox(height: 24),

            if (_isLoading)
              const LinearProgressIndicator(color: Color(0xFF16A36A)),

            // Lokasi tetap ditampilkan meskipun API belum selesai.
            Row(
              children: [
                const Icon(Icons.location_on, color: Color(0xFF16A36A)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _airQuality != null
                        ? '${_airQuality!.city}, ${_airQuality!.country}'
                        : displayedCity,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Data kualitas udara hanya ditampilkan jika API berhasil.
            if (_airQuality != null) ...[
              AqiCard(aqi: _airQuality!.aqi),

              const SizedBox(height: 28),

              const Text(
                'Pollutant Details',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              Text(
                'Concentration of major air pollutants',
                style: TextStyle(color: Colors.grey.shade600),
              ),

              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _airQuality!.pollutants.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.5,
                ),
                itemBuilder: (context, index) {
                  final pollutant = _airQuality!.pollutants[index];

                  return PollutantCard(pollutant: pollutant);
                },
              ),

              const SizedBox(height: 20),

              Text(
                'Last updated: ${_airQuality!.updatedAt}',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
              ),

              const SizedBox(height: 8),

              const Text(
                'Source: Open-Meteo / CAMS',
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],

            // Loading ketika belum ada data.
            if (_airQuality == null && _isLoading)
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFF16A36A)),
                ),
              ),

            // Pesan error jika API gagal.
            if (_errorMessage != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red),
                    const SizedBox(height: 8),
                    const Text(
                      'Unable to retrieve air quality data',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(_errorMessage!),
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: _isLoading ? null : _refreshData,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try Again'),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
