import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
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

// Mock NotificationService
class MockNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    await HiveService().initialize();
  });

  testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
          notificationServiceProvider.overrideWithValue(MockNotificationService()),
        ],
        child: const MaterialApp(
          home: CalendarScreen(),
        ),
      ),
    );

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);

    final tooltip = find.byTooltip('Añadir evento');
    expect(tooltip, findsOneWidget);
  });

  testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(MockPreferencesService()),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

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
        child: const MaterialApp(
          home: ContactsScreen(),
        ),
      ),
    );

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(find.byTooltip('Añadir contacto'), findsOneWidget);
  });

  // Note: MainScreen might be harder to test in isolation because of dependencies,
  // but let's try to see if we can render it.
  // MainScreen uses ReceiveSharingIntent and PermissionHandler which might need mocking.
  // For now I'll focus on the screens I can easily test.
}
