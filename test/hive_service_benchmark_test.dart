import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  late HiveService hiveService;

  setUpAll(() async {
    // Initialize HiveService (uses temp dir fallback)
    hiveService = HiveService();
    await hiveService.initialize();
  });

  tearDownAll(() async {
    await hiveService.close();
  });

  setUp(() async {
    await hiveService.clearAll();
  });

  test('Benchmark: getAllEventos with recurring events', () async {
    // 1. Create a heavy recurring event (daily for 1 year)
    final heavyEvent = Evento(
      id: 'heavy_event',
      titulo: 'Daily Practice',
      tipo: 'personal',
      inicio: DateTime(2024, 1, 1),
      fin: DateTime(2024, 1, 1, 1),
      recurrence: RecurrenceRule(
        type: RecurrenceType.daily,
        interval: 1,
        count: 365, // 365 occurrences
      ),
    );

    await hiveService.saveEvento(heavyEvent);

    // Add another one to make it heavier (730 total items)
    final heavyEvent2 = heavyEvent.copyWith(id: 'heavy_event_2', titulo: 'Daily Exercise');
    await hiveService.saveEvento(heavyEvent2);

    // 2. Measure first call
    final stopwatch = Stopwatch()..start();
    final result1 = hiveService.getAllEventos();
    stopwatch.stop();
    final firstCallTime = stopwatch.elapsedMicroseconds;

    // 3. Measure second call
    stopwatch.reset();
    stopwatch.start();
    final result2 = hiveService.getAllEventos();
    stopwatch.stop();
    final secondCallTime = stopwatch.elapsedMicroseconds;

    expect(result1.length, result2.length);
    expect(result1.length, greaterThan(700));

    // Verify significant performance improvement (cache hit vs cache miss)
    // We expect the second call to be drastically faster (e.g. > 100x faster)
    // Using a conservative 10x factor to avoid flakiness in CI environments
    if (firstCallTime > 1000) { // Only check if first call was measurable (> 1ms)
      expect(secondCallTime, lessThan(firstCallTime / 10));
    }
  });
}
