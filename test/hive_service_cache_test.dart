import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'dart:io';

void main() {
  group('HiveService Cache Invalidation', () {
    late HiveService hiveService;
    late Directory tempDir;

    setUp(() async {
      // Create a new temp dir for each test to ensure clean state
      tempDir = Directory.systemTemp.createTempSync();
      Hive.init(tempDir.path);

      hiveService = HiveService();
      await hiveService.initialize();
      await hiveService.clearAll();
    });

    tearDown(() async {
      await hiveService.close();
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('Cache is invalidated when adding an event', () async {
      final event1 = Evento(
        id: '1',
        titulo: 'Event 1',
        tipo: 'bolo',
        inicio: DateTime.now(),
      );

      // 1. Initial save
      await hiveService.saveEvento(event1);

      // 2. First read (populates cache)
      var events = hiveService.getAllEventos();
      expect(events.length, 1);
      expect(events.first.id, '1');

      // 3. Add second event
      final event2 = Evento(
        id: '2',
        titulo: 'Event 2',
        tipo: 'bolo',
        inicio: DateTime.now(),
      );
      await hiveService.saveEvento(event2);

      // 4. Second read (should re-read from disk/box because cache was invalidated)
      events = hiveService.getAllEventos();
      expect(events.length, 2);
      expect(events.any((e) => e.id == '1'), true);
      expect(events.any((e) => e.id == '2'), true);
    });

    test('Cache is invalidated when deleting an event', () async {
      final event1 = Evento(
        id: '1',
        titulo: 'Event 1',
        tipo: 'bolo',
        inicio: DateTime.now(),
      );
      await hiveService.saveEvento(event1);

      var events = hiveService.getAllEventos();
      expect(events.length, 1);

      await hiveService.deleteEvento('1');

      events = hiveService.getAllEventos();
      expect(events.length, 0);
    });

    test('Cache is invalidated when adding a task', () async {
      final task1 = Tarea(
        id: '1',
        descripcion: 'Task 1',
        fecha: DateTime.now(),
        categoria: 'General',
      );

      await hiveService.saveTarea(task1);

      var tasks = hiveService.getAllTareas();
      expect(tasks.length, 1);

      final task2 = Tarea(
        id: '2',
        descripcion: 'Task 2',
        fecha: DateTime.now(),
        categoria: 'General',
      );
      await hiveService.saveTarea(task2);

      tasks = hiveService.getAllTareas();
      expect(tasks.length, 2);
    });

    test('Cache returns a copy of the list', () async {
       final event1 = Evento(
        id: '1',
        titulo: 'Event 1',
        tipo: 'bolo',
        inicio: DateTime.now(),
      );
      await hiveService.saveEvento(event1);

      final list1 = hiveService.getAllEventos();

      // Modify the returned list
      list1.clear();

      final list2 = hiveService.getAllEventos();
      expect(list2.length, 1, reason: 'Modifying the returned list should not affect the internal cache');
    });
  });
}
