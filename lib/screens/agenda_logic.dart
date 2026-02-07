import 'package:intl/intl.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';

sealed class AgendaItem {}

class AgendaHeader extends AgendaItem {
  final String title;
  AgendaHeader(this.title);
}

class AgendaTaskItem extends AgendaItem {
  final Tarea tarea;
  AgendaTaskItem(this.tarea);
}

List<AgendaItem> buildAgendaItems(
  List<Tarea> tasks,
  DateTime selectedDate,
  AgendaViewMode viewMode,
) {
  // Helpers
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

  if (viewMode == AgendaViewMode.day) {
    filteredTasks =
        tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();

    if (filteredTasks.isEmpty) return [];

    return filteredTasks.map((t) => AgendaTaskItem(t)).toList();
  } else if (viewMode == AgendaViewMode.week) {
    final start = getStartOfWeek(selectedDate);
    final end = getEndOfWeek(selectedDate);

    // Filter
    filteredTasks = tasks.where((t) =>
      !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
      !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
    ).toList();

    if (filteredTasks.isEmpty) return [];

    // Group by day
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    List<AgendaItem> items = [];
    grouped.forEach((key, value) {
      items.add(AgendaHeader(key));
      items.addAll(value.map((t) => AgendaTaskItem(t)));
    });

    return items;
  } else {
    // Month
    // Filter
    filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();

    if (filteredTasks.isEmpty) return [];

    // Group by week
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final weekStart = getStartOfWeek(t.fecha);
      final weekStr = "Semana del ${DateFormat('d MMM', 'es').format(weekStart)}";
      grouped.putIfAbsent(weekStr, () => []).add(t);
    }

    List<AgendaItem> items = [];
    grouped.forEach((key, value) {
      items.add(AgendaHeader(key));
      items.addAll(value.map((t) => AgendaTaskItem(t)));
    });

    return items;
  }
}
