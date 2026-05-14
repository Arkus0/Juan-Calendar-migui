import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard is tappable, toggles checkbox, and has semanticLabel',
      (WidgetTester tester) async {
    bool toggledValue = false;

    final tarea = Tarea(
      id: '1',
      descripcion: 'Comprar cuerdas',
      completada: false,
      fecha: DateTime.now(),
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (val) {
            toggledValue = val ?? false;
          },
        ),
      ),
    ));

    final checkboxSemantics = tester.getSemantics(find.byType(Checkbox));
    expect(checkboxSemantics.label, 'Marcar Comprar cuerdas como completada');

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggledValue, isTrue);

    final tareaCompletada = Tarea(
      id: '1',
      descripcion: 'Comprar cuerdas',
      completada: true,
      fecha: DateTime.now(),
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tareaCompletada,
          onToggle: (val) {
            toggledValue = val ?? false;
          },
        ),
      ),
    ));

    final checkboxSemanticsCompletada =
        tester.getSemantics(find.byType(Checkbox));
    expect(checkboxSemanticsCompletada.label,
        'Marcar Comprar cuerdas como pendiente');
  });
}
