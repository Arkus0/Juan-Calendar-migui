import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/providers/settings_provider.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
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

// Mock DossierTemplateNotifier
class MockDossierNotifier extends DossierTemplateNotifier {
  MockDossierNotifier(String initial) : super(MockPreferencesService()) {
    state = initial;
  }
}

// Mock ContactsNotifier to control state and verify method calls
class MockContactsNotifier extends ContactsNotifier {
  bool deleteCalled = false;
  String? deletedId;

  MockContactsNotifier(List<Contacto> initial)
      : super(hiveService: HiveService(), loadOnInit: false) {
    state = initial;
  }

  @override
  Future<void> deleteContacto(String id) async {
    deleteCalled = true;
    deletedId = id;
    // Simulate deletion
    state = state.where((c) => c.id != id).toList();
  }
}

void main() {
  final testContact = Contacto(
    id: '1',
    nombre: 'Test Contact',
    telefono: '123456789',
    email: 'test@example.com',
    notas: 'Test notes',
  );

  testWidgets('ContactsScreen renders contact and navigates to form on tap', (WidgetTester tester) async {
    final mockNotifier = MockContactsNotifier([testContact]);
    final mockDossierNotifier = MockDossierNotifier('Hello [Nombre]');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsProvider.overrideWith((ref) => mockNotifier),
          dossierTemplateProvider.overrideWith((ref) => mockDossierNotifier),
        ],
        child: const MaterialApp(
          home: ContactsScreen(),
        ),
      ),
    );

    // Verify contact is displayed
    expect(find.text('Test Contact'), findsOneWidget);
    expect(find.text('123456789'), findsOneWidget);

    // Verify FAB has tooltip
    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(tester.widget<FloatingActionButton>(fab).tooltip, 'Añadir contacto');

    // Tap on contact card
    await tester.tap(find.text('Test Contact'));
    await tester.pumpAndSettle();

    // Verify navigation to ContactFormScreen
    expect(find.byType(ContactFormScreen), findsOneWidget);
    expect(find.text('Editar Contacto'), findsOneWidget);

    // Verify name field is populated
    expect(find.widgetWithText(TextFormField, 'Test Contact'), findsOneWidget);
  });

  testWidgets('ContactFormScreen shows delete button and confirms deletion', (WidgetTester tester) async {
    final mockNotifier = MockContactsNotifier([testContact]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsProvider.overrideWith((ref) => mockNotifier),
        ],
        child: MaterialApp(
          home: ContactFormScreen(contacto: testContact),
        ),
      ),
    );

    // Verify delete button exists in AppBar
    final deleteButton = find.widgetWithIcon(IconButton, Icons.delete);
    expect(deleteButton, findsOneWidget);
    expect(tester.widget<IconButton>(deleteButton).tooltip, 'Eliminar contacto');

    // Tap delete button
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();

    // Verify confirmation dialog
    expect(find.text('Eliminar contacto'), findsOneWidget);
    expect(find.text('¿Estás seguro de que quieres eliminar este contacto?'), findsOneWidget);

    // Tap 'Eliminar' (Red button)
    // Find text button with 'Eliminar' text
    await tester.tap(find.widgetWithText(TextButton, 'Eliminar'));
    await tester.pumpAndSettle();

    // Verify delete was called
    expect(mockNotifier.deleteCalled, isTrue);
    expect(mockNotifier.deletedId, testContact.id);
  });
}
