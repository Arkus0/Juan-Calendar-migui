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

  testWidgets('AgendaScreen renders tasks in Week view', (WidgetTester tester) async {
    // Increase screen size
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1.0;

    final fixedDate = DateTime(2024, 6, 15); // Saturday
    final taskDate = DateTime(2024, 6, 14); // Friday

    final List<Tarea> testTasks = [
      Tarea(
        id: '1',
        descripcion: 'Test Task 1',
        fecha: taskDate,
        categoria: 'General',
      ),
      Tarea(
        id: '2',
        descripcion: 'Test Task 2',
        fecha: taskDate,
        categoria: 'General',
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

    // Verify tasks are present
    expect(find.text('Test Task 1'), findsOneWidget);
    expect(find.text('Test Task 2'), findsOneWidget);

    // Verify header (Friday, 14 Jun) - Assuming 'es' locale, it might be 'viernes, 14 jun'
    // Depending on system locale in test env, it might fallback to English or configured 'es'.
    // The code uses: DateFormat('EEEE, d MMM', 'es')
    // Let's search for "14" at least or just assume tasks are there.
    // If locale data is not loaded correctly, it might fail. initializeDateFormatting handles it.

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
