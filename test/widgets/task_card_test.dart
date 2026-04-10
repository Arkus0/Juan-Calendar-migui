import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/task_card.dart';
import 'package:musician_organizer/models/tarea.dart';

void main() {
  testWidgets('TaskCard ListTile onTap triggers onToggle',
      (WidgetTester tester) async {
    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Comprar pan',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (v) {
              toggledValue = v;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggledValue, true);
  });

  testWidgets('TaskCard has correct semantic label on checkbox',
      (WidgetTester tester) async {
    final tarea = Tarea(
      id: '1',
      descripcion: 'Comprar pan',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (v) {},
          ),
        ),
      ),
    );

    // Verify semantics
    final semanticsHandle = tester.ensureSemantics();

    final checkbox =
        find.bySemanticsLabel("Marcar 'Comprar pan' como completada");
    expect(checkbox, findsOneWidget);

    semanticsHandle.dispose();
  });
}
