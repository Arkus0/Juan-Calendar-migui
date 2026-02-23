import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/models/agenda_item.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/logic/agenda_logic.dart';
import 'package:musician_organizer/providers/app_providers.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
    Intl.defaultLocale = 'es';
  });

  test('Day view: filters tasks for selected date', () {
    final date = DateTime(2023, 10, 10);
    final task1 =
        Tarea(id: '1', descripcion: 'Task 1', fecha: date); // Same date
    final task2 = Tarea(
        id: '2',
        descripcion: 'Task 2',
        fecha: date.add(const Duration(days: 1))); // Different date

    final items = computeAgendaItems(
      tasks: [task1, task2],
      selectedDate: date,
      viewMode: AgendaViewMode.day,
    );

    expect(items.length, 1);
    expect(items.first, isA<AgendaTaskItem>());
    expect((items.first as AgendaTaskItem).tarea.id, '1');
  });

  test('Day view: returns empty item if no tasks', () {
    final date = DateTime(2023, 10, 10);
    final items = computeAgendaItems(
      tasks: [],
      selectedDate: date,
      viewMode: AgendaViewMode.day,
    );

    expect(items.length, 1);
    expect(items.first, isA<AgendaEmptyItem>());
    expect((items.first as AgendaEmptyItem).message,
        contains('No hay tareas para hoy'));
  });

  test('Week view: groups tasks by day', () {
    // Oct 10 2023 is Tuesday.
    // Start of week (Monday) is Oct 9.
    // End of week (Sunday) is Oct 15.
    final selectedDate = DateTime(2023, 10, 10);

    final taskMon =
        Tarea(id: '1', descripcion: 'Mon Task', fecha: DateTime(2023, 10, 9));
    final taskTue =
        Tarea(id: '2', descripcion: 'Tue Task', fecha: DateTime(2023, 10, 10));
    final taskNextWeek =
        Tarea(id: '3', descripcion: 'Next Week', fecha: DateTime(2023, 10, 16));

    final items = computeAgendaItems(
      tasks: [taskMon, taskTue, taskNextWeek],
      selectedDate: selectedDate,
      viewMode: AgendaViewMode.week,
    );

    // Expect: Header(Mon), Task(Mon), Header(Tue), Task(Tue)
    // Total 4 items.
    expect(items.length, 4);

    expect(items[0], isA<AgendaHeader>());
    // lunes, 9 oct (assuming default format for 'es' EEEE, d MMM)
    // "lunes, 9 oct"
    expect((items[0] as AgendaHeader).title.toLowerCase(), contains('lunes'));

    expect(items[1], isA<AgendaTaskItem>());
    expect((items[1] as AgendaTaskItem).tarea.id, '1');

    expect(items[2], isA<AgendaHeader>());
    expect((items[2] as AgendaHeader).title.toLowerCase(), contains('martes'));

    expect(items[3], isA<AgendaTaskItem>());
    expect((items[3] as AgendaTaskItem).tarea.id, '2');
  });

  test('Month view: groups tasks by week', () {
    // Oct 2023
    final selectedDate = DateTime(2023, 10, 10);

    // Week 1: Oct 2-8
    // Oct 2 is Monday.
    final taskWeek1 =
        Tarea(id: '1', descripcion: 'Week 1', fecha: DateTime(2023, 10, 2));

    // Week 2: Oct 9-15
    // Oct 9 is Monday.
    final taskWeek2 = Tarea(
        id: '2',
        descripcion: 'Week 2',
        fecha: DateTime(2023, 10, 10)); // Tue Oct 10

    final items = computeAgendaItems(
      tasks: [taskWeek1, taskWeek2],
      selectedDate: selectedDate,
      viewMode: AgendaViewMode.month,
    );

    // Expect: Header(W1), Task(W1), Header(W2), Task(W2)
    expect(items.length, 4);

    expect(items[0], isA<AgendaHeader>());
    expect((items[0] as AgendaHeader).title, contains('Semana del'));
    // "Semana del 2 oct"
    expect((items[0] as AgendaHeader).title.toLowerCase(), contains('2 oct'));

    expect(items[2], isA<AgendaHeader>());
    expect((items[2] as AgendaHeader).title, contains('Semana del'));
    // "Semana del 9 oct"
    expect((items[2] as AgendaHeader).title.toLowerCase(), contains('9 oct'));
  });
}
