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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final tasks = ref.watch(tasksProvider);
    final viewMode = ref.watch(agendaViewProvider);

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

    List<dynamic> buildTaskList() {
      List<Tarea> filteredTasks = [];

      if (viewMode == AgendaViewMode.day) {
        filteredTasks = tasks.where((t) => isSameDate(t.fecha, selectedDate)).toList();
        if (filteredTasks.isEmpty) {
           return ["_EMPTY_DAY_"];
        }
        return filteredTasks;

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
          final dateStr = DateFormat('EEEE, d MMM', 'es').format(t.fecha); // Need 'es' locale, but assuming default/system
          grouped.putIfAbsent(dateStr, () => []).add(t);
        }

        List<dynamic> items = [];
        grouped.forEach((key, value) {
          items.add(key);
          items.addAll(value);
        });
        return items.isEmpty ? ["_EMPTY_WEEK_"] : items;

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

        List<dynamic> items = [];
        grouped.forEach((key, value) {
          items.add(key);
          items.addAll(value);
        });
        return items.isEmpty ? ["_EMPTY_MONTH_"] : items;
      }
    }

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
            child: Builder(
              builder: (context) {
                final items = buildTaskList();
                // ⚡ Bolt Optimization: Use ListView.builder to lazily instantiate
                // widgets only when they scroll into view, reducing memory and CPU overhead.
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    if (item == "_EMPTY_DAY_") {
                      return const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("No hay tareas para hoy")));
                    } else if (item == "_EMPTY_WEEK_") {
                      return const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("No hay tareas esta semana")));
                    } else if (item == "_EMPTY_MONTH_") {
                      return const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("No hay tareas este mes")));
                    } else if (item is String) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(item, style: TextStyle(fontWeight: FontWeight.bold, color: viewMode == AgendaViewMode.month ? Colors.blue : null)),
                      );
                    } else if (item is Tarea) {
                      return TaskCard(
                        tarea: item,
                        onToggle: (_) => ref.read(tasksProvider.notifier).toggleTarea(item.id),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                );
              }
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
