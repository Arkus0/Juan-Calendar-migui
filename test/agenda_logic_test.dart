import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('buildAgendaItems', () {
    final now = DateTime(2023, 10, 10); // Tuesday

    test('filters tasks for day mode', () {
      final tasks = [
        Tarea(id: '1', descripcion: 'Task 1', fecha: now),
        Tarea(id: '2', descripcion: 'Task 2', fecha: now.add(const Duration(days: 1))),
      ];

      final items = buildAgendaItems(tasks, now, AgendaViewMode.day);

      expect(items.length, 1);
      expect(items.first, isA<AgendaTaskItem>());
      expect((items.first as AgendaTaskItem).tarea.id, '1');
    });

    test('returns empty list if no tasks for day', () {
       final tasks = [
         Tarea(id: '2', descripcion: 'Task 2', fecha: now.add(const Duration(days: 1))),
       ];
       final items = buildAgendaItems(tasks, now, AgendaViewMode.day);
       expect(items, isEmpty);
    });

    test('filters and groups tasks for week mode', () {
      // Week of Oct 10 starts Mon Oct 9, ends Sun Oct 15.
      final tasks = [
        Tarea(id: '1', descripcion: 'Monday Task', fecha: DateTime(2023, 10, 9)),
        Tarea(id: '2', descripcion: 'Tuesday Task', fecha: DateTime(2023, 10, 10)),
        Tarea(id: '3', descripcion: 'Next Week Task', fecha: DateTime(2023, 10, 16)),
      ];

      final items = buildAgendaItems(tasks, now, AgendaViewMode.week);

      // Should have: Header(Mon), Task(1), Header(Tue), Task(2)
      // Total 4 items.
      expect(items.length, 4);
      expect(items[0], isA<AgendaHeader>());
      expect(items[1], isA<AgendaTaskItem>());
      expect(items[2], isA<AgendaHeader>());
      expect(items[3], isA<AgendaTaskItem>());
    });

    test('filters and groups tasks for month mode', () {
      // Month is October 2023.
      final tasks = [
        Tarea(id: '1', descripcion: 'Oct 1', fecha: DateTime(2023, 10, 1)),
        Tarea(id: '2', descripcion: 'Oct 31', fecha: DateTime(2023, 10, 31)),
        Tarea(id: '3', descripcion: 'Nov 1', fecha: DateTime(2023, 11, 1)),
      ];

      final items = buildAgendaItems(tasks, now, AgendaViewMode.month);

      // Should have headers and tasks.
      // Header(Week 1), Task(1), Header(Week X), Task(2)
      // Total 4 items.
      expect(items.length, 4);
      expect(items[0], isA<AgendaHeader>());
      expect(items[1], isA<AgendaTaskItem>());
      expect(items[2], isA<AgendaHeader>());
      expect(items[3], isA<AgendaTaskItem>());
    });
  });
}
