import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/task_card.dart';
import 'package:musician_organizer/models/tarea.dart';

void main() {
  testWidgets('TaskCard is tappable, toggles state, and has semantic label', (WidgetTester tester) async {
    final semanticsHandle = tester.ensureSemantics();

    bool? toggledValue;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Buy strings',
      completada: false,
      fecha: DateTime.now(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (val) => toggledValue = val,
          ),
        ),
      ),
    );

    // Verify semantic label
    expect(
      find.bySemanticsLabel('Marcar "Buy strings" como completada'),
      findsOneWidget,
    );

    // Tap the ListTile (which should be tappable now)
    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggledValue, true);
    semanticsHandle.dispose();
  });
}
