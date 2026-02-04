import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';

void main() {
  group('Recurrence Performance Tests', () {
    test('Weekly recurrence is optimized to ~2 years instead of 365 count', () {
      final start = DateTime(2023, 1, 1);
      final event = Evento(
        id: '1',
        titulo: 'Weekly Event',
        tipo: 'bolo',
        inicio: start,
        recurrence: RecurrenceRule(
          type: RecurrenceType.weekly,
          interval: 1,
          // No count or endDate, so it uses default maxCount = 365
        ),
      );

      final instances = event.generateRecurringInstances();

      // Previously generated 365 instances (7 years).
      // Now should generate ~2 years = ~104 weeks + 1 initial = 105.
      expect(instances.length, lessThan(120));
      expect(instances.length, greaterThan(100));

      final lastInstance = instances.last;
      final duration = lastInstance.inicio.difference(start);
      // Duration should be around 2 years (730 days)
      expect(duration.inDays, lessThan(750));
    });

    test('Monthly recurrence is optimized to ~2 years instead of 365 count', () {
      final start = DateTime(2023, 1, 1);
      final event = Evento(
        id: '2',
        titulo: 'Monthly Event',
        tipo: 'bolo',
        inicio: start,
        recurrence: RecurrenceRule(
          type: RecurrenceType.monthly,
          interval: 1,
        ),
      );

      final instances = event.generateRecurringInstances();

      // Previously generated 365 instances (30 years).
      // Now should generate ~2 years = ~24 months + 1 initial = 25.
      expect(instances.length, lessThan(30));
      expect(instances.length, greaterThan(20));

      final lastInstance = instances.last;
      final yearDiff = lastInstance.inicio.year - start.year;
      expect(yearDiff, lessThan(3)); // Should be around 2 years
    });
  });
}
