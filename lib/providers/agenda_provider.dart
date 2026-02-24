import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/agenda_item.dart';
import '../screens/agenda_logic.dart';
import 'app_providers.dart';
import 'data_providers.dart';

final agendaItemsProvider = Provider<List<AgendaItem>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final viewMode = ref.watch(agendaViewProvider);
  final selectedDate = ref.watch(selectedDateProvider);

  return AgendaLogic.buildAgendaItems(
    tasks: tasks,
    viewMode: viewMode,
    selectedDate: selectedDate,
  );
});
