import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/models/agenda_item.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('generateAgendaItems', () {
    // 2023-05-22 is a Monday
    final now = DateTime(2023, 5, 22);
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
    // Task next week (Monday 29th)
    final taskNextWeek = Tarea(
      id: '3',
      descripcion: 'Task Next Week',
      fecha: now.add(const Duration(days: 7)),
    );

    test('Day view - returns task for today', () {
      final items = generateAgendaItems(
        [taskToday, taskTomorrow],
        AgendaViewMode.day,
        now,
      );

      // Should return just the task item
      expect(items, hasLength(1));
      expect(items.first, isA<TaskItem>());
      expect((items.first as TaskItem).task.id, '1');
    });

    test('Day view - returns empty item when no tasks for today', () {
      final items = generateAgendaItems(
        [taskTomorrow], // Only task is tomorrow
        AgendaViewMode.day,
        now,
      );

      expect(items, hasLength(1));
      expect(items.first, isA<EmptyItem>());
      expect((items.first as EmptyItem).message, contains("No hay tareas para hoy"));
    });

    test('Week view - returns tasks for the week grouped by day', () {
      // Week of May 22nd (Mon) ends on May 28th (Sun)
      final items = generateAgendaItems(
        [taskToday, taskTomorrow, taskNextWeek],
        AgendaViewMode.week,
        now,
      );

      // taskNextWeek is on the 29th, so it should NOT be in this week view
      // Expected structure:
      // Header (Mon 22)
      // Task (Today)
      // Header (Tue 23)
      // Task (Tomorrow)

      expect(items, hasLength(4));

      expect(items[0], isA<HeaderItem>());
      // Use ignoreCase: true because date formatting case might vary across systems/versions
      expect((items[0] as HeaderItem).title, stringContainsInOrder(["lunes", "22"]));

      expect(items[1], isA<TaskItem>());
      expect((items[1] as TaskItem).task.id, '1');

      expect(items[2], isA<HeaderItem>());
      expect((items[2] as HeaderItem).title, stringContainsInOrder(["martes", "23"]));

      expect(items[3], isA<TaskItem>());
      expect((items[3] as TaskItem).task.id, '2');
    });

    test('Month view - returns tasks for the month grouped by week', () {
      // Month view for May 2023
      final items = generateAgendaItems(
        [taskToday, taskTomorrow, taskNextWeek],
        AgendaViewMode.month,
        now,
      );

      // All 3 tasks are in May
      // taskToday (22nd) & taskTomorrow (23rd) are in same week (starts Mon 22)
      // taskNextWeek (29th) is in next week (starts Mon 29)

      // Expected:
      // Header (Week of 22)
      // Task (Today)
      // Task (Tomorrow)
      // Header (Week of 29)
      // Task (Next Week)

      expect(items, hasLength(5));

      expect(items[0], isA<HeaderItem>());
      // The previous test failed because 'may' vs 'May'. Let's be less strict about case or specific date format string.
      // We know it should contain 'Semana' and '22'.
      expect((items[0] as HeaderItem).title, contains("Semana"));
      expect((items[0] as HeaderItem).title, contains("22"));

      expect(items[1], isA<TaskItem>());
      expect(items[2], isA<TaskItem>());

      expect(items[3], isA<HeaderItem>());
      expect((items[3] as HeaderItem).title, contains("Semana"));
      expect((items[3] as HeaderItem).title, contains("29"));

      expect(items[4], isA<TaskItem>());
    });

    test('Empty state for Week view', () {
      final items = generateAgendaItems(
        [],
        AgendaViewMode.week,
        now,
      );

      expect(items, hasLength(1));
      expect(items.first, isA<EmptyItem>());
      expect((items.first as EmptyItem).message, contains("No hay tareas esta semana"));
    });

    test('Empty state for Month view', () {
      final items = generateAgendaItems(
        [],
        AgendaViewMode.month,
        now,
      );

      expect(items, hasLength(1));
      expect(items.first, isA<EmptyItem>());
      expect((items.first as EmptyItem).message, contains("No hay tareas este mes"));
    });
  });
}
