import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// Mock PreferencesService
class MockPreferencesService implements PreferencesService {
  @override
  Future<String?> getDossierTemplate() async => null;
  @override
  Future<DateTime?> getSelectedDate() async => DateTime(2024, 6, 15);
  @override
  Future<void> saveDossierTemplate(String template) async {}
  @override
  Future<void> saveSelectedDate(DateTime date) async {}
  @override
  Future<bool> getDailyBriefingEnabled() async => false;
  @override
  Future<TimeOfDay> getDailyBriefingTime() async => const TimeOfDay(hour: 8, minute: 0);
  @override
  Future<void> saveDailyBriefingTime(TimeOfDay time) async {}
  @override
  Future<void> setDailyBriefingEnabled(bool enabled) async {}
}

// Custom TasksNotifier to load test dataset
class TestTasksNotifier extends TasksNotifier {
  final List<Tarea> _initial;
  TestTasksNotifier(this._initial)
      : super(hiveService: HiveService(), notificationService: NotificationService(), loadOnInit: false) {
    state = _initial;
  }
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    await HiveService().initialize();
  });

  testWidgets('AgendaScreen renders tasks for the selected date (Day View)', (WidgetTester tester) async {
    final fixedDate = DateTime(2024, 6, 15);
    final List<Tarea> testTasks = [
      Tarea(
        id: '1',
        descripcion: 'Task 1',
        fecha: fixedDate,
        completada: false,
      ),
      Tarea(
        id: '2',
        descripcion: 'Task 2',
        fecha: fixedDate.add(const Duration(days: 1)), // Different day
        completada: false,
      ),
    ];

    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(mockPrefs);
            notifier.state = fixedDate;
            return notifier;
          }),
          tasksProvider.overrideWith((ref) => TestTasksNotifier(testTasks)),
          agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('Task 2'), findsNothing);
  });

  testWidgets('AgendaScreen renders tasks for the week (Week View)', (WidgetTester tester) async {
    final fixedDate = DateTime(2024, 6, 15); // Saturday
    // Week starts Monday (assuming system locale is consistent or we mock it)
    // Actually, getStartOfWeek uses standard logic.
    // Let's create tasks within the same week.
    // 2024-06-15 is Saturday. Week is Mon Jun 10 to Sun Jun 16.

    final List<Tarea> testTasks = [
      Tarea(
        id: '1',
        descripcion: 'Task 1',
        fecha: fixedDate, // Saturday 15
        completada: false,
      ),
      Tarea(
        id: '2',
        descripcion: 'Task 2',
        fecha: fixedDate.subtract(const Duration(days: 2)), // Thursday 13
        completada: false,
      ),
       Tarea(
        id: '3',
        descripcion: 'Task 3',
        fecha: fixedDate.add(const Duration(days: 5)), // Next Thursday (outside week)
        completada: false,
      ),
    ];

    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(mockPrefs);
            notifier.state = fixedDate;
            return notifier;
          }),
          tasksProvider.overrideWith((ref) => TestTasksNotifier(testTasks)),
          agendaViewProvider.overrideWith((ref) => AgendaViewMode.week),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('Task 2'), findsOneWidget);
    expect(find.text('Task 3'), findsNothing);
  });
}
