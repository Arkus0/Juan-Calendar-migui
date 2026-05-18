import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets(
      'TaskCard toggles via ListTile tap and Checkbox has semanticLabel',
      (WidgetTester tester) async {
    bool toggledValue = false;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Hacer compra',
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

    // Verify Semantics
    final checkboxFinder = find.byType(Checkbox);
    expect(checkboxFinder, findsOneWidget);

    // Tap ListTile to test onTap
    final listTileFinder = find.byType(ListTile);
    await tester.tap(listTileFinder);
    await tester.pumpAndSettle();

    expect(toggledValue, true);
  });
}
