import 'package:flutter_test/flutter_test.dart';
import 'package:musician_organizer/models/evento.dart';
import 'package:musician_organizer/models/recurrence_rule.dart';
import 'package:musician_organizer/models/tarea.dart';
import 'package:musician_organizer/models/contacto.dart';
import 'package:musician_organizer/providers/data_providers.dart';
import 'package:musician_organizer/services/hive_service.dart';
import 'package:musician_organizer/services/notification_service.dart';
import 'package:hive/hive.dart';

// Fake implementations

class FakeHiveService implements HiveService {
  final Map<String, Evento> _events = {};

  // Stub unused methods
  @override
  Future<void> initialize() async {}

  @override
  Box<Evento> get eventosBoxInstance => throw UnimplementedError();
  @override
  Box<Tarea> get tareasBoxInstance => throw UnimplementedError();
  @override
  Box<Contacto> get contactosBoxInstance => throw UnimplementedError();

  @override
  Future<void> saveEvento(Evento evento) async {
    _events[evento.id] = evento;
  }

  @override
  List<Evento> getAllEventos() {
    // Simulate the expensive operation: generate instances for each recurring event
    final allInstances = <Evento>[];
    for (var event in _events.values) {
       // Only process parent events
       if (!event.isRecurringInstance) {
         if (event.recurrence != null && event.recurrence!.type != RecurrenceType.none) {
             // Simulate generation (this logic is copied from Evento.generateRecurringInstances roughly)
             // We use the actual method on the object if available, or simulate it.
             // Since Evento is a real object, we can call its method.
             final instances = event.generateRecurringInstances();
             allInstances.addAll(instances);
         } else {
             allInstances.add(event);
         }
       }
    }
    return allInstances;
  }

  @override
  Future<void> deleteEvento(String id) async {
    _events.remove(id);
  }

  @override
  Evento? getEvento(String id) => _events[id];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeNotificationService implements NotificationService {
  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermissions() async { return true; }

  @override
  set onNotificationTapCallback(Function(String?)? callback) {}

  @override
  Future<void> scheduleEventNotifications(Evento evento) async {}

  @override
  Future<void> cancelEventNotifications(String id) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late FakeHiveService hiveService;
  late FakeNotificationService notificationService;
  late EventsNotifier notifier;

  setUp(() async {
    hiveService = FakeHiveService();
    notificationService = FakeNotificationService();

    // Pre-populate with some recurring events to simulate load
    // 50 recurring events * 365 instances = 18,250 items.
    final now = DateTime.now();
    for (int i = 0; i < 50; i++) {
      await hiveService.saveEvento(Evento(
        id: 'event-$i',
        titulo: 'Event $i',
        tipo: 'bolo',
        inicio: now.add(Duration(days: i)), // Stagger start dates to test sort impact
        recurrence: RecurrenceRule(type: RecurrenceType.daily, interval: 1), // Defaults to 365 instances
      ));
    }

    notifier = EventsNotifier(
      hiveService: hiveService,
      notificationService: notificationService,
      loadOnInit: true,
    );
    // Wait for initial load
    await Future.delayed(Duration.zero);
  });

  test('addEvento performance with sorting', () async {
    // Warmup
    hiveService.getAllEventos();

    final stopwatch = Stopwatch()..start();

    await notifier.addEvento(Evento(
      id: 'new-event',
      titulo: 'New Event',
      tipo: 'bolo',
      inicio: DateTime.now(),
      recurrence: RecurrenceRule(type: RecurrenceType.daily, interval: 1),
    ));

    // Manually trigger sort to simulate if we added it to code
    // notifier.state.sort((a, b) => a.inicio.compareTo(b.inicio));
    // But notifier.state is list.
    // In test, we modify the notifier code itself.

    stopwatch.stop();
    print('addEvento took ${stopwatch.elapsedMilliseconds} ms with 50 existing recurring events');
  });
}
