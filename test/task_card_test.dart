import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles state via ListTile onTap',
      (WidgetTester tester) async {
    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Comprar cuerdas',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (val) {
            toggledValue = val;
          },
        ),
      ),
    ));

    // Initially not completed
    expect(toggledValue, null);

    // Tap the ListTile (specifically the title text inside it to avoid hitting checkbox)
    await tester.tap(find.text('Comprar cuerdas'));
    await tester.pumpAndSettle();

    // The callback should have been triggered with `true` (since it was false)
    expect(toggledValue, true);
  });

  testWidgets('TaskCard has correct semanticLabel on Checkbox',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();

    final tarea1 = Tarea(
      id: '1',
      descripcion: 'Afinar guitarra',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea1,
          onToggle: (val) {},
        ),
      ),
    ));

    expect(find.bySemanticsLabel("Marcar 'Afinar guitarra' como completada"),
        findsOneWidget);

    final tarea2 = Tarea(
      id: '2',
      descripcion: 'Afinar guitarra',
      fecha: DateTime.now(),
      completada: true,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea2,
          onToggle: (val) {},
        ),
      ),
    ));

    expect(find.bySemanticsLabel("Marcar 'Afinar guitarra' como pendiente"),
        findsOneWidget);

    semanticsHandle.dispose();
  });
}
