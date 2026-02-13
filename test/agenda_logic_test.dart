import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('computeAgendaItems', () {
    final now = DateTime(2023, 10, 10); // Tuesday
    final todayTask = Tarea(id: '1', descripcion: 'Today', fecha: now);
    final tomorrowTask = Tarea(id: '2', descripcion: 'Tomorrow', fecha: now.add(const Duration(days: 1)));
    final nextWeekTask = Tarea(id: '3', descripcion: 'Next Week', fecha: now.add(const Duration(days: 7)));

    test('Day view returns only tasks for selected date', () {
      final tasks = [todayTask, tomorrowTask];
      final result = computeAgendaItems(tasks, now, AgendaViewMode.day);

      expect(result.length, 1);
      expect(result.first, isA<AgendaTask>());
      expect((result.first as AgendaTask).task.id, '1');
    });

    test('Week view returns tasks for the week grouped by day', () {
      // Week of Oct 9 (Mon) to Oct 15 (Sun)
      final tasks = [todayTask, tomorrowTask, nextWeekTask];
      // nextWeekTask is Oct 17, so outside week

      final result = computeAgendaItems(tasks, now, AgendaViewMode.week);

      // Should have:
      // Header (Tuesday 10 Oct) -> for todayTask
      // Task (Today)
      // Header (Wednesday 11 Oct) -> for tomorrowTask
      // Task (Tomorrow)

      expect(result.length, 4);
      expect(result[0], isA<AgendaHeader>());
      expect((result[0] as AgendaHeader).isMonthView, false);
      expect(result[1], isA<AgendaTask>());
      expect((result[1] as AgendaTask).task.id, '1');

      expect(result[2], isA<AgendaHeader>());
      expect(result[3], isA<AgendaTask>());
      expect((result[3] as AgendaTask).task.id, '2');
    });

    test('Month view returns tasks for the month grouped by week', () {
      // Month is Oct 2023
      final endOfMonthTask = Tarea(id: '4', descripcion: 'End of Month', fecha: DateTime(2023, 10, 31));
      final nextMonthTask = Tarea(id: '5', descripcion: 'Next Month', fecha: DateTime(2023, 11, 1));

      final tasks = [todayTask, endOfMonthTask, nextMonthTask];

      final result = computeAgendaItems(tasks, now, AgendaViewMode.month);

      // Should have:
      // Header (Week of Oct 9) -> for todayTask
      // Task (Today)
      // Header (Week of Oct 30) -> for endOfMonthTask
      // Task (End of Month)

      expect(result.length, 4);
      expect(result[0], isA<AgendaHeader>());
      expect((result[0] as AgendaHeader).isMonthView, true);
      expect(result[1], isA<AgendaTask>());
      expect((result[1] as AgendaTask).task.id, '1');

      expect(result[2], isA<AgendaHeader>());
      expect(result[3], isA<AgendaTask>());
      expect((result[3] as AgendaTask).task.id, '4');
    });

    test('Empty list returns empty result', () {
      final result = computeAgendaItems([], now, AgendaViewMode.day);
      expect(result, isEmpty);
    });
  });
}
