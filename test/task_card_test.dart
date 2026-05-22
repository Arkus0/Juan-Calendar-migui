import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/task_card.dart';
import 'package:musician_organizer/models/tarea.dart';

void main() {
  testWidgets('TaskCard toggles semantic label correctly',
      (WidgetTester tester) async {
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
            onToggle: (_) {},
          ),
        ),
      ),
    );

    final Checkbox checkbox = tester.widget(find.byType(Checkbox));
    expect(checkbox.semanticLabel, 'Marcar "Comprar cuerdas" como completada');
  });
}
