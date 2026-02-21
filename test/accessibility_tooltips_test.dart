import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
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
import 'package:musician_organizer/widgets/event_card.dart';
import 'package:table_calendar/table_calendar.dart';

// Mocks
class MockPreferencesService implements PreferencesService {
  @override
  Future<String?> getDossierTemplate() async => "Template";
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

class MockHiveService extends Fake implements HiveService {
  @override
  List<Tarea> getAllTareas() => [Tarea(id: '1', descripcion: 'Test Task', fecha: DateTime.now())];
  @override
  List<Contacto> getAllContactos() => [Contacto(id: '1', nombre: 'Test Contact', telefono: '123456789')];
  @override
  List<Evento> getAllEventos() => [Evento(id: '1', titulo: 'Test Event', inicio: DateTime.now(), tipo: 'bolo')];
}

class MockNotificationService extends Fake implements NotificationService {
  // No methods needed if we avoid side effects in notifiers
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('Accessibility Tests', () {
    testWidgets('EventCard displays semantic labels for recurrence and notes icons', (WidgetTester tester) async {
      final evento = Evento(
        id: '1',
        titulo: 'Test Event',
        inicio: DateTime.now(),
        fin: DateTime.now().add(const Duration(hours: 1)),
        tipo: 'bolo',
        notas: 'Some notes',
        recurrence: RecurrenceRule(type: RecurrenceType.weekly, interval: 1),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EventCard(evento: evento),
          ),
        ),
      );

      // Verify semantic labels are present
      expect(
        find.byWidgetPredicate(
          (widget) => widget is Icon && widget.semanticLabel == 'Evento recurrente',
          description: 'Icon with semantic label "Evento recurrente"',
        ),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) => widget is Icon && widget.semanticLabel == 'Tiene notas',
          description: 'Icon with semantic label "Tiene notas"',
        ),
        findsOneWidget,
      );
    });

    testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tasksProvider.overrideWith((ref) => TasksNotifier(
              hiveService: MockHiveService(),
              notificationService: MockNotificationService(),
            )),
            agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),
            selectedDateProvider.overrideWith((ref) => SelectedDateNotifier(MockPreferencesService())..state = DateTime.now()),
          ],
          child: const MaterialApp(
            home: AgendaScreen(),
          ),
        ),
      );

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);
      final fab = tester.widget<FloatingActionButton>(fabFinder);
      expect(fab.tooltip, 'Añadir tarea');
    });

    testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
      // Need to fix screen size for Calendar
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            eventsProvider.overrideWith((ref) => EventsNotifier(
              hiveService: MockHiveService(),
              notificationService: MockNotificationService(),
              loadOnInit: true, // MockHiveService returns data, so this is fine
            )),
            selectedDateProvider.overrideWith((ref) => SelectedDateNotifier(MockPreferencesService())..state = DateTime.now()),
            calendarFormatProvider.overrideWith((ref) => CalendarFormat.month),
             preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          ],
          child: const MaterialApp(
            home: CalendarScreen(),
          ),
        ),
      );

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);
      final fab = tester.widget<FloatingActionButton>(fabFinder);
      expect(fab.tooltip, 'Añadir evento');

      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
    });

    testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            contactsProvider.overrideWith((ref) => ContactsNotifier(
              hiveService: MockHiveService(),
            )),
            dossierTemplateProvider.overrideWith((ref) => DossierTemplateNotifier(MockPreferencesService())),
          ],
          child: const MaterialApp(
            home: ContactsScreen(),
          ),
        ),
      );

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);
      final fab = tester.widget<FloatingActionButton>(fabFinder);
      expect(fab.tooltip, 'Añadir contacto');
    });

    testWidgets('MainScreen settings button has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
             // Calendar Screen Mocks
             eventsProvider.overrideWith((ref) => EventsNotifier(
               hiveService: MockHiveService(),
               notificationService: MockNotificationService(),
             )),
             selectedDateProvider.overrideWith((ref) => SelectedDateNotifier(MockPreferencesService())..state = DateTime.now()),
             calendarFormatProvider.overrideWith((ref) => CalendarFormat.month),
             preferencesServiceProvider.overrideWithValue(MockPreferencesService()),

             // Agenda Screen Mocks
             tasksProvider.overrideWith((ref) => TasksNotifier(
               hiveService: MockHiveService(),
               notificationService: MockNotificationService(),
             )),
             agendaViewProvider.overrideWith((ref) => AgendaViewMode.day),

             // Contacts Screen Mocks
             contactsProvider.overrideWith((ref) => ContactsNotifier(
               hiveService: MockHiveService(),
             )),
             dossierTemplateProvider.overrideWith((ref) => DossierTemplateNotifier(MockPreferencesService())),
          ],
          child: const MaterialApp(
            home: MainScreen(),
          ),
        ),
      );

      final settingsButtonFinder = find.widgetWithIcon(IconButton, Icons.settings);
      expect(settingsButtonFinder, findsOneWidget);
      final settingsButton = tester.widget<IconButton>(settingsButtonFinder);
      expect(settingsButton.tooltip, 'Ajustes');
    });
  });
}
