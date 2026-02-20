import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:uuid/uuid.dart';

void main() {
  late HiveService hiveService;
  const uuid = Uuid();

  setUp(() async {
    // Reset Hive for each test
    await Hive.close();
    hiveService = HiveService();
    await hiveService.initialize();
    await hiveService.clearAll();
  });

  tearDown(() async {
    await hiveService.close();
  });

  test('Benchmark getAllEventos with recurring events', () async {
    // Setup: create 50 daily recurring events for a year (approx 18,250 instances)
    final now = DateTime.now();
    for (int i = 0; i < 50; i++) {
      await hiveService.saveEvento(Evento(
        id: uuid.v4(),
        titulo: 'Recurring Event $i',
        tipo: 'bolo',
        inicio: now,
        fin: now.add(const Duration(hours: 1)),
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          count: 365,
        ),
      ));
    }

    final stopwatch = Stopwatch()..start();

    // First call (warmup / cache population if implemented)
    final result1 = hiveService.getAllEventos();
    final time1 = stopwatch.elapsedMilliseconds;
    stopwatch.reset();

    // Second call (should be cached)
    final result2 = hiveService.getAllEventos();
    final time2 = stopwatch.elapsedMilliseconds;
    stopwatch.reset();

    // Third call
    final result3 = hiveService.getAllEventos();
    final time3 = stopwatch.elapsedMilliseconds;

    print('First getAllEventos: $time1 ms (Items: ${result1.length})');
    print('Second getAllEventos: $time2 ms');
    print('Third getAllEventos: $time3 ms');

    // Currently expect all calls to be slow (~100-300ms depending on machine)
    // After optimization, time2 and time3 should be near 0ms.
  });
}
