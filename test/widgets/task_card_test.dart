import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles state when ListTile is tapped',
      (WidgetTester tester) async {
    bool toggledValue = false;

    final tarea = Tarea(
      id: '1',
      descripcion: 'Comprar cuerdas',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (val) {
              toggledValue = val ?? false;
            },
          ),
        ),
      ),
    );

    // Tap on the ListTile text
    await tester.tap(find.text('Comprar cuerdas'));
    await tester.pumpAndSettle();

    expect(toggledValue, true);
  });

  testWidgets('TaskCard Checkbox has correct semantic label',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();

    final tarea = Tarea(
      id: '1',
      descripcion: 'Comprar cuerdas',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (_) {},
          ),
        ),
      ),
    );

    expect(find.bySemanticsLabel("Marcar 'Comprar cuerdas' como completada"),
        findsOneWidget);

    semanticsHandle.dispose();
  });
}
