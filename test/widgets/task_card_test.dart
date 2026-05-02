import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../lib/widgets/task_card.dart';
import '../../lib/models/tarea.dart';

void main() {
  testWidgets('TaskCard is tappable and toggles checkbox state', (WidgetTester tester) async {
    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Test Task',
      fecha: DateTime(2023, 1, 1),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (value) {
            toggledValue = value;
          },
        ),
      ),
    ));

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggledValue, true);
  });

  testWidgets('TaskCard has correct semantic label', (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
    final tarea = Tarea(
      id: '1',
      descripcion: 'Test Task',
      fecha: DateTime(2023, 1, 1),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (value) {},
        ),
      ),
    ));

    expect(find.bySemanticsLabel("Marcar 'Test Task' como completada"), findsOneWidget);
    semanticsHandle.dispose();
  });
}
