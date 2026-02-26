import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:musician_organizer/screens/calendar_screen.dart';
import 'package:musician_organizer/screens/agenda_screen.dart';
import 'package:musician_organizer/screens/contacts_screen.dart';
import 'package:musician_organizer/services/hive_service.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
    await HiveService().initialize();
  });

  testWidgets('CalendarScreen FAB has correct tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: CalendarScreen(),
        ),
      ),
    );

    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byTooltip('Añadir evento'), findsOneWidget);
  });

  testWidgets('AgendaScreen FAB has correct tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: AgendaScreen(),
        ),
      ),
    );

    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byTooltip('Añadir tarea'), findsOneWidget);
  });

  testWidgets('ContactsScreen FAB has correct tooltip', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ContactsScreen(),
        ),
      ),
    );

    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byTooltip('Añadir contacto'), findsOneWidget);
  });
}
