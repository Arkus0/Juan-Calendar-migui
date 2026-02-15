import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  late HiveService hiveService;

  setUpAll(() async {
    await initializeDateFormatting();
    hiveService = HiveService();
    await hiveService.initialize();
  });

  setUp(() async {
    await hiveService.clearAll();
  });

  test('HiveService getAll performance benchmark', () async {
    // 1. Populate with data
    final startDate = DateTime(2024, 1, 1);

    // Create 50 recurring events (daily for 1 year -> ~365 instances each -> ~18,250 total)
    for (int i = 0; i < 50; i++) {
      final event = Evento(
        id: 'event_$i',
        titulo: 'Event $i',
        tipo: 'bolo',
        inicio: startDate,
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          endDate: startDate.add(const Duration(days: 365)),
        ),
      );
      await hiveService.saveEvento(event);
    }

    // Create 50 recurring tasks (daily for 1 year -> ~365 instances each -> ~18,250 total)
    for (int i = 0; i < 50; i++) {
      final task = Tarea(
        id: 'task_$i',
        descripcion: 'Task $i',
        fecha: startDate,
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          endDate: startDate.add(const Duration(days: 365)),
        ),
      );
      await hiveService.saveTarea(task);
    }

    // 2. Measure getAll performance
    final stopwatch = Stopwatch()..start();
    const iterations = 50;

    int totalEvents = 0;
    int totalTasks = 0;

    for (int i = 0; i < iterations; i++) {
      final events = hiveService.getAllEventos();
      final tasks = hiveService.getAllTareas();

      // Basic verification on last iteration
      if (i == iterations - 1) {
        totalEvents = events.length;
        totalTasks = tasks.length;
      }
    }

    stopwatch.stop();

    print('--------------------------------------------------');
    print('BENCHMARK RESULTS:');
    print('Total time for $iterations iterations: ${stopwatch.elapsedMilliseconds} ms');
    print('Average time per iteration: ${stopwatch.elapsedMilliseconds / iterations} ms');
    print('Total events loaded: $totalEvents');
    print('Total tasks loaded: $totalTasks');
    print('--------------------------------------------------');

    // Verification (approx 50 * 365 + initial instance ~ 18300)
    // Actually RecurrenceRule implementation details might vary slightly, but should be > 18000
    expect(totalEvents, greaterThan(18000));
    expect(totalTasks, greaterThan(18000));
  });
}
