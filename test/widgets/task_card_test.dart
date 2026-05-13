import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles via ListTile tap and has semantic label',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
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
          onToggle: (val) => toggledValue = val,
        ),
      ),
    ));

    final listTile = find.byType(ListTile);
    expect(listTile, findsOneWidget);

    final checkbox =
        find.bySemanticsLabel('Marcar Comprar cuerdas como completada');
    expect(checkbox, findsOneWidget);

    await tester.tap(listTile);
    await tester.pumpAndSettle();

    expect(toggledValue, true);
    semanticsHandle.dispose();
  });
}
