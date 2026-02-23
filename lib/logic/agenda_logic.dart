import 'package:intl/intl.dart';
import '../models/agenda_item.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';

List<AgendaItem> computeAgendaItems({
  required List<Tarea> tasks,
  required DateTime selectedDate,
  required AgendaViewMode viewMode,
}) {
  // Helpers internos
  DateTime getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  DateTime getEndOfWeek(DateTime date) {
    return date.add(Duration(days: DateTime.sunday - date.weekday));
  }

  bool isSameDate(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  List<Tarea> filteredTasks = [];
  final items = <AgendaItem>[];

  if (viewMode == AgendaViewMode.day) {
    filteredTasks =
        tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();
    if (filteredTasks.isEmpty) {
      return [AgendaEmptyItem("No hay tareas para hoy")];
    }
    // En vista diaria, solo mostramos las tareas
    return filteredTasks.map((t) => AgendaTaskItem(t)).toList();
  } else if (viewMode == AgendaViewMode.week) {
    final start = getStartOfWeek(selectedDate);
    final end = getEndOfWeek(selectedDate);

    // Filtrar tareas de la semana
    filteredTasks = tasks
        .where((t) =>
            !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
            !t.fecha.isAfter(end.add(const Duration(seconds: 1))))
        .toList();

    if (filteredTasks.isEmpty) {
      return [AgendaEmptyItem("No hay tareas esta semana")];
    }

    // Agrupar por día
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      // Usamos 'es' locale como en la implementación original
      final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key));
      items.addAll(value.map((t) => AgendaTaskItem(t)));
    });
  } else {
    // Vista Mensual
    // Filtrar tareas del mes
    filteredTasks = tasks
        .where((t) =>
            t.fecha.year == selectedDate.year &&
            t.fecha.month == selectedDate.month)
        .toList();

    if (filteredTasks.isEmpty) {
      return [AgendaEmptyItem("No hay tareas este mes")];
    }

    // Agrupar por semana
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final weekStart = getStartOfWeek(t.fecha);
      final weekStr = "Semana del ${DateFormat('d MMM').format(weekStart)}";
      grouped.putIfAbsent(weekStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key));
      items.addAll(value.map((t) => AgendaTaskItem(t)));
    });
  }

  return items;
}
