import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/agenda_item.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('AgendaLogic', () {
    // 2023-10-25 is a Wednesday
    final today = DateTime(2023, 10, 25);
    final tomorrow = DateTime(2023, 10, 26);
    final nextWeek = DateTime(2023, 11, 1);

    final taskToday = Tarea(
      id: '1',
      descripcion: 'Task Today',
      fecha: today,
      categoria: 'Test',
    );
    final taskTomorrow = Tarea(
      id: '2',
      descripcion: 'Task Tomorrow',
      fecha: tomorrow,
      categoria: 'Test',
    );
    final taskNextWeek = Tarea(
      id: '3',
      descripcion: 'Task Next Week',
      fecha: nextWeek,
      categoria: 'Test',
    );

    test('Day view returns task for selected date', () {
      final items = AgendaLogic.buildAgendaItems(
        tasks: [taskToday, taskTomorrow, taskNextWeek],
        selectedDate: today,
        viewMode: AgendaViewMode.day,
      );

      expect(items.length, 1);
      expect(items.first, isA<TaskItem>());
      expect((items.first as TaskItem).tarea.id, '1');
    });

    test('Day view returns EmptyItem if no tasks', () {
      final items = AgendaLogic.buildAgendaItems(
        tasks: [taskTomorrow],
        selectedDate: today,
        viewMode: AgendaViewMode.day,
      );

      expect(items.length, 1);
      expect(items.first, isA<EmptyItem>());
      expect((items.first as EmptyItem).message, contains("No hay tareas"));
    });

    test('Week view groups tasks by day', () {
      // Week of Oct 23 (Mon) - Oct 29 (Sun)
      final items = AgendaLogic.buildAgendaItems(
        tasks: [taskToday, taskTomorrow, taskNextWeek],
        selectedDate: today,
        viewMode: AgendaViewMode.week,
      );

      // Should have:
      // Header (Wed), Task (Today)
      // Header (Thu), Task (Tomorrow)
      // TaskNextWeek is outside the week

      expect(items.length, 4);
      expect(items[0], isA<HeaderItem>());
      expect(items[1], isA<TaskItem>());
      expect((items[1] as TaskItem).tarea.id, '1');
      expect(items[2], isA<HeaderItem>());
      expect(items[3], isA<TaskItem>());
      expect((items[3] as TaskItem).tarea.id, '2');
    });

    test('Month view groups tasks by week', () {
      // Month: October 2023
      final items = AgendaLogic.buildAgendaItems(
        tasks: [taskToday, taskTomorrow, taskNextWeek], // taskNextWeek is Nov 1, so not in Oct
        selectedDate: today,
        viewMode: AgendaViewMode.month,
      );

      // Should have tasks for Today and Tomorrow (same week)
      // Header (Week of Oct 23), Task (Today), Task (Tomorrow)

      expect(items.length, 3);
      expect(items[0], isA<HeaderItem>());
      expect((items[0] as HeaderItem).title, contains("Semana del"));
      expect(items[1], isA<TaskItem>());
      expect(items[2], isA<TaskItem>());
    });
  });
}
