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

  testWidgets('EventFormScreen has required asterisk for Title', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: EventFormScreen(),
        ),
      ),
    );

    // Verify Title field has asterisk
    expect(
      find.byWidgetPredicate((widget) {
        if (widget is RichText) {
          final span = widget.text as InlineSpan;
          return span.toPlainText().contains('Título *');
        }
        return false;
      }),
      findsOneWidget,
      reason: 'Title field should have a red asterisk',
    );
  });

  testWidgets('TaskFormScreen has required asterisk for Description', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: TaskFormScreen(),
        ),
      ),
    );

    expect(
      find.byWidgetPredicate((widget) {
        if (widget is RichText) {
          final span = widget.text as InlineSpan;
          return span.toPlainText().contains('Descripción *');
        }
        return false;
      }),
      findsOneWidget,
      reason: 'Description field should have a red asterisk',
    );
  });

  testWidgets('ContactFormScreen has required asterisk for Name and Phone', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ContactFormScreen(),
        ),
      ),
    );

    expect(
      find.byWidgetPredicate((widget) {
        if (widget is RichText) {
          final span = widget.text as InlineSpan;
          return span.toPlainText().contains('Nombre *');
        }
        return false;
      }),
      findsOneWidget,
      reason: 'Name field should have a red asterisk',
    );

    expect(
      find.byWidgetPredicate((widget) {
        if (widget is RichText) {
          final span = widget.text as InlineSpan;
          return span.toPlainText().contains('Teléfono *');
        }
        return false;
      }),
      findsOneWidget,
      reason: 'Phone field should have a red asterisk',
    );
  });
}
