import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard ListTile onTap toggles checkbox', (
    WidgetTester tester,
  ) async {
    bool? toggledValue;

    final tarea = Tarea(
      id: 'test-id',
      descripcion: 'Comprar cuerdas',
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

    // Tap the ListTile directly
    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggledValue, isTrue);
  });

  testWidgets('TaskCard Checkbox has correct semantic label', (
    WidgetTester tester,
  ) async {
    final semanticsHandle = tester.ensureSemantics();

    final tarea = Tarea(
      id: 'test-id',
      descripcion: 'Comprar cuerdas',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(tarea: tarea, onToggle: (value) {}),
        ),
      ),
    );

    // Verify the semantic label is present
    expect(
      find.bySemanticsLabel("Marcar 'Comprar cuerdas' como completada"),
      findsOneWidget,
    );

    semanticsHandle.dispose();
  });
}
