import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';
import '../widgets/task_card.dart';
import 'task_form_screen.dart';
import 'agenda_logic.dart';

class AgendaScreen extends ConsumerWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final tasks = ref.watch(tasksProvider);
    final viewMode = ref.watch(agendaViewProvider);

    // Compute items using the extracted logic
    // Ideally this could be memoized or in a provider, but standard build is fast enough for now
    // provided we use ListView.builder for rendering.
    final items = computeAgendaItems(tasks, selectedDate, viewMode);

    String getEmptyMessage() {
      switch (viewMode) {
        case AgendaViewMode.day:
          return "No hay tareas para hoy";
        case AgendaViewMode.week:
          return "No hay tareas esta semana";
        case AgendaViewMode.month:
          return "No hay tareas este mes";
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
            child: items.isEmpty
              ? Center(child: Padding(padding: const EdgeInsets.all(20), child: Text(getEmptyMessage())))
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    if (item is AgendaHeader) {
                       return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            item.text,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: item.isMonthView ? Colors.blue : null,
                            ),
                          ),
                        );
                    } else if (item is AgendaTask) {
                      return TaskCard(
                          tarea: item.task,
                          onToggle: (_) => ref.read(tasksProvider.notifier).toggleTarea(item.task.id),
                        );
                    }
                    return const SizedBox.shrink();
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
