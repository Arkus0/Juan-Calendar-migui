import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/app_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/main_screen.dart';
import 'package:musician_organizer/services/preferences_service.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:intl/date_symbol_data_local.dart';

// Mock PreferencesService
class MockPreferencesService implements PreferencesService {
  @override
  Future<String?> getDossierTemplate() async => null;
  @override
  Future<DateTime?> getSelectedDate() async => DateTime(2024, 6, 15);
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

  testWidgets('MainScreen has tooltips on AppBar actions', (WidgetTester tester) async {
    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(mockPrefs);
            notifier.state = DateTime(2024, 6, 15);
            return notifier;
          }),
        ],
        child: const MaterialApp(
          home: MainScreen(),
        ),
      ),
    );

    // Initial pump might trigger async data loading, so we pump properly
    await tester.pumpAndSettle();

    // Verify Settings button tooltip
    final settingsButton = find.widgetWithIcon(IconButton, Icons.settings);
    expect(settingsButton, findsOneWidget);
    expect(
      (tester.widget(settingsButton) as IconButton).tooltip,
      'Configuración',
    );

    // Verify Mic button tooltip
    final micButton = find.widgetWithIcon(IconButton, Icons.mic);
    expect(micButton, findsOneWidget);
    expect(
      (tester.widget(micButton) as IconButton).tooltip,
      'Añadir por voz',
    );
  });

  testWidgets('CalendarScreen FAB has tooltip', (WidgetTester tester) async {
    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(mockPrefs);
            notifier.state = DateTime(2024, 6, 15);
            return notifier;
          }),
        ],
        child: const MaterialApp(
          home: CalendarScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(
      (tester.widget(fab) as FloatingActionButton).tooltip,
      'Añadir evento',
    );
  });

  testWidgets('AgendaScreen FAB has tooltip', (WidgetTester tester) async {
    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          selectedDateProvider.overrideWith((ref) {
            final notifier = SelectedDateNotifier(mockPrefs);
            notifier.state = DateTime(2024, 6, 15);
            return notifier;
          }),
        ],
        child: const MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(
      (tester.widget(fab) as FloatingActionButton).tooltip,
      'Añadir tarea',
    );
  });

  testWidgets('ContactsScreen FAB has tooltip', (WidgetTester tester) async {
    final mockPrefs = MockPreferencesService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
        ],
        child: const MaterialApp(
          home: ContactsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(
      (tester.widget(fab) as FloatingActionButton).tooltip,
      'Añadir contacto',
    );
  });
}
