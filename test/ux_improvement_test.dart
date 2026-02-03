import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/widgets/empty_state_widget.dart';

void main() {
  testWidgets('EmptyStateWidget renders correctly', (WidgetTester tester) async {
    const icon = Icons.star;
    const title = 'Test Title';
    const message = 'Test Message';

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            icon: icon,
            title: title,
            message: message,
          ),
        ),
      ),
    );

    expect(find.byIcon(icon), findsOneWidget);
    expect(find.text(title), findsOneWidget);
    expect(find.text(message), findsOneWidget);
  });
}
