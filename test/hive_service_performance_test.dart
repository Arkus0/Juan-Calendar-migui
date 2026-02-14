import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';

void main() {
  late HiveService hiveService;
  late Directory tempDir;

  setUp(() async {
    tempDir = Directory.systemTemp.createTempSync();
    Hive.init(tempDir.path);
    hiveService = HiveService();
    await hiveService.initialize();
  });

  tearDown(() async {
    await hiveService.close();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('Benchmark getAllEventos with recurrence', () async {
    // 1. Setup: Create 100 recurring events, each repeating daily for a year
    // This generates 100 * 365 = 36,500 instances
    final now = DateTime.now();

    // Using a smaller number for the test to run quickly, but enough to show impact
    // 50 events * 100 occurrences = 5000 instances
    final recurrence = RecurrenceRule(
      type: RecurrenceType.daily,
      interval: 1,
      count: 100,
    );

    for (int i = 0; i < 50; i++) {
      final evento = Evento(
        id: 'event_$i',
        titulo: 'Event $i',
        tipo: 'bolo',
        inicio: now,
        recurrence: recurrence,
      );
      await hiveService.saveEvento(evento);
    }

    // 2. Measure First Call (Cold)
    final stopwatch = Stopwatch()..start();
    var events = hiveService.getAllEventos();
    stopwatch.stop();
    // ignore: avoid_print
    print('Cold getAllEventos took: ${stopwatch.elapsedMilliseconds}ms');
    expect(events.length, 5000);

    // 3. Measure Second Call (Warm - currently same as cold)
    stopwatch.reset();
    stopwatch.start();
    events = hiveService.getAllEventos();
    stopwatch.stop();
    // ignore: avoid_print
    print('Warm getAllEventos took: ${stopwatch.elapsedMilliseconds}ms');
    expect(events.length, 5000);
  });
}
