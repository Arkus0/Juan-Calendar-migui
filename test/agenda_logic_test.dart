import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('computeAgendaItems', () {
    final now = DateTime(2023, 10, 25); // Wednesday
    // Week: Mon 23 - Sun 29

    final taskToday = Tarea(
      id: '1',
      descripcion: 'Task Today',
      fecha: now,
    );

    final taskTomorrow = Tarea(
      id: '2',
      descripcion: 'Task Tomorrow',
      fecha: now.add(const Duration(days: 1)),
    );

    final taskNextWeek = Tarea(
      id: '3',
      descripcion: 'Task Next Week',
      fecha: now.add(const Duration(days: 7)), // Nov 1
    );

    final taskYesterday = Tarea(
      id: '4',
      descripcion: 'Task Yesterday',
      fecha: now.subtract(const Duration(days: 1)), // Oct 24
    );

    test('Day view returns only tasks for selected date', () {
      final tasks = [taskToday, taskTomorrow, taskYesterday];
      final items = computeAgendaItems(tasks, now, AgendaViewMode.day);

      expect(items.length, 1);
      expect(items.first, isA<AgendaTask>());
      expect((items.first as AgendaTask).tarea.id, '1');
    });

    test('Week view returns tasks within week range', () {
      final tasks = [taskToday, taskTomorrow, taskNextWeek, taskYesterday];
      // Week of Oct 23-29.
      // Yesterday (24) is in week.
      // Today (25) is in week.
      // Tomorrow (26) is in week.
      // Next Week (Nov 1) is NOT in week.

      final items = computeAgendaItems(tasks, now, AgendaViewMode.week);

      // Expected:
      // Header (Tue 24)
      // Task 4
      // Header (Wed 25)
      // Task 1
      // Header (Thu 26)
      // Task 2

      expect(items.length, 6); // 3 headers + 3 tasks
      expect(items.whereType<AgendaHeader>().length, 3);
      expect(items.whereType<AgendaTask>().length, 3);

      // Verify sorting
      expect((items[0] as AgendaHeader).title.contains('24'), true);
      expect((items[2] as AgendaHeader).title.contains('25'), true);
      expect((items[4] as AgendaHeader).title.contains('26'), true);
    });

    test('Month view returns tasks within month range', () {
      final tasks = [taskToday, taskNextWeek, taskYesterday];
      // Oct 25 (Wed), Nov 1 (Wed), Oct 24 (Tue)
      // Selected Month: Oct
      // Included: Oct 25, Oct 24. Excluded: Nov 1.

      final items = computeAgendaItems(tasks, now, AgendaViewMode.month);

      // Week of 23-29 contains both 24 and 25. So they share same header.
      // 1 Header + 2 Tasks = 3 items.

      expect(items.length, 3);
      expect(items.whereType<AgendaHeader>().length, 1);
      expect(items.whereType<AgendaTask>().length, 2);
    });

    test('Empty list returns empty', () {
       final items = computeAgendaItems([], now, AgendaViewMode.day);
       expect(items, isEmpty);
    });
  });
}
