import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/widgets/empty_state.dart';
import 'package:intl/date_symbol_data_local.dart';

// Mock PreferencesService
class MockPreferencesService implements PreferencesService {
  @override
  Future<String?> getDossierTemplate() async => null;
  @override
  Future<DateTime?> getSelectedDate() async => DateTime.now();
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
  TestTasksNotifier()
      : super(
          hiveService: HiveService(),
          notificationService: NotificationService(),
          loadOnInit: false,
        );
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    // Initialize Hive for tests
    try {
      await HiveService().initialize();
    } catch (_) {
      // Ignore if already initialized or fails in some envs
    }
  });

  testWidgets('AgendaScreen shows EmptyState when no tasks', (WidgetTester tester) async {
    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(mockPrefs);
            notifier.state = DateTime.now();
            return notifier;
          }),
          tasksProvider.overrideWith((ref) => TestTasksNotifier()),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    // Default view is Day
    expect(find.byType(EmptyState), findsOneWidget);
    expect(find.text("No hay tareas para hoy"), findsOneWidget);

    // Check FAB tooltip
    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(tester.widget<FloatingActionButton>(fab).tooltip, 'Añadir tarea');
  });
}
