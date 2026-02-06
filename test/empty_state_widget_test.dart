import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/empty_state_widget.dart';

void main() {
  testWidgets('EmptyStateWidget renders minimal fields correctly', (WidgetTester tester) async {
    const title = 'Nothing here';
    const icon = Icons.abc;

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            title: title,
            icon: icon,
          ),
        ),
      ),
    );

    expect(find.text(title), findsOneWidget);
    expect(find.byIcon(icon), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('EmptyStateWidget renders all fields correctly', (WidgetTester tester) async {
    const title = 'No contacts';
    const message = 'Add some friends';
    const actionLabel = 'Add Contact';
    bool actionPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            title: title,
            message: message,
            actionLabel: actionLabel,
            onAction: () => actionPressed = true,
          ),
        ),
      ),
    );

    expect(find.text(title), findsOneWidget);
    expect(find.text(message), findsOneWidget);
    expect(find.text(actionLabel), findsOneWidget);

    // Test action
    await tester.tap(find.text(actionLabel));
    expect(actionPressed, true);
  });
}
