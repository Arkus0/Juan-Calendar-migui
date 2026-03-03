import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/agenda_item.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';

// Helpers
DateTime _getStartOfWeek(DateTime date) {
  return date.subtract(Duration(days: date.weekday - 1));
}

DateTime _getEndOfWeek(DateTime date) {
  return date.add(Duration(days: DateTime.sunday - date.weekday));
}

bool _isSameDate(DateTime d1, DateTime d2) {
  return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
}

final agendaItemsProvider = Provider<List<AgendaItem>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final selectedDate = ref.watch(selectedDateProvider);
  final viewMode = ref.watch(agendaViewProvider);

  List<Tarea> filteredTasks = [];
  final items = <AgendaItem>[];

  if (viewMode == AgendaViewMode.day) {
    filteredTasks = tasks.where((t) => _isSameDate(t.fecha, selectedDate)).toList();
    if (filteredTasks.isEmpty) {
      items.add(const EmptyItem("No hay tareas para hoy"));
    } else {
      items.addAll(filteredTasks.map((t) => TaskItem(t)));
    }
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

    if (grouped.isEmpty) {
      items.add(const EmptyItem("No hay tareas esta semana"));
    } else {
      grouped.forEach((key, value) {
        items.add(HeaderItem(key));
        items.addAll(value.map((t) => TaskItem(t)));
      });
    }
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

    if (grouped.isEmpty) {
      items.add(const EmptyItem("No hay tareas este mes"));
    } else {
      grouped.forEach((key, value) {
        items.add(HeaderItem(key));
        items.addAll(value.map((t) => TaskItem(t)));
      });
    }
  }

  return items;
});
