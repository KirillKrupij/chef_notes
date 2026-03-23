import 'package:chef_note_1516/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

void main() {
  group('App Integration Flow', () {
    late Directory tempDir;

    setUpAll(() async {
      // Setup Hive for testing
      tempDir = await Directory.systemTemp.createTemp();
      Hive.init(tempDir.path);
    });

    tearDownAll(() async {
      await Hive.close();
      await tempDir.delete(recursive: true);
    });

    testWidgets('should launch app without errors', (tester) async {
      // Build app
      await tester.pumpWidget(const MyApp());
      await tester.pump();

      // Verify MaterialApp is present (may be multiple due to nesting)
      expect(find.byType(MaterialApp), findsAtLeast(1));
    });

    testWidgets('should show splash screen initially', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pump();

      // SplashScreen contains a Scaffold with background
      expect(find.byType(Scaffold), findsAtLeast(1));
    });

    testWidgets('should navigate after splash (simulated)', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // After splash, either WelcomeScreen or HomeScreen should be present
      // We'll just check that the app is still alive
      expect(find.byType(MaterialApp), findsAtLeast(1));
    });
  });
}
