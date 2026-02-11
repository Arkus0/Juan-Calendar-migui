import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  setUpAll(() async {
    // Ensure Hive boxes are initialized for tests
    await HiveService().initialize();
  });

  testWidgets('ContactFormScreen shows required fields with red asterisk and tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ContactFormScreen(),
        ),
      ),
    );

    // Verify "Guardar contacto" tooltip
    expect(find.byTooltip('Guardar contacto'), findsOneWidget);

    // Verify required fields have red asterisks
    final redAsteriskFinder = find.byWidgetPredicate((widget) {
      if (widget is Text && widget.textSpan is TextSpan) {
        final span = widget.textSpan as TextSpan;
        if (span.children != null) {
           return span.children!.any((child) =>
             child is TextSpan && child.text == ' *' && child.style?.color == Colors.red
           );
        }
      }
      return false;
    });

    // Should find 2 widgets: Nombre and Teléfono labels
    expect(redAsteriskFinder, findsNWidgets(2));
  });
}
