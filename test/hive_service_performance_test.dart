import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  late HiveService hiveService;
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp();
    Hive.init(tempDir.path);
    hiveService = HiveService();
    await hiveService.initialize();
    await hiveService.clearAll();
  });

  tearDown(() async {
    await hiveService.close();
    await tempDir.delete(recursive: true);
  });

  test('Benchmark getAllEventos with recurring events', () async {
    // 1. Populate with heavy recurring events
    final startDate = DateTime(2023, 1, 1);

    // 50 daily recurring events (365 instances each = 18,250 instances)
    for (int i = 0; i < 50; i++) {
      final evento = Evento(
        id: 'daily-$i',
        titulo: 'Daily Event $i',
        tipo: 'personal',
        inicio: startDate,
        recurrence: RecurrenceRule(
          type: RecurrenceType.daily,
          interval: 1,
          count: 365,
        ),
      );
      await hiveService.saveEvento(evento);
    }

    // 50 weekly recurring events (52 instances each = 2,600 instances)
    for (int i = 0; i < 50; i++) {
      final evento = Evento(
        id: 'weekly-$i',
        titulo: 'Weekly Event $i',
        tipo: 'bolo',
        inicio: startDate,
        recurrence: RecurrenceRule(
          type: RecurrenceType.weekly,
          interval: 1,
          count: 52,
        ),
      );
      await hiveService.saveEvento(evento);
    }

    // 2. Measure performance
    final stopwatch = Stopwatch()..start();
    const iterations = 50;

    for (int i = 0; i < iterations; i++) {
      final instances = hiveService.getAllEventos();
      expect(instances.length, equals(50 * 365 + 50 * 52));
    }

    stopwatch.stop();
    print('getAllEventos x$iterations took ${stopwatch.elapsedMilliseconds}ms');
    print('Average per call: ${stopwatch.elapsedMilliseconds / iterations}ms');
  });
}
