import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles on tap and has semantics',
      (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
    bool? toggledValue;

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
              toggledValue = val;
            },
          ),
        ),
      ),
    );

    // Initial state
    expect(find.byType(Checkbox), findsOneWidget);

    // Tap the ListTile
    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggledValue, isTrue);

    // Check semantic label
    expect(find.bySemanticsLabel('Marcar \'Comprar cuerdas\' como completada'),
        findsOneWidget);

    semanticsHandle.dispose();
  });
}
