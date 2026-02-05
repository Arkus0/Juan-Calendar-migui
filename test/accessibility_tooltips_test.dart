import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/main_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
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

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    await HiveService().initialize();
  });

  testWidgets('MainScreen has "Ajustes" tooltip', (WidgetTester tester) async {
    // Increase size to avoid overflow
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          // Mock data providers to prevent loading real data or dummy data that might be heavy
          eventsProvider.overrideWith((ref) => EventsNotifier(hiveService: HiveService(), notificationService: NotificationService(), loadOnInit: false)),
          tasksProvider.overrideWith((ref) => TasksNotifier(hiveService: HiveService(), notificationService: NotificationService())),
          contactsProvider.overrideWith((ref) => ContactsNotifier(hiveService: HiveService())),
        ],
        child: const MaterialApp(home: MainScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final settingsButton = find.widgetWithIcon(IconButton, Icons.settings);
    expect(settingsButton, findsOneWidget);
    expect(find.byTooltip('Ajustes'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  testWidgets('EventFormScreen has "Añadir nuevo contacto" tooltip', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          contactsProvider.overrideWith((ref) => ContactsNotifier(hiveService: HiveService())),
          eventsProvider.overrideWith((ref) => EventsNotifier(hiveService: HiveService(), notificationService: NotificationService(), loadOnInit: false)),
        ],
        child: const MaterialApp(home: EventFormScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.person_add), findsOneWidget);
    expect(find.byTooltip('Añadir nuevo contacto'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  testWidgets('CalendarScreen has "Añadir evento" tooltip', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;

     await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          eventsProvider.overrideWith((ref) => EventsNotifier(hiveService: HiveService(), notificationService: NotificationService(), loadOnInit: false)),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(MockPreferencesService());
            notifier.state = DateTime.now();
            return notifier;
          }),
        ],
        child: const MaterialApp(home: CalendarScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byTooltip('Añadir evento'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  testWidgets('AgendaScreen has "Añadir tarea" tooltip', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;

     await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          tasksProvider.overrideWith((ref) => TasksNotifier(hiveService: HiveService(), notificationService: NotificationService())),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(MockPreferencesService());
            notifier.state = DateTime.now();
            return notifier;
          }),
        ],
        child: const MaterialApp(home: AgendaScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byTooltip('Añadir tarea'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  testWidgets('ContactsScreen has "Añadir contacto" tooltip', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;

     await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          contactsProvider.overrideWith((ref) => ContactsNotifier(hiveService: HiveService())),
        ],
        child: const MaterialApp(home: ContactsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byTooltip('Añadir contacto'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
