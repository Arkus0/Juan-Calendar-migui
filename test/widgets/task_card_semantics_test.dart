import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/task_card.dart';
import 'package:musician_organizer/models/tarea.dart';

void main() {
  testWidgets('TaskCard Checkbox has proper semantic label',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();

    final tarea = Tarea(
      id: '1',
      descripcion: 'Buy strings',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (val) {},
        ),
      ),
    ));

    expect(find.bySemanticsLabel('Marcar \'Buy strings\' como completada'),
        findsOneWidget);

    semanticsHandle.dispose();
  });
}
