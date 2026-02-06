import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';

// Manual Mocks
class MockHiveService implements HiveService {
  final List<Tarea> tasks;

  MockHiveService(this.tasks);

  @override
  List<Tarea> getAllTareas() {
    return tasks;
  }

  @override
  Tarea? getTarea(String id) {
    try {
      return tasks.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveTarea(Tarea tarea) async {
    // No-op for read-only test
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    // Allow other calls (like getEventosBoxInstance if accessed) to just return null or do nothing
    // But realistically we only expect getAllTareas to be called by the provider's _loadData
    return null;
  }
}

class MockNotificationService implements NotificationService {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  testWidgets('AgendaScreen displays tasks in Day view', (WidgetTester tester) async {
    final now = DateTime.now();
    final todayTask = Tarea(
      id: '1',
      descripcion: 'Task Today',
      fecha: now,
      completada: false,
    );

    final mockHiveService = MockHiveService([todayTask]);
    final mockNotificationService = MockNotificationService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(mockHiveService),
          notificationServiceProvider.overrideWithValue(mockNotificationService),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    // Initial load might take a frame
    await tester.pumpAndSettle();

    expect(find.text('Task Today'), findsOneWidget);
    expect(find.text('Día'), findsOneWidget);
  });

  testWidgets('AgendaScreen displays tasks in Week view', (WidgetTester tester) async {
    final now = DateTime.now();
    // Ensure "today" renders.
    // Note: AgendaScreen Week view logic:
    // filteredTasks = tasks.where((t) => !t.fecha.isBefore(start) && !t.fecha.isAfter(end))
    // It groups by day.

    final todayTask = Tarea(
      id: '1',
      descripcion: 'Task Week View',
      fecha: now,
      completada: false,
    );

    final mockHiveService = MockHiveService([todayTask]);
    final mockNotificationService = MockNotificationService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(mockHiveService),
          notificationServiceProvider.overrideWithValue(mockNotificationService),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Switch to Week view
    await tester.tap(find.text('Semana'));
    await tester.pumpAndSettle();

    expect(find.text('Task Week View'), findsOneWidget);
  });

   testWidgets('AgendaScreen displays tasks in Month view', (WidgetTester tester) async {
    final now = DateTime.now();
    final todayTask = Tarea(
      id: '1',
      descripcion: 'Task Month View',
      fecha: now,
      completada: false,
    );

    final mockHiveService = MockHiveService([todayTask]);
    final mockNotificationService = MockNotificationService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(mockHiveService),
          notificationServiceProvider.overrideWithValue(mockNotificationService),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Switch to Month view
    await tester.tap(find.text('Mes'));
    await tester.pumpAndSettle();

    expect(find.text('Task Month View'), findsOneWidget);
  });
}
