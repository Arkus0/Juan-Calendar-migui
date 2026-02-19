import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
    await HiveService().initialize();
  });

  tearDownAll(() async {
    await HiveService().close();
  });

  test('Benchmark HiveService.getAllEventos', () async {
    final hiveService = HiveService();
    await hiveService.clearAll();

    // Setup: 10 recurring events, daily for 1 year
    final now = DateTime.now();
    for (int i = 0; i < 10; i++) {
      final event = Evento(
        id: 'event_$i',
        titulo: 'Recurring Event $i',
        tipo: 'bolo',
        inicio: now,
        fin: now.add(const Duration(hours: 2)),
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          count: 365,
        ),
      );
      await hiveService.saveEvento(event);
    }

    // Benchmark
    final stopwatch = Stopwatch()..start();
    const iterations = 10;

    for (int i = 0; i < iterations; i++) {
      final events = hiveService.getAllEventos();
      // Verify we got 3650 events (10 events * 365 instances)
      // Note: The parent event is included as the first instance if recurrence matches start date
      expect(events.length, greaterThan(3600));
    }

    stopwatch.stop();
    // ignore: avoid_print
    print('Benchmark: getAllEventos x$iterations took ${stopwatch.elapsedMilliseconds}ms');
    // ignore: avoid_print
    print('Average per call: ${stopwatch.elapsedMilliseconds / iterations}ms');
  });
}
