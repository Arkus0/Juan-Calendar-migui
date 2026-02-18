import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';

void main() {
  late HiveService hiveService;

  setUpAll(() async {
    // Ensure initialized
    hiveService = HiveService();
    await hiveService.initialize();
  });

  tearDownAll(() async {
    await hiveService.close();
  });

  test('Benchmark getAllEventos with recurring events', () async {
    // 1. Setup Data
    await hiveService.eventosBoxInstance.clear();

    // Create 50 recurring events, each recurring daily for 365 days
    final startDate = DateTime(2024, 1, 1);
    for (int i = 0; i < 50; i++) {
      final evento = Evento(
        id: 'event_$i',
        titulo: 'Recurring Event $i',
        tipo: 'bolo',
        inicio: startDate,
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          count: 365,
        ),
      );
      await hiveService.saveEvento(evento);
    }

    // Verify setup
    // 50 events * 365 instances = 18250 instances roughly
    // The first call generates them.
    final initialLoad = hiveService.getAllEventos();
    expect(initialLoad.length, 50 * 365);

    // 2. Benchmark
    final stopwatch = Stopwatch()..start();
    const iterations = 100;

    for (int i = 0; i < iterations; i++) {
      hiveService.getAllEventos();
    }

    stopwatch.stop();
    print('Benchmark Result: ${stopwatch.elapsedMilliseconds} ms for $iterations calls');
    print('Average per call: ${stopwatch.elapsedMilliseconds / iterations} ms');
  });
}
