import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/screens/main_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// Mock Services
class MockHiveService extends Fake implements HiveService {
  @override
  List<Evento> getAllEventos() => [
    Evento(id: '1', titulo: 'Test Event', tipo: 'bolo', inicio: DateTime.now())
  ];
  @override
  List<Tarea> getAllTareas() => [
    Tarea(id: '1', descripcion: 'Test Task', fecha: DateTime.now())
  ];
  @override
  List<Contacto> getAllContactos() => [
    Contacto(id: '1', nombre: 'Test Contact', telefono: '123456')
  ];
}

class MockNotificationService extends Fake implements NotificationService {
  // Not used if data is present
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  // Helper to create overrides with mocked services
  List<Override> getOverrides() {
    final mockHiveService = MockHiveService();
    final mockNotificationService = MockNotificationService();

    return [
      hiveServiceProvider.overrideWithValue(mockHiveService),
      notificationServiceProvider.overrideWithValue(mockNotificationService),
    ];
  }

  testWidgets('MainScreen has settings button tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: getOverrides(),
        child: const MaterialApp(
          home: MainScreen(),
        ),
      ),
    );
    await tester.pump();

    final settingsButton = find.widgetWithIcon(IconButton, Icons.settings);
    expect(settingsButton, findsOneWidget);

    expect(find.byTooltip('Configuración'), findsOneWidget);
  });

  testWidgets('CalendarScreen has create event tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: getOverrides(),
        child: const MaterialApp(
          home: CalendarScreen(),
        ),
      ),
    );
    await tester.pump();

    final fab = find.widgetWithIcon(FloatingActionButton, Icons.add);
    expect(fab, findsOneWidget);

    expect(find.byTooltip('Crear evento'), findsOneWidget);
  });

  testWidgets('AgendaScreen has create task tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: getOverrides(),
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );
    await tester.pump();

    final fab = find.widgetWithIcon(FloatingActionButton, Icons.add_task);
    expect(fab, findsOneWidget);

    expect(find.byTooltip('Crear tarea'), findsOneWidget);
  });

  testWidgets('ContactsScreen has create contact tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: getOverrides(),
        child: const MaterialApp(
          home: ContactsScreen(),
        ),
      ),
    );
    await tester.pump();

    final fab = find.widgetWithIcon(FloatingActionButton, Icons.person_add);
    expect(fab, findsOneWidget);

    expect(find.byTooltip('Crear contacto'), findsOneWidget);
  });

  testWidgets('ContactFormScreen has save tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: getOverrides(),
        child: const MaterialApp(
          home: ContactFormScreen(),
        ),
      ),
    );
    await tester.pump();

    final checkButton = find.widgetWithIcon(IconButton, Icons.check);
    expect(checkButton, findsOneWidget);

    expect(find.byTooltip('Guardar contacto'), findsOneWidget);
  });

  testWidgets('EventFormScreen has select contact tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: getOverrides(),
        child: const MaterialApp(
          home: EventFormScreen(initialType: 'bolo'),
        ),
      ),
    );
    await tester.pump();

    final personAddButton = find.widgetWithIcon(IconButton, Icons.person_add);
    expect(personAddButton, findsOneWidget);

    expect(find.byTooltip('Crear nuevo contacto'), findsOneWidget);
  });
}
