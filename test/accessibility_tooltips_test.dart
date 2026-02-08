import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/main_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/screens/settings_screen.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// Mock Services
class MockPreferencesService implements PreferencesService {
  @override
  Future<String?> getDossierTemplate() async => "Template";
  @override
  Future<DateTime?> getSelectedDate() async => DateTime(2024, 1, 1);
  @override
  Future<void> saveDossierTemplate(String template) async {}
  @override
  Future<void> saveSelectedDate(DateTime date) async {}
  @override
  Future<bool> getDailyBriefingEnabled() async => false;
  @override
  Future<TimeOfDay> getDailyBriefingTime() async => const TimeOfDay(hour: 9, minute: 0);
  @override
  Future<void> saveDailyBriefingTime(TimeOfDay time) async {}
  @override
  Future<void> setDailyBriefingEnabled(bool enabled) async {}
}

class MockHiveService implements HiveService {
  @override
  List<Evento> getAllEventos() => [];
  @override
  List<Tarea> getAllTareas() => [];
  @override
  List<Contacto> getAllContactos() => [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> saveEvento(Evento evento) async {}
  @override
  Future<void> saveTarea(Tarea tarea) async {}
  @override
  Future<void> saveContacto(Contacto contacto) async {}
  @override
  Future<void> deleteEvento(String id) async {}
  @override
  Future<void> deleteTarea(String id) async {}
  @override
  Future<void> deleteContacto(String id) async {}
  @override
  Tarea? getTarea(String id) => null;

  // Implement other methods as no-ops or returning null/empty
  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class MockNotificationService implements NotificationService {
  @override
  Future<void> scheduleEventNotifications(Evento evento) async {}
  @override
  Future<void> scheduleTaskNotifications(Tarea tarea) async {}
  @override
  Future<void> cancelEventNotifications(String id) async {}
  @override
  Future<void> cancelTaskNotifications(String id) async {}
  @override
  Future<void> scheduleDailyBriefing(TimeOfDay time) async {}
  @override
  Future<void> cancelDailyBriefing() async {}

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// Custom Notifiers that don't load data on init or use mocks
class TestEventsNotifier extends EventsNotifier {
  TestEventsNotifier(HiveService hive, NotificationService notif)
      : super(hiveService: hive, notificationService: notif, loadOnInit: false);
}

class TestTasksNotifier extends TasksNotifier {
  TestTasksNotifier(HiveService hive, NotificationService notif)
      : super(hiveService: hive, notificationService: notif);
}

class TestContactsNotifier extends ContactsNotifier {
  TestContactsNotifier(HiveService hive) : super(hiveService: hive);
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  Widget createWidgetUnderTest(Widget child) {
    final mockPrefs = MockPreferencesService();
    final mockHive = MockHiveService();
    final mockNotif = MockNotificationService();

    return ProviderScope(
      overrides: [
        preferencesServiceProvider.overrideWithValue(mockPrefs),
        hiveServiceProvider.overrideWithValue(mockHive),
        notificationServiceProvider.overrideWithValue(mockNotif),

        eventsProvider.overrideWith((ref) => TestEventsNotifier(mockHive, mockNotif)),
        tasksProvider.overrideWith((ref) => TestTasksNotifier(mockHive, mockNotif)),
        contactsProvider.overrideWith((ref) => TestContactsNotifier(mockHive)),
      ],
      child: MaterialApp(
        home: child,
      ),
    );
  }

  testWidgets('MainScreen Settings button has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(const MainScreen()));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Configuración'), findsOneWidget);
  });

  testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(const CalendarScreen()));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Añadir evento'), findsOneWidget);
  });

  testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(const AgendaScreen()));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Añadir tarea'), findsOneWidget);
  });

  testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(const ContactsScreen()));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Añadir contacto'), findsOneWidget);
  });

  testWidgets('EventFormScreen Person Add button has tooltip (when type is bolo)', (WidgetTester tester) async {
    // We need to provide contacts for the dropdown to work without error, or at least be empty.
    // The form defaults to 'bolo'.
    await tester.pumpWidget(createWidgetUnderTest(const EventFormScreen()));
    await tester.pumpAndSettle();

    // Verify 'bolo' is selected or default
    // The person add button is in the dossier section, visible only for 'bolo'.
    expect(find.byIcon(Icons.person_add), findsOneWidget);
    expect(find.byTooltip('Nuevo contacto'), findsOneWidget);
  });

  testWidgets('ContactFormScreen Save button has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(const ContactFormScreen()));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Guardar contacto'), findsOneWidget);
  });

  testWidgets('SettingsScreen Save button has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(const SettingsScreen()));
    // Pump once to start initState
    await tester.pump();
    // Pump again to allow Futures in initState to complete and trigger setState
    await tester.pump();
    // Pump one more time to rebuild with _isLoading = false
    await tester.pump();

    // Now verify. We avoid pumpAndSettle because if CircularProgressIndicator is still there (it shouldn't be), it would timeout.
    // If it is still there, find.byTooltip might fail if the button is not in the tree yet, which gives a better error than timeout.

    expect(find.byTooltip('Guardar plantilla'), findsOneWidget);
  });
}
