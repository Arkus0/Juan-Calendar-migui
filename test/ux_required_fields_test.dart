import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musician_organizer/widgets/required_label.dart';
import 'package:musician_organizer/screens/event_form_screen.dart';
import 'package:musician_organizer/screens/task_form_screen.dart';
import 'package:musician_organizer/screens/contact_form_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  setUpAll(() async {
     await HiveService().initialize();
  });

  testWidgets('RequiredLabel renders text and red asterisk', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: RequiredLabel('Test Label'),
        ),
      ),
    );

    // Verify the widget is present
    expect(find.byType(RequiredLabel), findsOneWidget);

    // Verify the RichText is rendered
    // Text.rich creates a Text widget, which creates a RichText
    final textFinder = find.byType(Text);
    expect(textFinder, findsOneWidget);

    final textWidget = tester.widget<Text>(textFinder);
    expect(textWidget.textSpan, isNotNull);
    final span = textWidget.textSpan as TextSpan;
    expect(span.text, 'Test Label');
    expect(span.children, isNotEmpty);
    expect((span.children![0] as TextSpan).text, ' *');
    expect((span.children![0] as TextSpan).style?.color, Colors.red);
  });

  testWidgets('EventFormScreen uses RequiredLabel for Title', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: EventFormScreen(),
        ),
      ),
    );

    // Find the RequiredLabel
    final labelFinder = find.byType(RequiredLabel);
    // There might be other RequiredLabels if we add more, but for now check if one exists with 'Título'
    bool found = false;
    for (final element in labelFinder.evaluate()) {
      final widget = element.widget as RequiredLabel;
      if (widget.label == 'Título') {
        found = true;
        break;
      }
    }
    expect(found, isTrue);
  });

  testWidgets('TaskFormScreen uses RequiredLabel for Description', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: TaskFormScreen(),
        ),
      ),
    );

    final labelFinder = find.byType(RequiredLabel);
    bool found = false;
    for (final element in labelFinder.evaluate()) {
      final widget = element.widget as RequiredLabel;
      if (widget.label == 'Descripción') {
        found = true;
        break;
      }
    }
    expect(found, isTrue);
  });

  testWidgets('ContactFormScreen uses RequiredLabel for Name and Phone', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ContactFormScreen(),
        ),
      ),
    );

    final labelFinder = find.byType(RequiredLabel);
    int foundCount = 0;
    for (final element in labelFinder.evaluate()) {
      final widget = element.widget as RequiredLabel;
      if (widget.label == 'Nombre' || widget.label == 'Teléfono') {
        foundCount++;
      }
    }
    expect(foundCount, 2);
  });
}
