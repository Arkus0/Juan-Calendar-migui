import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('computeAgendaItems', () {
    final date = DateTime(2023, 10, 10); // Tuesday

    // Helpers to create tasks
    Tarea createTask(String id, DateTime fecha) {
      return Tarea(id: id, descripcion: 'Task $id', fecha: fecha);
    }

    test('returns empty list when input tasks are empty', () {
      final items = computeAgendaItems(
        tasks: [],
        selectedDate: date,
        viewMode: AgendaViewMode.day,
      );
      expect(items, isEmpty);
    });

    test('Day View: filters tasks correctly', () {
      final task1 = createTask('1', date);
      final task2 = createTask('2', date.add(const Duration(days: 1)));

      final items = computeAgendaItems(
        tasks: [task1, task2],
        selectedDate: date,
        viewMode: AgendaViewMode.day,
      );

      expect(items.length, 1);
      expect(items[0], isA<AgendaTask>());
      expect((items[0] as AgendaTask).tarea.id, '1');
    });

    test('Week View: filters and groups tasks correctly', () {
      // 2023-10-10 is Tuesday. Week starts Monday 2023-10-09 to Sunday 2023-10-15.
      final monday = DateTime(2023, 10, 9);
      final sunday = DateTime(2023, 10, 15);
      final nextMonday = DateTime(2023, 10, 16);

      final taskMon = createTask('1', monday);
      final taskSun = createTask('2', sunday);
      final taskNext = createTask('3', nextMonday);

      final items = computeAgendaItems(
        tasks: [taskMon, taskSun, taskNext],
        selectedDate: date,
        viewMode: AgendaViewMode.week,
      );

      // Should contain 2 headers and 2 tasks (since they are on different days)
      // Or 1 header if same day? They are Mon and Sun.
      // Expected: Header(Mon), Task(Mon), Header(Sun), Task(Sun) -> 4 items.

      expect(items.length, 4);

      expect(items[0], isA<AgendaHeader>());
      // Monday 9 Oct
      // We need to check the title format. "lunes, 9 oct" (depending on locale)
      // Since we initialized 'es', let's check basic string contains.
      expect((items[0] as AgendaHeader).title.toLowerCase(), contains('lunes'));

      expect(items[1], isA<AgendaTask>());
      expect((items[1] as AgendaTask).tarea.id, '1');

      expect(items[2], isA<AgendaHeader>());
      expect((items[2] as AgendaHeader).title.toLowerCase(), contains('domingo'));

      expect(items[3], isA<AgendaTask>());
      expect((items[3] as AgendaTask).tarea.id, '2');
    });

    test('Month View: filters and groups tasks by week', () {
      // October 2023.
      // Task 1: Oct 2 (Mon) -> Week 1
      // Task 2: Oct 10 (Tue) -> Week 2
      // Task 3: Nov 1 -> Excluded

      final task1 = createTask('1', DateTime(2023, 10, 2));
      final task2 = createTask('2', DateTime(2023, 10, 10));
      final task3 = createTask('3', DateTime(2023, 11, 1));

      final items = computeAgendaItems(
        tasks: [task1, task2, task3],
        selectedDate: DateTime(2023, 10, 15),
        viewMode: AgendaViewMode.month,
      );

      // Grouped by week.
      // Week of Oct 2 starts Oct 2.
      // Week of Oct 10 starts Oct 9.
      // So 2 groups.
      // Header, Task1, Header, Task2. -> 4 items.

      expect(items.length, 4);

      expect(items[0], isA<AgendaHeader>());
      expect((items[0] as AgendaHeader).isMonthView, true);

      expect(items[1], isA<AgendaTask>());
      expect((items[1] as AgendaTask).tarea.id, '1');

      expect(items[2], isA<AgendaHeader>());

      expect(items[3], isA<AgendaTask>());
      expect((items[3] as AgendaTask).tarea.id, '2');
    });
  });
}
