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

// Fakes
class FakeHiveService extends Fake implements HiveService {
  final List<Tarea> tasks;
  FakeHiveService(this.tasks);

  @override
  List<Tarea> getAllTareas() => tasks;
}

class FakeNotificationService extends Fake implements NotificationService {}

class FakePreferencesService extends Fake implements PreferencesService {
  @override
  Future<DateTime?> getSelectedDate() async => null;
}

// Mocks
class MockTasksNotifier extends TasksNotifier {
  MockTasksNotifier(List<Tarea> initialTasks)
      : super(
          hiveService: FakeHiveService(initialTasks),
          notificationService: FakeNotificationService(),
        );
}

class MockSelectedDateNotifier extends SelectedDateNotifier {
  MockSelectedDateNotifier(DateTime initialDate)
      : super(FakePreferencesService()) {
    state = initialDate;
  }
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('AgendaItemsProvider', () {
    test('Day view returns only tasks for selected date', () {
      final date = DateTime(2023, 10, 10);
      final task1 = Tarea(id: '1', descripcion: 'Task 1', fecha: date);
      final task2 = Tarea(id: '2', descripcion: 'Task 2', fecha: date.add(const Duration(days: 1)));

      final container = ProviderContainer(
        overrides: [
          tasksProvider.overrideWith((ref) => MockTasksNotifier([task1, task2])),
          selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(date)),
          agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),
        ],
      );

      final items = container.read(agendaItemsProvider);

      expect(items.length, 1);
      expect(items.first, isA<AgendaTaskItem>());
      expect((items.first as AgendaTaskItem).tarea.id, '1');
    });

    test('Day view returns EmptyItem if no tasks', () {
      final date = DateTime(2023, 10, 10);
      final task1 = Tarea(id: '1', descripcion: 'Task 1', fecha: date.add(const Duration(days: 1)));

      final container = ProviderContainer(
        overrides: [
          tasksProvider.overrideWith((ref) => MockTasksNotifier([task1])),
          selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(date)),
          agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),
        ],
      );

      final items = container.read(agendaItemsProvider);

      expect(items.length, 1);
      expect(items.first, isA<AgendaEmptyItem>());
      expect((items.first as AgendaEmptyItem).message, contains('No hay tareas'));
    });

    test('Week view groups tasks by day', () {
      // 2023-10-10 is Tuesday. Week: Mon 9 - Sun 15
      final date = DateTime(2023, 10, 10);
      final task1 = Tarea(id: '1', descripcion: 'Task 1', fecha: DateTime(2023, 10, 9)); // Mon
      final task2 = Tarea(id: '2', descripcion: 'Task 2', fecha: DateTime(2023, 10, 10)); // Tue
      final task3 = Tarea(id: '3', descripcion: 'Task 3', fecha: DateTime(2023, 10, 16)); // Next Mon (excluded)

      final container = ProviderContainer(
        overrides: [
          tasksProvider.overrideWith((ref) => MockTasksNotifier([task1, task2, task3])),
          selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(date)),
          agendaViewProvider.overrideWith((ref) => AgendaViewMode.week),
        ],
      );

      final items = container.read(agendaItemsProvider);

      // Expected: Header(Mon), Task1, Header(Tue), Task2
      expect(items.length, 4);
      expect(items[0], isA<AgendaHeaderItem>());
      expect((items[0] as AgendaHeaderItem).title, contains('lunes')); // es locale
      expect(items[1], isA<AgendaTaskItem>());
      expect((items[1] as AgendaTaskItem).tarea.id, '1');
      expect(items[2], isA<AgendaHeaderItem>());
      expect((items[2] as AgendaHeaderItem).title, contains('martes'));
      expect(items[3], isA<AgendaTaskItem>());
      expect((items[3] as AgendaTaskItem).tarea.id, '2');
    });

    test('Month view groups tasks by week', () {
      // Oct 2023
      final date = DateTime(2023, 10, 10);
      final task1 = Tarea(id: '1', descripcion: 'Task 1', fecha: DateTime(2023, 10, 2)); // Mon
      final task2 = Tarea(id: '2', descripcion: 'Task 2', fecha: DateTime(2023, 10, 9)); // Next Mon

      final container = ProviderContainer(
        overrides: [
          tasksProvider.overrideWith((ref) => MockTasksNotifier([task1, task2])),
          selectedDateProvider.overrideWith((ref) => MockSelectedDateNotifier(date)),
          agendaViewProvider.overrideWith((ref) => AgendaViewMode.month),
        ],
      );

      final items = container.read(agendaItemsProvider);

      // Expected: Header(Week 1), Task1, Header(Week 2), Task2
      expect(items.length, 4);
      expect(items[0], isA<AgendaHeaderItem>());
      expect((items[0] as AgendaHeaderItem).title, contains('Semana del 2'));
      expect(items[1], isA<AgendaTaskItem>());
      expect(items[2], isA<AgendaHeaderItem>());
      expect((items[2] as AgendaHeaderItem).title, contains('Semana del 9'));
      expect(items[3], isA<AgendaTaskItem>());
    });
  });
}
