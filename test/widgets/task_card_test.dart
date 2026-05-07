import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard ListTile is tappable and toggles checkbox',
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

    // Tap the ListTile
    await tester.tap(find.byType(ListTile));
    await tester.pump();

    expect(toggledValue, true);
  });

  testWidgets('TaskCard Checkbox has predictive semantic label',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
    final tarea = Tarea(
      id: '2',
      descripcion: 'Practicar Escalas',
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

    expect(
      find.bySemanticsLabel('Marcar \'Practicar Escalas\' como completada'),
      findsOneWidget,
    );

    semanticsHandle.dispose();
  });
}
