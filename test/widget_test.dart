import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_cuaca_nadhif/main.dart';

void main() {
  testWidgets('Air Quality Dashboard displays correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AirQualityApp());

    // Memastikan komponen utama dashboard tampil.
    expect(find.text('AirQuality'), findsOneWidget);
    expect(find.text('Air Quality Monitor'), findsOneWidget);
    expect(find.text('Monitor the air quality around you.'), findsOneWidget);

    // Memastikan lokasi default ditampilkan.
    expect(find.text('Makassar'), findsOneWidget);

    // Memastikan komponen pencarian kota tersedia.
    expect(find.byType(TextField), findsOneWidget);
  });
}
