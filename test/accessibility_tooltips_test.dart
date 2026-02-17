import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/main_screen.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// Mocks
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

class SafeMockHiveService extends Fake implements HiveService {
  @override
  List<Evento> getAllEventos() => [];
  @override
  List<Tarea> getAllTareas() => [];
  @override
  List<Contacto> getAllContactos() => [];

  // Implement save methods because notifiers might call them (e.g. loading dummy data)
  @override
  Future<void> saveEvento(Evento evento) async {}
  @override
  Future<void> saveTarea(Tarea tarea) async {}
  @override
  Future<void> saveContacto(Contacto contacto) async {}

  // Also delete methods just in case
  @override
  Future<void> deleteEvento(String id) async {}
  @override
  Future<void> deleteTarea(String id) async {}
  @override
  Future<void> deleteContacto(String id) async {}
}

class MockNotificationService extends Fake implements NotificationService {
  @override
  Future<void> scheduleEventNotifications(Evento evento) async {}
  @override
  Future<void> scheduleTaskNotifications(Tarea tarea) async {}
  // Also cancel methods
  @override
  Future<void> cancelEventNotifications(String id) async {}
  @override
  Future<void> cancelTaskNotifications(String id) async {}
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  group('Accessibility Tooltips Tests', () {
    testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
      final safeHive = SafeMockHiveService();
      final mockNotif = MockNotificationService();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
            eventsProvider.overrideWith((ref) => EventsNotifier(
              hiveService: safeHive,
              notificationService: mockNotif,
              loadOnInit: false
            )),
            selectedDateProvider.overrideWith((ref) {
               final notifier = SelectedDateNotifier(MockPreferencesService());
               notifier.state = DateTime.now();
               return notifier;
            }),
          ],
          child: const MaterialApp(home: CalendarScreen()),
        ),
      );

      final fabFinder = find.widgetWithIcon(FloatingActionButton, Icons.add);
      expect(fabFinder, findsOneWidget);
      expect(find.byTooltip('Añadir evento'), findsOneWidget);
    });

    testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
      final safeHive = SafeMockHiveService();
      final mockNotif = MockNotificationService();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
             tasksProvider.overrideWith((ref) => TasksNotifier(
               hiveService: safeHive,
               notificationService: mockNotif,
             )),
             selectedDateProvider.overrideWith((ref) {
               final notifier = SelectedDateNotifier(MockPreferencesService());
               notifier.state = DateTime.now();
               return notifier;
             }),
          ],
          child: const MaterialApp(home: AgendaScreen()),
        ),
      );

      // We might need to settle because TasksNotifier loads data async
      await tester.pumpAndSettle();

      final fabFinder = find.widgetWithIcon(FloatingActionButton, Icons.add_task);
      expect(fabFinder, findsOneWidget);
      expect(find.byTooltip('Añadir tarea'), findsOneWidget);
    });

    testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
      final safeHive = SafeMockHiveService();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
             contactsProvider.overrideWith((ref) => ContactsNotifier(
               hiveService: safeHive,
             )),
             dossierTemplateProvider.overrideWith((ref) => DossierTemplateNotifier(MockPreferencesService())),
          ],
          child: const MaterialApp(home: ContactsScreen()),
        ),
      );

      // Settle for async data load
      await tester.pumpAndSettle();

      final fabFinder = find.widgetWithIcon(FloatingActionButton, Icons.person_add);
      expect(fabFinder, findsOneWidget);
      expect(find.byTooltip('Añadir contacto'), findsOneWidget);
    });

    testWidgets('MainScreen Settings button has tooltip', (WidgetTester tester) async {
      final safeHive = SafeMockHiveService();
      final mockNotif = MockNotificationService();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
             eventsProvider.overrideWith((ref) => EventsNotifier(hiveService: safeHive, notificationService: mockNotif, loadOnInit: false)),
             tasksProvider.overrideWith((ref) => TasksNotifier(hiveService: safeHive, notificationService: mockNotif)),
             contactsProvider.overrideWith((ref) => ContactsNotifier(hiveService: safeHive)),
             preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
             selectedDateProvider.overrideWith((ref) {
               final notifier = SelectedDateNotifier(MockPreferencesService());
               notifier.state = DateTime.now();
               return notifier;
             }),
             dossierTemplateProvider.overrideWith((ref) => DossierTemplateNotifier(MockPreferencesService())),
          ],
          child: const MaterialApp(home: MainScreen()),
        ),
      );

      // MainScreen shows CalendarScreen by default, which is simple.
      // But we should pumpAndSettle to be safe.
      await tester.pumpAndSettle();

      final settingsButtonFinder = find.widgetWithIcon(IconButton, Icons.settings);
      expect(settingsButtonFinder, findsOneWidget);
      expect(find.byTooltip('Ajustes'), findsOneWidget);
    });
  });
}
