import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles on ListTile tap and has correct semantics', (
    WidgetTester tester,
  ) async {
    final semanticsHandle = tester.ensureSemantics();

    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Practicar escalas',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(tarea: tarea, onToggle: (val) => toggledValue = val),
        ),
      ),
    );

    // Verify Semantics
    expect(
      find.bySemanticsLabel('Marcar \'Practicar escalas\' como completada'),
      findsOneWidget,
    );

    // Verify onTap via ListTile
    await tester.tap(find.byType(ListTile));
    await tester.pump();

    expect(toggledValue, isTrue);
    semanticsHandle.dispose();
  });
}
