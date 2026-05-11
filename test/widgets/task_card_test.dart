import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard ListTile is tappable and has correct semantics',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Buy groceries',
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

    // Find the ListTile and tap it
    final listTileFinder = find.byType(ListTile);
    expect(listTileFinder, findsOneWidget);

    await tester.tap(listTileFinder);
    await tester.pumpAndSettle();

    expect(toggledValue, isTrue);

    // Check semantics
    expect(find.bySemanticsLabel('Mark Buy groceries as completed'),
        findsOneWidget);

    semanticsHandle.dispose();
  });
}
