import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/screens/task_form_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
    await HiveService().initialize();
  });

  /// Helper to find a required field label with a red asterisk
  Finder findRequiredLabel(String labelText) {
    return find.byWidgetPredicate((widget) {
      if (widget is Text && widget.textSpan != null) {
        final span = widget.textSpan!;
        final text = span.toPlainText();
        // Check if text contains the label and an asterisk
        return text.contains(labelText) && text.contains('*');
      }
      return false;
    });
  }

  testWidgets('EventFormScreen has required field indicators', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: EventFormScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(findRequiredLabel('Título'), findsOneWidget);
  });

  testWidgets('TaskFormScreen has required field indicators', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: TaskFormScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(findRequiredLabel('Descripción'), findsOneWidget);
  });

  testWidgets('ContactFormScreen has required field indicators', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ContactFormScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(findRequiredLabel('Nombre'), findsOneWidget);
    expect(findRequiredLabel('Teléfono'), findsOneWidget);
  });
}
