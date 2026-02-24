import 'package:intl/intl.dart';
import '../models/agenda_item.dart';
import '../models/tarea.dart';
import '../providers/app_providers.dart';

class AgendaLogic {
  static List<AgendaItem> buildAgendaItems({
    required List<Tarea> tasks,
    required DateTime selectedDate,
    required AgendaViewMode viewMode,
  }) {
    List<Tarea> filteredTasks = [];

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

    if (viewMode == AgendaViewMode.day) {
      filteredTasks = tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();
      if (filteredTasks.isEmpty) {
        return [EmptyItem("No hay tareas para hoy")];
      }
      return filteredTasks.map((t) => TaskItem(t)).toList();

    } else if (viewMode == AgendaViewMode.week) {
      final start = getStartOfWeek(selectedDate);
      final end = getEndOfWeek(selectedDate);

      filteredTasks = tasks.where((t) =>
        !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
        !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
      ).toList();

      if (filteredTasks.isEmpty) {
        return [EmptyItem("No hay tareas esta semana")];
      }

      filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

      Map<String, List<Tarea>> grouped = {};
      for (var t in filteredTasks) {
        // Use 'es' locale if available, but fallback gracefully if not initialized in tests
        String dateStr;
        try {
          dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha);
        } catch (_) {
          dateStr = DateFormat('EEEE, d MMM').format(t.fecha);
        }
        grouped.putIfAbsent(dateStr, () => []).add(t);
      }

      List<AgendaItem> items = [];
      grouped.forEach((key, value) {
        items.add(HeaderItem(key));
        items.addAll(value.map((t) => TaskItem(t)));
      });
      return items;

    } else {
      // Month
      filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();

      if (filteredTasks.isEmpty) {
        return [EmptyItem("No hay tareas este mes")];
      }

      filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

      Map<String, List<Tarea>> grouped = {};
      for (var t in filteredTasks) {
        final weekStart = getStartOfWeek(t.fecha);
        final weekStr = "Semana del ${DateFormat('d MMM').format(weekStart)}";
        grouped.putIfAbsent(weekStr, () => []).add(t);
      }

      List<AgendaItem> items = [];
      grouped.forEach((key, value) {
        items.add(HeaderItem(key));
        items.addAll(value.map((t) => TaskItem(t)));
      });
      return items;
    }
  }
}
