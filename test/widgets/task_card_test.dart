import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard is tappable and has proper semantics',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Test Task',
      fecha: DateTime(2024, 1, 1),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (val) {
              toggledValue = val;
            },
          ),
        ),
      ),
    );

    // Test ListTile onTap
    await tester.tap(find.byType(ListTile));
    expect(toggledValue, true);

    // Test semantics
    expect(
      find.bySemanticsLabel("Marcar 'Test Task' como completada"),
      findsOneWidget,
    );

    semanticsHandle.dispose();
  });
}
