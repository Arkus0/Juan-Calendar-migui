import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/agenda_item.dart';
import '../logic/agenda_logic.dart';
import 'app_providers.dart';
import 'data_providers.dart';

/// Provider que calcula la lista de items de la agenda (headers, tareas, mensajes vacíos)
/// basándose en el modo de vista, la fecha seleccionada y la lista de tareas.
///
/// Optimización: Esto mueve la lógica de filtrado y agrupación fuera del método build del widget,
/// permitiendo que Riverpod cachee el resultado y evitando recálculos innecesarios.
final agendaItemsProvider = Provider<List<AgendaItem>>((ref) {
  final selectedDate = ref.watch(selectedDateProvider);
  final tasks = ref.watch(tasksProvider);
  final viewMode = ref.watch(agendaViewProvider);

  return computeAgendaItems(
    tasks: tasks,
    selectedDate: selectedDate,
    viewMode: viewMode,
  );
});
