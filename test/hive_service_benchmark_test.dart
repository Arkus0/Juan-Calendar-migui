import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  test('Measure getAllEventos performance', () async {
    // Ensure bindings are initialized
    TestWidgetsFlutterBinding.ensureInitialized();

    final service = HiveService();
    await service.initialize();

    // Clear any previous state
    await service.clearAll();

    // Create 50 recurring events (daily for 1 year) -> 50 * 365 = 18,250 events
    final now = DateTime.now();
    for (int i = 0; i < 50; i++) {
      final event = Evento(
        id: 'event_$i',
        titulo: 'Event $i',
        tipo: 'bolo',
        inicio: now,
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          count: 365,
        ),
      );
      await service.saveEvento(event);
    }

    // Measure first call (cold cache if implemented, currently always cold)
    final stopwatch = Stopwatch()..start();
    final events1 = service.getAllEventos();
    stopwatch.stop();
    print('First getAllEventos took ${stopwatch.elapsedMilliseconds} ms for ${events1.length} events');

    // Measure second call (warm cache if implemented)
    stopwatch.reset();
    stopwatch.start();
    final events2 = service.getAllEventos();
    stopwatch.stop();
    print('Second getAllEventos took ${stopwatch.elapsedMilliseconds} ms for ${events2.length} events');

    // Measure after adding one event (partial cache invalidation if implemented)
    final newEvent = Evento(
        id: 'event_new',
        titulo: 'New Event',
        tipo: 'bolo',
        inicio: now,
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          count: 365,
        ),
      );
    await service.saveEvento(newEvent);

    stopwatch.reset();
    stopwatch.start();
    final events3 = service.getAllEventos();
    stopwatch.stop();
    print('Third getAllEventos (after add) took ${stopwatch.elapsedMilliseconds} ms for ${events3.length} events');

    await service.close();
  });
}
