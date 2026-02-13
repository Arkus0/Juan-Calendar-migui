import 'package:intl/intl.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';

sealed class AgendaItem {}

class AgendaHeader extends AgendaItem {
  final String text;
  final bool isMonthView;

  AgendaHeader(this.text, {this.isMonthView = false});
}

class AgendaTask extends AgendaItem {
  final Tarea task;

  AgendaTask(this.task);
}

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

List<AgendaItem> computeAgendaItems(
  List<Tarea> tasks,
  DateTime selectedDate,
  AgendaViewMode viewMode,
) {
  List<Tarea> filteredTasks = [];
  List<AgendaItem> items = [];

  if (viewMode == AgendaViewMode.day) {
    filteredTasks = tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();
    // Sort by time if needed, currently implicitly sorted by creation or whatever
    // But let's sort by date to be safe/consistent
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    for (var task in filteredTasks) {
      items.add(AgendaTask(task));
    }

  } else if (viewMode == AgendaViewMode.week) {
    final start = getStartOfWeek(selectedDate);
    final end = getEndOfWeek(selectedDate);

    // Filter
    filteredTasks = tasks.where((t) =>
      !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
      !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
    ).toList();

    // Group by day
    filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

    Map<String, List<Tarea>> grouped = {};
    for (var t in filteredTasks) {
      // Using 'es' locale as per project memory, but if not available might need fallback
      // Assuming 'es' is initialized or will use default if not.
      // To be safe and pure, we can use default if 'es' isn't loaded,
      // but in UI it was using 'es'.
      // We will try to use 'es' but need to make sure it doesn't crash if locale data isn't loaded in tests.
      // For now, let's just use 'es'.
      String dateStr;
      try {
        dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
      } catch (e) {
        // Fallback if locale not found
        dateStr = DateFormat('EEEE, d MMM').format(t.fecha);
      }
      grouped.putIfAbsent(dateStr, () => []).add(t);
    }

    grouped.forEach((key, value) {
      items.add(AgendaHeader(key, isMonthView: false));
      for (var task in value) {
        items.add(AgendaTask(task));
      }
    });

  } else {
    // Month
    // Filter
    filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();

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
      for (var task in value) {
        items.add(AgendaTask(task));
      }
    });
  }

  return items;
}
