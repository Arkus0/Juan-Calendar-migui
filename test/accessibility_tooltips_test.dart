import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// --- Mocks ---

class MockHiveService implements HiveService {
  @override
  List<Evento> getAllEventos() => [];
  @override
  List<Tarea> getAllTareas() => [];
  @override
  List<Contacto> getAllContactos() => [];
  @override
  Future<void> initialize() async {}

  // Implement other required methods with dummies/no-ops
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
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
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class MockPreferencesService implements PreferencesService {
  @override
  Future<DateTime?> getSelectedDate() async => DateTime.now();
  @override
  Future<String?> getDossierTemplate() async => "Hola [Nombre], soy músico.";

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// --- Test Notifiers ---

class TestTasksNotifier extends TasksNotifier {
  TestTasksNotifier() : super(hiveService: MockHiveService(), notificationService: MockNotificationService());
}

class TestEventsNotifier extends EventsNotifier {
  TestEventsNotifier() : super(hiveService: MockHiveService(), notificationService: MockNotificationService(), loadOnInit: false);
}

class TestContactsNotifier extends ContactsNotifier {
  TestContactsNotifier() : super(hiveService: MockHiveService());
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  group('Accessibility Tooltips Tests', () {
    testWidgets('CalendarScreen FAB should have tooltip "Añadir evento"', (WidgetTester tester) async {
      // Mock events provider needs to return empty list initially
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            eventsProvider.overrideWith((ref) => TestEventsNotifier()),
            selectedDateProvider.overrideWith((ref) {
              final notifier = SelectedDateNotifier(MockPreferencesService());
              return notifier;
            }),
          ],
          child: const MaterialApp(home: CalendarScreen()),
        ),
      );

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);

      final fab = tester.widget<FloatingActionButton>(fabFinder);
      expect(fab.tooltip, 'Añadir evento', reason: 'FloatingActionButton in CalendarScreen needs a tooltip');
    });
  });
}
