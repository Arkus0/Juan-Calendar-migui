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

// TestTasksNotifier
class TestTasksNotifier extends TasksNotifier {
  TestTasksNotifier(List<Tarea> initialTasks)
      : super(
          hiveService: HiveService(),
          notificationService: NotificationService(),
          loadOnInit: false
        ) {
    state = initialTasks;
  }
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    await HiveService().initialize();
  });

  testWidgets('AgendaScreen renders tasks correctly in day view', (WidgetTester tester) async {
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
        fecha: fixedDate,
        completada: true,
      ),
      Tarea(
        id: '3',
        descripcion: 'Task 3 (Other Day)',
        fecha: fixedDate.add(const Duration(days: 1)),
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
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('Task 2'), findsOneWidget);
    expect(find.text('Task 3 (Other Day)'), findsNothing);
  });
}
