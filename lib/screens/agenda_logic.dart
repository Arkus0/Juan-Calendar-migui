import 'package:intl/intl.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';

/// Base class for items in the Agenda list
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

/// Computes the list of items (headers and tasks) for the Agenda screen.
List<AgendaItem> computeAgendaItems({
  required List<Tarea> tasks,
  required DateTime selectedDate,
  required AgendaViewMode viewMode,
}) {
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
  List<AgendaItem> items = [];

  if (viewMode == AgendaViewMode.day) {
    filteredTasks = tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();

    // Add tasks directly (preserves original order)
    for (var task in filteredTasks) {
      items.add(AgendaTask(task));
    }

  } else if (viewMode == AgendaViewMode.week) {
    final start = getStartOfWeek(selectedDate);
    final end = getEndOfWeek(selectedDate);

    // Filter tasks within the week
    filteredTasks = tasks.where((t) =>
      !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
      !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
    ).toList();

    // Sort by date to group correctly
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    // Group by day string
    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key));
      for (var task in value) {
        items.add(AgendaTask(task));
      }
    });

  } else {
    // Month View

    // Filter tasks within the month
    filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();

    // Sort by date
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    // Group by week
    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      final weekStart = getStartOfWeek(t.fecha);
      final weekStr = "Semana del ${DateFormat('d MMM').format(weekStart)}";
      grouped.putIfAbsent(weekStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key, isMonthView: true));
      for (var task in value) {
        items.add(AgendaTask(task));
      }
    });
  }

  return items;
}
