import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/empty_state.dart';

void main() {
  testWidgets('EmptyState renders message and icon', (WidgetTester tester) async {
    const message = 'No items found';
    const icon = Icons.warning;

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyState(
            message: message,
            icon: icon,
          ),
        ),
      ),
    );

    expect(find.text(message), findsOneWidget);
    expect(find.byIcon(icon), findsOneWidget);
  });

  testWidgets('EmptyState uses default icon', (WidgetTester tester) async {
    const message = 'No items found';

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyState(
            message: message,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
  });
}
