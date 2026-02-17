import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';

sealed class AgendaItem {}

class AgendaHeader extends AgendaItem {
  final String title;
  final bool isMonthView;

  AgendaHeader(this.title, {this.isMonthView = false});
}

class AgendaTask extends AgendaItem {
  final Tarea tarea;

  AgendaTask(this.tarea);
}

DateTime getStartOfWeek(DateTime date) {
  return date.subtract(Duration(days: date.weekday - 1));
}

DateTime getEndOfWeek(DateTime date) {
  return date.add(Duration(days: DateTime.sunday - date.weekday));
}

bool isSameDate(DateTime d1, DateTime d2) {
  return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
}

List<AgendaItem> computeAgendaItems(
  List<Tarea> tasks,
  DateTime selectedDate,
  AgendaViewMode viewMode,
) {
  List<Tarea> filteredTasks = [];
  List<AgendaItem> items = [];

  if (viewMode == AgendaViewMode.day) {
    filteredTasks = tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();
    if (filteredTasks.isEmpty) {
      return [];
    }
    items.addAll(filteredTasks.map((t) => AgendaTask(t)));

  } else if (viewMode == AgendaViewMode.week) {
    final start = getStartOfWeek(selectedDate);
    final end = getEndOfWeek(selectedDate);

    // Filter
    filteredTasks = tasks.where((t) =>
      !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
      !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
    ).toList();

    // Sort
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    // Group
    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key));
      items.addAll(value.map((t) => AgendaTask(t)));
    });

  } else {
    // Month
    filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();

    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final weekStart = getStartOfWeek(t.fecha);
      final weekStr = "Semana del ${DateFormat('d MMM').format(weekStart)}";
      grouped.putIfAbsent(weekStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key, isMonthView: true));
      items.addAll(value.map((t) => AgendaTask(t)));
    });
  }

  return items;
}

final agendaItemsProvider = Provider<List<AgendaItem>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final selectedDate = ref.watch(selectedDateProvider);
  final viewMode = ref.watch(agendaViewProvider);

  return computeAgendaItems(tasks, selectedDate, viewMode);
});
