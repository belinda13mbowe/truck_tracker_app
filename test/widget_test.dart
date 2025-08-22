// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:truck_tracker_app/main.dart';
import 'package:truck_tracker_app/providers/truck_provider.dart';

void main() {
  testWidgets('Truck Tracker App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is displayed
    expect(find.text('Truck Tracker'), findsOneWidget);
    
    // Verify that the dashboard screen loads
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('TruckProvider initialization test', (WidgetTester tester) async {
    // Create a TruckProvider
    final truckProvider = TruckProvider();
    
    // Test initial state
    expect(truckProvider.trucks, isEmpty);
    expect(truckProvider.selectedTruck, isNull);
    expect(truckProvider.isLoading, isFalse);
    expect(truckProvider.error, isNull);
    
    // Test initialization
    await truckProvider.initialize();
    
    // Verify that trucks are loaded
    expect(truckProvider.trucks, isNotEmpty);
    expect(truckProvider.isLoading, isFalse);
    expect(truckProvider.error, isNull);
  });
}
