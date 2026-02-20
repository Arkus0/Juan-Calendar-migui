import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:uuid/uuid.dart';

void main() {
  late HiveService hiveService;
  const uuid = Uuid();

  setUp(() async {
    await Hive.close();
    hiveService = HiveService();
    await hiveService.initialize();
    await hiveService.clearAll();
  });

  tearDown(() async {
    await hiveService.close();
  });

  test('getAllEventos uses cache and invalidates on save', () async {
    final now = DateTime.now();
    final event1 = Evento(
      id: uuid.v4(),
      titulo: 'Event 1',
      tipo: 'bolo',
      inicio: now,
    );

    await hiveService.saveEvento(event1);

    // First call - populates cache
    final list1 = hiveService.getAllEventos();
    expect(list1.length, 1);
    expect(list1.first.titulo, 'Event 1');

    // Second call - should use cache (we can't easily verify it used cache internally without mocking,
    // but we can verify it returns correct data)
    final list2 = hiveService.getAllEventos();
    expect(list2.length, 1);

    // Add new event - should invalidate cache
    final event2 = Evento(
      id: uuid.v4(),
      titulo: 'Event 2',
      tipo: 'bolo',
      inicio: now,
    );
    await hiveService.saveEvento(event2);

    // Third call - should regenerate and return 2 items
    final list3 = hiveService.getAllEventos();
    expect(list3.length, 2);
    expect(list3.map((e) => e.titulo), containsAll(['Event 1', 'Event 2']));
  });

  test('getAllEventos invalidates on delete', () async {
    final now = DateTime.now();
    final event1 = Evento(id: '1', titulo: 'Event 1', tipo: 'bolo', inicio: now);
    final event2 = Evento(id: '2', titulo: 'Event 2', tipo: 'bolo', inicio: now);

    await hiveService.saveEvento(event1);
    await hiveService.saveEvento(event2);

    final list1 = hiveService.getAllEventos();
    expect(list1.length, 2);

    await hiveService.deleteEvento('1');

    final list2 = hiveService.getAllEventos();
    expect(list2.length, 1);
    expect(list2.first.id, '2');
  });

  test('getAllEventos returns copy, modification does not affect subsequent calls', () async {
    final now = DateTime.now();
    final event1 = Evento(id: '1', titulo: 'Original', tipo: 'bolo', inicio: now);
    await hiveService.saveEvento(event1);

    final list1 = hiveService.getAllEventos();
    // modify list (remove item)
    list1.removeAt(0);
    expect(list1, isEmpty);

    // subsequent call should still have the item
    final list2 = hiveService.getAllEventos();
    expect(list2, isNotEmpty);
    expect(list2.first.titulo, 'Original');
  });
}
