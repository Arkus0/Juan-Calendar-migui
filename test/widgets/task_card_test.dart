import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles when ListTile is tapped', (WidgetTester tester) async {
    bool toggled = false;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Hacer la compra',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (val) {
            toggled = val ?? false;
          },
        ),
      ),
    ));

    // Tap the ListTile (by tapping the text inside it)
    await tester.tap(find.text('Hacer la compra'));
    await tester.pumpAndSettle();

    expect(toggled, isTrue);
  });

  testWidgets('TaskCard Checkbox has correct semantic label', (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();

    final tarea = Tarea(
      id: '1',
      descripcion: 'Hacer la compra',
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

    expect(
      find.bySemanticsLabel('Marcar \'Hacer la compra\' como completada'),
      findsOneWidget,
    );

    semanticsHandle.dispose();
  });
}
