import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  group('TaskCard Tests', () {
    testWidgets('Tapping ListTile toggles task state',
        (WidgetTester tester) async {
      bool? toggledValue;

      final tarea = Tarea(
        id: '1',
        descripcion: 'Test Task',
        fecha: DateTime.now(),
        completada: false,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskCard(
              tarea: tarea,
              onToggle: (value) {
                toggledValue = value;
              },
            ),
          ),
        ),
      );

      // Verify initial state
      expect(find.byType(Checkbox), findsOneWidget);
      expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, false);

      // Tap the ListTile
      await tester.tap(find.byType(ListTile));
      await tester.pump();

      // Verify the callback was triggered with the correct value
      expect(toggledValue, true);
    });

    testWidgets('Checkbox has correct semantic label',
        (WidgetTester tester) async {
      final semanticsHandle = tester.ensureSemantics();

      final tarea = Tarea(
        id: '1',
        descripcion: 'Test Task',
        fecha: DateTime.now(),
        completada: false,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskCard(
              tarea: tarea,
              onToggle: (value) {},
            ),
          ),
        ),
      );

      // Verify the semantic label is present
      expect(
        find.bySemanticsLabel('Marcar \'Test Task\' como completada'),
        findsOneWidget,
      );

      semanticsHandle.dispose();
    });
  });
}
