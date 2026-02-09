import 'package:intl/intl.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';

sealed class AgendaItem {}

class AgendaHeader extends AgendaItem {
  final String title;
  final bool isMonthView;
  AgendaHeader(this.title, {this.isMonthView = false});
}

class AgendaTaskItem extends AgendaItem {
  final Tarea tarea;
  AgendaTaskItem(this.tarea);
}

List<AgendaItem> buildAgendaItems(
    AgendaViewMode viewMode, DateTime selectedDate, List<Tarea> tasks) {
  List<AgendaItem> items = [];

  // Helper functions
  DateTime getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  DateTime getEndOfWeek(DateTime date) {
    return date.add(Duration(days: DateTime.sunday - date.weekday));
  }

  bool isSameDate(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  if (viewMode == AgendaViewMode.day) {
    final filteredTasks =
        tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();

    if (filteredTasks.isNotEmpty) {
      items.addAll(filteredTasks.map((t) => AgendaTaskItem(t)));
    }
  } else if (viewMode == AgendaViewMode.week) {
    final start = getStartOfWeek(selectedDate);
    final end = getEndOfWeek(selectedDate);

    // Filter
    final filteredTasks = tasks.where((t) =>
        !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
        !t.fecha.isAfter(end.add(const Duration(seconds: 1)))).toList();

    // Group by day
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key, isMonthView: false));
      items.addAll(value.map((t) => AgendaTaskItem(t)));
    });
  } else {
    // Month
    // Filter
    final filteredTasks = tasks
        .where((t) =>
            t.fecha.year == selectedDate.year &&
            t.fecha.month == selectedDate.month)
        .toList();

    // Group by week
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final weekStart = getStartOfWeek(t.fecha);
      final weekStr = "Semana del ${DateFormat('d MMM').format(weekStart)}";
      grouped.putIfAbsent(weekStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key, isMonthView: true));
      items.addAll(value.map((t) => AgendaTaskItem(t)));
    });
  }

  return items;
}
