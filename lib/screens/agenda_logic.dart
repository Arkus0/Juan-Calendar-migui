import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/tarea.dart';
import '../models/agenda_item.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';

// Helper functions (extracted from AgendaScreen and made pure)
DateTime _getStartOfWeek(DateTime date) {
  return date.subtract(Duration(days: date.weekday - 1));
}

DateTime _getEndOfWeek(DateTime date) {
  return date.add(Duration(days: DateTime.sunday - date.weekday));
}

bool _isSameDate(DateTime d1, DateTime d2) {
  return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
}

List<AgendaItem> generateAgendaItems(List<Tarea> tasks, AgendaViewMode viewMode, DateTime selectedDate) {
  List<Tarea> filteredTasks = [];
  List<AgendaItem> items = [];

  if (viewMode == AgendaViewMode.day) {
    filteredTasks = tasks.where((t) => _isSameDate(t.fecha, selectedDate)).toList();
    if (filteredTasks.isEmpty) {
      return [const EmptyItem("No hay tareas para hoy")];
    }
    return filteredTasks.map((t) => TaskItem(t)).toList();

  } else if (viewMode == AgendaViewMode.week) {
    final start = _getStartOfWeek(selectedDate);
    final end = _getEndOfWeek(selectedDate);

    // Filter
    filteredTasks = tasks.where((t) =>
      !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
      !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
    ).toList();

    // Group by day
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(HeaderItem(key));
      items.addAll(value.map((t) => TaskItem(t)));
    });

    return items.isEmpty ? [const EmptyItem("No hay tareas esta semana")] : items;

  } else {
    // Month
    // Filter
    filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();

    // Group by week
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final weekStart = _getStartOfWeek(t.fecha);
      final weekStr = "Semana del ${DateFormat('d MMM').format(weekStart)}";
      grouped.putIfAbsent(weekStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(HeaderItem(key));
      items.addAll(value.map((t) => TaskItem(t)));
    });

    return items.isEmpty ? [const EmptyItem("No hay tareas este mes")] : items;
  }
}

final agendaItemsProvider = Provider<List<AgendaItem>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final viewMode = ref.watch(agendaViewProvider);
  final selectedDate = ref.watch(selectedDateProvider);

  return generateAgendaItems(tasks, viewMode, selectedDate);
});
