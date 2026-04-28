import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/task_card.dart';
import 'package:musician_organizer/models/tarea.dart';

void main() {
  testWidgets('TaskCard is tappable and calls onToggle when ListTile is tapped',
      (WidgetTester tester) async {
    bool toggled = false;
    final tarea = Tarea(
      id: '1',
      descripcion: 'Buy strings',
      fecha: DateTime.now(),
      completada: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskCard(
          tarea: tarea,
          onToggle: (val) {
            toggled = true;
          },
        ),
      ),
    ));

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(toggled, isTrue);
  });
}
