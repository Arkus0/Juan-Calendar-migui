import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/screens/settings_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// Fakes
class FakeHiveService extends Fake implements HiveService {
  @override
  List<Evento> getAllEventos() => [];
  @override
  List<Tarea> getAllTareas() => [];
  @override
  List<Contacto> getAllContactos() => [];

  @override
  Future<void> saveEvento(Evento e) async {}
  @override
  Future<void> saveTarea(Tarea t) async {}
  @override
  Future<void> saveContacto(Contacto c) async {}

  @override
  Future<void> deleteEvento(String id) async {}
  @override
  Future<void> deleteTarea(String id) async {}
  @override
  Future<void> deleteContacto(String id) async {}

  @override
  Evento? getEvento(String id) => null;
  @override
  Tarea? getTarea(String id) => null;
  @override
  Contacto? getContacto(String id) => null;
}

class FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> scheduleEventNotifications(Evento evento) async {}
  @override
  Future<void> scheduleTaskNotifications(Tarea tarea) async {}
  @override
  Future<void> cancelEventNotifications(String id) async {}
  @override
  Future<void> cancelTaskNotifications(String id) async {}
}

class FakePreferencesService extends Fake implements PreferencesService {
  @override
  Future<DateTime?> getSelectedDate() async => DateTime.now();
  @override
  Future<String?> getDossierTemplate() async => "Hola [Nombre]";
  @override
  Future<bool> getDailyBriefingEnabled() async => false;
  @override
  Future<TimeOfDay> getDailyBriefingTime() async => const TimeOfDay(hour: 9, minute: 0);
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  Widget createWidgetUnderTest(Widget child) {
    return ProviderScope(
      overrides: [
        hiveServiceProvider.overrideWithValue(FakeHiveService()),
        notificationServiceProvider.overrideWithValue(FakeNotificationService()),
        preferencesServiceProvider.overrideWithValue(FakePreferencesService()),
        // We also need to override selectedDateProvider because it depends on PreferencesService
        selectedDateProvider.overrideWith((ref) {
           return SelectedDateNotifier(FakePreferencesService());
        }),
      ],
      child: MaterialApp(
        home: child,
        localizationsDelegates: const [
          DefaultMaterialLocalizations.delegate,
          DefaultWidgetsLocalizations.delegate,
        ],
      ),
    );
  }

  group('Accessibility Tooltips Tests', () {
    testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(const AgendaScreen()));
      await tester.pumpAndSettle();

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);

      final tooltipFinder = find.byTooltip('Añadir tarea');
      // Verify it exists (it should fail initially)
      if (tester.widgetList(tooltipFinder).isEmpty) {
         // Fail gracefully or just let expect fail
      }
      expect(tooltipFinder, findsOneWidget);
    });

    testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(const CalendarScreen()));
      await tester.pumpAndSettle();

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);

      expect(find.byTooltip('Añadir evento'), findsOneWidget);
    });

    testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(const ContactsScreen()));
      await tester.pumpAndSettle();

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);

      expect(find.byTooltip('Añadir contacto'), findsOneWidget);
    });

    testWidgets('ContactFormScreen save button has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(const ContactFormScreen()));
      await tester.pumpAndSettle();

      // The save button is an IconButton in the AppBar actions
      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(find.byTooltip('Guardar contacto'), findsOneWidget);
    });

    testWidgets('EventFormScreen add contact button has tooltip', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(createWidgetUnderTest(const EventFormScreen()));
      await tester.pumpAndSettle();

      // Basic checks
      expect(find.text('Título'), findsOneWidget);

      // Scroll to ensure the button is visible
      await tester.drag(find.byType(ListView), const Offset(0, -1000));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.person_add), findsOneWidget);
      expect(find.byTooltip('Añadir contacto'), findsOneWidget);
    });

    testWidgets('SettingsScreen save button has tooltip', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(const SettingsScreen()));
      // Pump enough times for the async init to complete and replace the CircularProgressIndicator
      await tester.pump();
      await tester.pump();
      await tester.pump();

      expect(find.byIcon(Icons.save), findsOneWidget);
      expect(find.byTooltip('Guardar ajustes'), findsOneWidget);
    });
  });
}
