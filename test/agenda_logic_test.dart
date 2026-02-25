import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/models/agenda_item.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/screens/agenda_logic.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/services/preferences_service.dart';

class FakeHiveService extends Fake implements HiveService {}
class FakeNotificationService extends Fake implements NotificationService {}
class FakePreferencesService extends Fake implements PreferencesService {
  @override
  Future<DateTime?> getSelectedDate() async => null;
}

class TestTasksNotifier extends TasksNotifier {
  TestTasksNotifier(List<Tarea> initialTasks)
      : super(
          hiveService: FakeHiveService(),
          notificationService: FakeNotificationService(),
          loadOnInit: false,
        ) {
    state = initialTasks;
  }
}

class MockSelectedDateNotifier extends SelectedDateNotifier {
  MockSelectedDateNotifier(DateTime initialDate) : super(FakePreferencesService()) {
    state = initialDate;
  }
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  test('agendaItemsProvider returns filtered items for DAY view', () {
    final now = DateTime(2024, 6, 15);
    final taskToday = Tarea(id: '1', descripcion: 'Task Today', fecha: now);
    final taskTomorrow = Tarea(id: '2', descripcion: 'Task Tomorrow', fecha: now.add(const Duration(days: 1)));

    final container = ProviderContainer(
      overrides: [
        tasksProvider.overrideWith((ref) => TestTasksNotifier([taskToday, taskTomorrow])),
        selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(now)),
        agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),
      ],
    );

    final items = container.read(agendaItemsProvider);

    expect(items.length, 1);
    expect(items.first, isA<TaskItem>());
    expect((items.first as TaskItem).task.id, '1');
  });

  test('agendaItemsProvider returns empty item when no tasks for DAY view', () {
    final now = DateTime(2024, 6, 15);
    final taskTomorrow = Tarea(id: '2', descripcion: 'Task Tomorrow', fecha: now.add(const Duration(days: 1)));

    final container = ProviderContainer(
      overrides: [
        tasksProvider.overrideWith((ref) => TestTasksNotifier([taskTomorrow])),
        selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(now)),
        agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),
      ],
    );

    final items = container.read(agendaItemsProvider);

    expect(items.length, 1);
    expect(items.first, isA<EmptyItem>());
    expect((items.first as EmptyItem).message, contains('No hay tareas'));
  });

  test('agendaItemsProvider groups items for WEEK view', () {
    // 2024-06-15 is Saturday. Start of week (Monday) is 2024-06-10. End is 2024-06-16.
    final now = DateTime(2024, 6, 15);

    final taskMon = Tarea(id: '1', descripcion: 'Monday', fecha: DateTime(2024, 6, 10));
    final taskSun = Tarea(id: '2', descripcion: 'Sunday', fecha: DateTime(2024, 6, 16));
    final taskNextMon = Tarea(id: '3', descripcion: 'Next Monday', fecha: DateTime(2024, 6, 17));

    final container = ProviderContainer(
      overrides: [
        tasksProvider.overrideWith((ref) => TestTasksNotifier([taskMon, taskSun, taskNextMon])),
        selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(now)),
        agendaViewProvider.overrideWith((ref) => AgendaViewMode.week),
      ],
    );

    final items = container.read(agendaItemsProvider);

    // Expecting: Header(Mon), Task(Mon), Header(Sun), Task(Sun)
    // 4 items total.
    expect(items.length, 4);
    expect(items[0], isA<HeaderItem>());
    expect(items[1], isA<TaskItem>());
    expect(items[2], isA<HeaderItem>());
    expect(items[3], isA<TaskItem>());
  });
}
