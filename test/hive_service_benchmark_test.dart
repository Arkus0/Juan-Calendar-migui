import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'dart:io';

void main() {
  group('HiveService Benchmark', () {
    late HiveService hiveService;
    late Directory tempDir;

    setUpAll(() async {
      // Create a temporary directory for Hive
      tempDir = Directory.systemTemp.createTempSync();

      // Initialize Hive with the temp path
      Hive.init(tempDir.path);

      // Register adapters manually if needed, but HiveService.initialize handles it.
      // However, HiveService uses Hive.initFlutter which might fail in headless tests.
      // Let's rely on HiveService.initialize fallback logic.

      hiveService = HiveService();
      await hiveService.initialize();
    });

    tearDownAll(() async {
      await hiveService.close();
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('Benchmark getAllEventos with recurring events', () async {
      // 1. Seed data: 50 recurring events (daily for a year)
      // Each event generates ~365 instances. Total ~18,250 event objects.
      final now = DateTime.now();
      for (int i = 0; i < 50; i++) {
        final event = Evento(
          id: 'benchmark-event-$i',
          titulo: 'Recurring Event $i',
          tipo: 'personal',
          inicio: now,
          recurrence: RecurrenceRule(
            type: RecurrenceType.daily,
            interval: 1,
            // default count is null which defaults to 365 inside generateOccurrences
          ),
        );
        await hiveService.saveEvento(event);
      }

      // 2. Measure time for 10 calls to getAllEventos
      final stopwatch = Stopwatch()..start();

      for (int i = 0; i < 10; i++) {
        final events = hiveService.getAllEventos();
        expect(events.isNotEmpty, true);
        // Minimal sanity check
        expect(events.length, greaterThan(50));
      }

      stopwatch.stop();
      // ignore: avoid_print
      print('Time taken for 10 getAllEventos calls: ${stopwatch.elapsedMilliseconds}ms');

      // This is just a baseline. We expect this to be high (e.g., > 100ms or even > 1000ms depending on machine).
    });
  });
}
