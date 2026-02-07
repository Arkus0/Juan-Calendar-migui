import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/settings_screen.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:musician_organizer/services/preferences_service.dart';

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
class MockNotificationService implements NotificationService {
  @override
  Future<void> scheduleDailyBriefing(TimeOfDay time) async {}
  @override
  Future<void> cancelDailyBriefing() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('SettingsScreen rendering and accessibility', (WidgetTester tester) async {
    final mockPrefs = MockPreferencesService();
    final mockNotifications = MockNotificationService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesServiceProvider.overrideWithValue(mockPrefs),
          notificationServiceProvider.overrideWithValue(mockNotifications),
        ],
        child: const MaterialApp(
          home: SettingsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify Title
    expect(find.text('Ajustes'), findsOneWidget);

    // Verify "Guardar plantilla" tooltip exists
    expect(find.byTooltip('Guardar plantilla'), findsOneWidget);

    // Verify Briefing Switch
    expect(find.byType(Switch), findsOneWidget);

    // Test interaction (toggle switch)
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    // Verify SnackBar appears (meaning logic ran successfully)
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Briefing Matutino activado para las 08:00'), findsOneWidget);
  });
}
