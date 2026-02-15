import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/widgets/event_card.dart';
import 'package:intl/date_symbol_data_local.dart';

class FakeHiveService extends Fake implements HiveService {
  @override
  List<Tarea> getAllTareas() => [];
  @override
  List<Contacto> getAllContactos() => [];
  @override
  List<Evento> getAllEventos() => [];

  @override
  Future<void> saveTarea(Tarea t) async {}
  @override
  Future<void> saveContacto(Contacto c) async {}
  @override
  Future<void> saveEvento(Evento e) async {}

  @override
  Future<void> initialize() async {}
}

class FakeNotificationService extends Fake implements NotificationService {
   @override
   Future<void> initialize() async {}
   @override
   Future<void> scheduleTaskNotifications(Tarea t) async {}
   @override
   Future<void> scheduleEventNotifications(Evento e) async {}
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(FakeHiveService()),
          notificationServiceProvider.overrideWithValue(FakeNotificationService()),
        ],
        child: const MaterialApp(home: AgendaScreen()),
      ),
    );

    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);

    final tooltip = find.byTooltip('Añadir tarea');
    expect(tooltip, findsOneWidget);
  });

  testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(FakeHiveService()),
          notificationServiceProvider.overrideWithValue(FakeNotificationService()),
        ],
        child: const MaterialApp(home: ContactsScreen()),
      ),
    );

    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);

    final tooltip = find.byTooltip('Añadir contacto');
    expect(tooltip, findsOneWidget);
  });

  testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
    // Increase screen size to avoid overflow from TableCalendar
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(FakeHiveService()),
          notificationServiceProvider.overrideWithValue(FakeNotificationService()),
        ],
        child: const MaterialApp(home: CalendarScreen()),
      ),
    );

    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);

    final tooltip = find.byTooltip('Añadir evento');
    expect(tooltip, findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  testWidgets('EventCard icons have semantic labels', (WidgetTester tester) async {
     final evento = Evento(
        id: '1',
        titulo: 'Test Event',
        tipo: 'bolo',
        inicio: DateTime.now(),
        notas: 'Some notes', // Triggers note icon and preview
        recurrence: RecurrenceRule(type: RecurrenceType.weekly), // Triggers recurrence icon
        lugar: 'Some place', // Triggers location icon
        reminders: [10], // Triggers notification icon
     );

     await tester.pumpWidget(
       MaterialApp(
         home: Scaffold(
           body: EventCard(evento: evento),
         ),
       ),
     );

     // Check for semantic labels
     expect(
       find.byWidgetPredicate((widget) => widget is Icon && widget.semanticLabel == 'Evento recurrente'),
       findsOneWidget,
       reason: 'Evento recurrente icon not found',
     );
     expect(
       find.byWidgetPredicate((widget) => widget is Icon && widget.semanticLabel == 'Tiene notas'),
       findsOneWidget,
       reason: 'Tiene notas icon not found',
     );
     expect(
       find.byWidgetPredicate((widget) => widget is Icon && widget.semanticLabel == 'Ubicación'),
       findsOneWidget,
       reason: 'Ubicación icon not found',
     );
     expect(
       find.byWidgetPredicate((widget) => widget is Icon && widget.semanticLabel == 'Notas'),
       findsOneWidget,
       reason: 'Notas icon not found',
     );
     expect(
       find.byWidgetPredicate((widget) => widget is Icon && widget.semanticLabel == 'Recordatorios'),
       findsOneWidget,
       reason: 'Recordatorios icon not found',
     );
  });
}
