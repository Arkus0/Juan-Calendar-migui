import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/widgets/contact_card.dart';

// Fake ContactsNotifier that doesn't use HiveService
class FakeContactsNotifier extends StateNotifier<List<Contacto>> implements ContactsNotifier {
  FakeContactsNotifier(List<Contacto> initialContacts) : super(initialContacts);

  @override
  HiveService get _hiveService => throw UnimplementedError();

  @override
  Future<void> addContacto(Contacto contacto) async {
    state = [...state, contacto];
  }

  @override
  Future<void> updateContacto(Contacto contacto) async {
    state = [
      for (final c in state)
        if (c.id == contacto.id) contacto else c,
    ];
  }

  @override
  Future<void> deleteContacto(String id) async {
    state = state.where((c) => c.id != id).toList();
  }

  @override
  Future<void> _loadData() async {}

  @override
  Future<void> _loadDummyData() async {}

  @override
  void refresh() {}

  @override
  Future<void> saveContacto(Contacto contacto) async {
    addContacto(contacto);
  }
}

void main() {
  setUpAll(() async {
    // We don't need real Hive initialization if we mock the provider
  });

  testWidgets('Tapping a contact card opens edit screen', (WidgetTester tester) async {
    final contact = Contacto(
      id: 'test-contact-1',
      nombre: 'Test Contact',
      telefono: '123456789',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsProvider.overrideWith((ref) => FakeContactsNotifier([contact])),
        ],
        child: MaterialApp(
          home: ContactsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify contact is displayed
    expect(find.text('Test Contact'), findsOneWidget);

    // Tap the contact card
    await tester.tap(find.byType(ContactCard));
    await tester.pumpAndSettle();

    // Verify we are on the edit screen
    expect(find.byType(ContactFormScreen), findsOneWidget);
    expect(find.text('Editar Contacto'), findsOneWidget);
  });

  testWidgets('Delete button in ContactFormScreen shows confirmation and deletes', (WidgetTester tester) async {
    final contact = Contacto(
      id: 'test-contact-2',
      nombre: 'To Delete',
      telefono: '987654321',
    );

    final notifier = FakeContactsNotifier([contact]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsProvider.overrideWith((ref) => notifier),
        ],
        child: MaterialApp(
          home: ContactFormScreen(contacto: contact),
        ),
      ),
    );

    // Verify delete button is present
    final deleteButtonFinder = find.byIcon(Icons.delete);
    expect(deleteButtonFinder, findsOneWidget);

    // Tap delete button
    await tester.tap(deleteButtonFinder);
    await tester.pumpAndSettle();

    // Verify confirmation dialog
    expect(find.text('Eliminar contacto'), findsOneWidget);
    expect(find.text('¿Estás seguro de que quieres eliminar este contacto?'), findsOneWidget);

    // Confirm deletion
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();

    // Verify we closed the screen
    expect(find.byType(ContactFormScreen), findsNothing);

    // Verify deletion in notifier state
    expect(notifier.state.any((c) => c.id == 'test-contact-2'), isFalse);
  });
}
