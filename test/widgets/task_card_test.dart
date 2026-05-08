import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard handles onTap and semantics correctly',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();

    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Test task',
      fecha: DateTime.now(),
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

    // Verify semantics
    expect(
      find.bySemanticsLabel("Marcar 'Test task' como completada"),
      findsOneWidget,
    );

    // Verify onTap (taps the ListTile)
    await tester.tap(find.byType(ListTile));
    await tester.pump();

    expect(toggledValue, true);

    semanticsHandle.dispose();
  });
}
