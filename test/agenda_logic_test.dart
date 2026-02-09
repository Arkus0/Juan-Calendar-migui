import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  group('buildAgendaItems', () {
    final now = DateTime(2023, 10, 10); // Tuesday
    final todayTask = Tarea(id: '1', descripcion: 'Today', fecha: now, completada: false);
    final tomorrowTask = Tarea(id: '2', descripcion: 'Tomorrow', fecha: now.add(const Duration(days: 1)), completada: false);
    final nextWeekTask = Tarea(id: '3', descripcion: 'Next Week', fecha: now.add(const Duration(days: 7)), completada: false);

    test('day view returns tasks for the selected date', () {
      final tasks = [todayTask, tomorrowTask];
      final items = buildAgendaItems(AgendaViewMode.day, now, tasks);

      expect(items.length, 1);
      expect(items.first, isA<AgendaTaskItem>());
      expect((items.first as AgendaTaskItem).tarea.id, '1');
    });

    test('week view groups tasks by day', () {
      final tasks = [todayTask, tomorrowTask, nextWeekTask];
      // Week starts Monday Oct 9, ends Sunday Oct 15
      // todayTask is Oct 10 (Tue)
      // tomorrowTask is Oct 11 (Wed)
      // nextWeekTask is Oct 17 (Tue) - outside current week

      final items = buildAgendaItems(AgendaViewMode.week, now, tasks);

      // items should have:
      // Header (Tue 10 Oct)
      // Task (Today)
      // Header (Wed 11 Oct)
      // Task (Tomorrow)

      expect(items.length, 4);
      expect(items[0], isA<AgendaHeader>());
      expect(items[1], isA<AgendaTaskItem>());
      expect(items[2], isA<AgendaHeader>());
      expect(items[3], isA<AgendaTaskItem>());
    });

    test('month view groups tasks by week', () {
       // Month is Oct 2023
       final tasks = [todayTask, tomorrowTask, nextWeekTask];
       final items = buildAgendaItems(AgendaViewMode.month, now, tasks);

       // All 3 tasks are in Oct 2023
       // Week 1 (Oct 9-15): Today(10), Tomorrow(11)
       // Week 2 (Oct 16-22): NextWeek(17)

       // Output:
       // Header (Semana del 9 Oct)
       // Task (Today)
       // Task (Tomorrow)
       // Header (Semana del 16 Oct)
       // Task (Next Week)

       expect(items.length, 5);
       expect(items[0], isA<AgendaHeader>());
       expect(items[1], isA<AgendaTaskItem>());
       expect(items[2], isA<AgendaTaskItem>());
       expect(items[3], isA<AgendaHeader>());
       expect(items[4], isA<AgendaTaskItem>());
    });

    test('returns empty list when no tasks match', () {
      final tasks = [nextWeekTask];
      final items = buildAgendaItems(AgendaViewMode.day, now, tasks);
      expect(items, isEmpty);
    });
  });
}
