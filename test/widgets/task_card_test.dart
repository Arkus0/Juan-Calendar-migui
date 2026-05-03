import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard toggles via ListTile onTap and has correct semanticLabel', (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();
    bool? toggledValue;

    final tarea = Tarea(
      id: '1',
      descripcion: 'Buy groceries',
      completada: false,
      fecha: DateTime.now(),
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

    // Check semantic label
    expect(
      find.bySemanticsLabel("Marcar 'Buy groceries' como completada"),
      findsOneWidget,
    );

    // Tap the ListTile (which contains the title text)
    await tester.tap(find.text('Buy groceries'));
    await tester.pumpAndSettle();

    expect(toggledValue, isTrue);

    semanticsHandle.dispose();
  });
}
