import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/main_screen.dart';
import 'package:musician_organizer/screens/settings_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/widgets/global_search_delegate.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Mocks
class MockPreferencesService implements PreferencesService {
  @override
  Future<DateTime?> getSelectedDate() async => DateTime(2024, 1, 1);
  @override
  Future<bool> getDailyBriefingEnabled() async => false;
  @override
  Future<TimeOfDay> getDailyBriefingTime() async => const TimeOfDay(hour: 9, minute: 0);
  @override
  Future<String?> getDossierTemplate() async => "Hola [Nombre]";

  @override
  Future<void> saveSelectedDate(DateTime date) async {}
  @override
  Future<void> setDailyBriefingEnabled(bool enabled) async {}
  @override
  Future<void> saveDailyBriefingTime(TimeOfDay time) async {}
  @override
  Future<void> saveDossierTemplate(String template) async {}
}

class MockNotificationService implements NotificationService {
  @override
  Future<void> scheduleDailyBriefing(TimeOfDay time) async {}
  @override
  Future<void> cancelDailyBriefing() async {}
  @override
  Future<void> scheduleEventNotifications(Evento event) async {}
  @override
  Future<void> cancelEventNotifications(String id) async {}
  @override
  Future<void> scheduleTaskNotifications(Tarea task) async {}
  @override
  Future<void> cancelTaskNotifications(String id) async {}
  @override
  Future<void> init() async {}

  @override
  Future<void> cancelAllNotifications() async {}
  @override
  Future<List<PendingNotificationRequest>> getPendingNotifications() async => [];
  @override
  Future<void> initialize() async {}
  @override
  Function(String?)? onNotificationTapCallback;
  @override
  Future<bool> requestPermissions() async => true;
  @override
  Future<void> showImmediateNotification({required String title, required String body, String? payload}) async {}
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    // Use in-memory or temp Hive for tests
    await HiveService().initialize();
  });

  testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
        ],
        child: const MaterialApp(home: AgendaScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(find.byTooltip('Añadir tarea'), findsOneWidget);
  });

  testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
           preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
        ],
        child: const MaterialApp(home: ContactsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(find.byTooltip('Añadir contacto'), findsOneWidget);
  });

  testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
           preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
        ],
        child: const MaterialApp(home: CalendarScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(find.byTooltip('Añadir evento'), findsOneWidget);
  });

  testWidgets('MainScreen Settings button has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
           preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
           notificationServiceProvider.overrideWithValue(MockNotificationService()),
        ],
        child: const MaterialApp(home: MainScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.settings), findsOneWidget);
    expect(find.byTooltip('Ajustes'), findsOneWidget);
  });

  testWidgets('SettingsScreen Save button has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
           preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
           notificationServiceProvider.overrideWithValue(MockNotificationService()),
        ],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    // Allow initState async method to complete and rebuild
    await tester.pump();
    await tester.pump();

    expect(find.byIcon(Icons.save), findsOneWidget);
    expect(find.byTooltip('Guardar plantilla'), findsOneWidget);
  });

  testWidgets('GlobalSearchDelegate buttons have tooltips', (WidgetTester tester) async {
     await tester.pumpWidget(
      ProviderScope(
        overrides: [
           preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  showSearch(
                    context: context,
                    delegate: GlobalSearchDelegate(),
                    query: 'test', // Pre-fill query to show Clear button
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    // Tap search button to open delegate
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    // Check Back button
    expect(find.byTooltip('Volver'), findsOneWidget);

    // Check Clear button (only visible if query is not empty)
    // We initialized with query='test' but showSearch doesn't easily accept initial query via `query` arg in older flutters?
    // Actually SearchDelegate has `query` property but `showSearch` creates it and sets query?
    // showSearch has `query` parameter.

    // In GlobalSearchDelegate buildActions:
    // if (query.isNotEmpty) IconButton(...)

    expect(find.byIcon(Icons.clear), findsOneWidget);
    expect(find.byTooltip('Borrar búsqueda'), findsOneWidget);
  });
}
