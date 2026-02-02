import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';
import '../models/tarea.dart';
import '../widgets/task_card.dart';
import 'task_form_screen.dart';

class AgendaScreen extends ConsumerWidget {
  const AgendaScreen({super.key});

  // Helpers moved to static or instance methods to clean up build()
  DateTime _getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  DateTime _getEndOfWeek(DateTime date) {
    return date.add(Duration(days: DateTime.sunday - date.weekday));
  }

  bool _isSameDate(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  // Optimized list building:
  // 1. Returns List<AgendaItem> instead of List<Widget> to allow ListView.builder
  // 2. Reuses DateFormat instances
  // 3. Avoids creating Widgets for off-screen items
  List<AgendaItem> _buildAgendaItems(List<Tarea> tasks, AgendaViewMode viewMode, DateTime selectedDate) {
    List<Tarea> filteredTasks = [];
    List<AgendaItem> items = [];

    if (viewMode == AgendaViewMode.day) {
      filteredTasks = tasks.where((t) => _isSameDate(t.fecha, selectedDate)).toList();
      // No sorting needed if we assume tasks are somewhat ordered or order doesn't matter within day as much,
      // but let's sort by time/creation if needed. Original didn't sort Day view.
      items.addAll(filteredTasks.map((t) => AgendaTaskItem(t)));

    } else if (viewMode == AgendaViewMode.week) {
      final start = _getStartOfWeek(selectedDate);
      final end = _getEndOfWeek(selectedDate);

      filteredTasks = tasks.where((t) =>
        !t.fecha.isBefore(start.subtract(const Duration(seconds: 1))) &&
        !t.fecha.isAfter(end.add(const Duration(seconds: 1)))
      ).toList();

      filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

      // Reuse DateFormat
      final dateFormat = DateFormat('EEEE, d MMM', 'es');
      String? lastDateStr;

      for (var t in filteredTasks) {
        final dateStr = dateFormat.format(t.fecha);
        if (lastDateStr != dateStr) {
          items.add(AgendaHeaderItem(dateStr));
          lastDateStr = dateStr;
        }
        items.add(AgendaTaskItem(t));
      }

    } else {
      // Month
      filteredTasks = tasks.where((t) => t.fecha.year == selectedDate.year && t.fecha.month == selectedDate.month).toList();
      filteredTasks.sort((a, b) => a.fecha.compareTo(b.fecha));

      final dateFormat = DateFormat('d MMM');
      String? lastWeekStr;

      for (var t in filteredTasks) {
        final weekStart = _getStartOfWeek(t.fecha);
        final weekStr = "Semana del ${dateFormat.format(weekStart)}";
        if (lastWeekStr != weekStr) {
          items.add(AgendaHeaderItem(weekStr, isMonthHeader: true));
          lastWeekStr = weekStr;
        }
        items.add(AgendaTaskItem(t));
      }
    }

    return items;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final tasks = ref.watch(tasksProvider);
    final viewMode = ref.watch(agendaViewProvider);

    final agendaItems = _buildAgendaItems(tasks, viewMode, selectedDate);

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SegmentedButton<AgendaViewMode>(
              segments: const [
                ButtonSegment(value: AgendaViewMode.day, label: Text('Día')),
                ButtonSegment(value: AgendaViewMode.week, label: Text('Semana')),
                ButtonSegment(value: AgendaViewMode.month, label: Text('Mes')),
              ],
              selected: {viewMode},
              onSelectionChanged: (Set<AgendaViewMode> newSelection) {
                ref.read(agendaViewProvider.notifier).state = newSelection.first;
              },
            ),
          ),
          Padding(
             padding: const EdgeInsets.symmetric(vertical: 4),
             child: Text("Fecha seleccionada: ${DateFormat('d/MM/yyyy').format(selectedDate)}", style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            child: agendaItems.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        viewMode == AgendaViewMode.day
                            ? "No hay tareas para hoy"
                            : viewMode == AgendaViewMode.week
                                ? "No hay tareas esta semana"
                                : "No hay tareas este mes",
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: agendaItems.length,
                    itemBuilder: (context, index) {
                      final item = agendaItems[index];
                      return switch (item) {
                        AgendaHeaderItem(text: final text, isMonthHeader: final isMonth) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              text,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isMonth ? Colors.blue : null,
                              ),
                            ),
                          ),
                        AgendaTaskItem(task: final task) => TaskCard(
                            tarea: task,
                            onToggle: (_) => ref.read(tasksProvider.notifier).toggleTarea(task.id),
                          ),
                      };
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'agenda_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TaskFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add_task),
      ),
    );
  }
}

/// Sealed class hierarchy for efficient ListView.builder rendering
sealed class AgendaItem {}

class AgendaHeaderItem extends AgendaItem {
  final String text;
  final bool isMonthHeader;

  AgendaHeaderItem(this.text, {this.isMonthHeader = false});
}

class AgendaTaskItem extends AgendaItem {
  final Tarea task;

  AgendaTaskItem(this.task);
}
