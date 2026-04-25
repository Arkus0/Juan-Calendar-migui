import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard is tappable and has correct semanticLabel', (
    WidgetTester tester,
  ) async {
    final semanticsHandle = tester.ensureSemantics();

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

    expect(
      find.bySemanticsLabel("Marcar 'Comprar cuerdas' como completada"),
      findsOneWidget,
    );

    await tester.tap(find.text('Comprar cuerdas'));
    await tester.pump();

    expect(toggledValue, isTrue);

    semanticsHandle.dispose();
  });
}
