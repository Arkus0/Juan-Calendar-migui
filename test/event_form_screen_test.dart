import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  setUpAll(() async {
    // Ensure Hive boxes are initialized for tests
    await HiveService().initialize();
  });

  testWidgets('Delete button shows confirmation dialog', (WidgetTester tester) async {
    final event = Evento(
      id: 'test-id',
      titulo: 'Test Event',
      tipo: 'bolo',
      inicio: DateTime.now(),
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: EventFormScreen(evento: event),
        ),
      ),
    );

    // Verify delete button is present
    final deleteButtonFinder = find.byIcon(Icons.delete);
    expect(deleteButtonFinder, findsOneWidget);

    // Tap delete button
    await tester.tap(deleteButtonFinder);
    await tester.pumpAndSettle();

    // Verify dialog appears
    expect(find.text('Eliminar evento'), findsOneWidget);
    expect(find.text('¿Estás seguro de que quieres eliminar este evento?'), findsOneWidget);

    // Tap Cancel
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();

    // Verify dialog is gone
    expect(find.text('Eliminar evento'), findsNothing);

    // Tap delete button again
    await tester.tap(deleteButtonFinder);
    await tester.pumpAndSettle();

    // Tap Delete
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();
  });

  testWidgets('Event form shows required asterisk for Title', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: EventFormScreen(),
        ),
      ),
    );

    // Verify Title label has red asterisk
    expect(find.byWidgetPredicate((widget) {
      if (widget is Text && widget.textSpan is TextSpan) {
        final span = widget.textSpan as TextSpan;
        if (span.children != null && span.children!.length >= 2) {
           final first = span.children![0];
           final second = span.children![1];
           if (first is TextSpan && second is TextSpan) {
             return first.text == 'Título' &&
                    second.text == ' *' &&
                    second.style?.color == Colors.red;
           }
        }
      }
      return false;
    }), findsOneWidget);
  });
}
