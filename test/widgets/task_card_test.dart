import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard is tappable and interacts correctly', (WidgetTester tester) async {
    bool toggled = false;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Test Task',
      completada: false,
      fecha: DateTime.now(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            tarea: tarea,
            onToggle: (val) {
              toggled = true;
            },
          ),
        ),
      ),
    );

    // Initial state
    expect(find.text('Test Task'), findsOneWidget);
    expect(find.byType(Checkbox), findsOneWidget);

    // Tap on the ListTile (outside the checkbox)
    await tester.tap(find.byType(ListTile));
    await tester.pump();

    // Verify tap registered
    expect(toggled, true);
  });
}
