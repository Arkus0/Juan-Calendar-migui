import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  setUpAll(() async {
    // Ensure Hive boxes are initialized for tests
    await HiveService().initialize();
  });

  testWidgets('ContactFormScreen UI elements check', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ContactFormScreen(),
        ),
      ),
    );

    // Verify title
    expect(find.text('Nuevo Contacto'), findsOneWidget);

    // Verify save button tooltip
    expect(find.byTooltip('Guardar contacto'), findsOneWidget);
  });

  testWidgets('Edit mode shows delete button and dialog', (WidgetTester tester) async {
    final contact = Contacto(id: '1', nombre: 'Test Name', telefono: '123456');

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: ContactFormScreen(contacto: contact),
        ),
      ),
    );

    // Verify title
    expect(find.text('Editar Contacto'), findsOneWidget);

    // Verify Delete button
    final deleteBtn = find.byIcon(Icons.delete);
    expect(deleteBtn, findsOneWidget);
    expect(find.byTooltip('Eliminar contacto'), findsOneWidget);

    // Tap delete button
    await tester.tap(deleteBtn);
    await tester.pumpAndSettle();

    // Verify Dialog
    expect(find.text('Eliminar contacto'), findsOneWidget);
    expect(find.text('¿Estás seguro de que quieres eliminar este contacto?'), findsOneWidget);

    // Tap cancel
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Eliminar contacto'), findsNothing);
  });

  testWidgets('Required fields have visual indicator', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ContactFormScreen(),
          ),
        ),
      );

      // Verify asterisk presence.
      // Since Text.rich with spans is used, find.text('*') works if find.richText is not explicitly needed,
      // but find.text usually matches plain text.
      // Ideally we find by widget predicate.

      final richTextFinder = find.byWidgetPredicate((widget) {
        if (widget is RichText) {
          final span = widget.text as TextSpan;
          // Check if children contains the asterisk span
          if (span.children != null) {
            for (var child in span.children!) {
               if (child is TextSpan && child.text == '*') {
                 return true;
               }
            }
          }
        }
        return false;
      });

      // However, TextFormField uses InputDecorator which renders the label.
      // Let's just search for text containing '*' which often works for accessiblity/semantics or simple text finding.
      // But Flutter's find.text usually matches the whole string unless findRichText is used.

      // Let's simplify: check if there are widgets with '*' text.
      expect(find.textContaining('*', findRichText: true), findsWidgets);
  });
}
