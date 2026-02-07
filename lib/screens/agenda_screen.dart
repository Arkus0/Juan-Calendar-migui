import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';
import '../widgets/task_card.dart';
import 'agenda_logic.dart';
import 'task_form_screen.dart';

class AgendaScreen extends ConsumerWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final tasks = ref.watch(tasksProvider);
    final viewMode = ref.watch(agendaViewProvider);

    final items = buildAgendaItems(tasks, selectedDate, viewMode);

    Widget buildList() {
      if (items.isEmpty) {
        String message = "No hay tareas para hoy";
        if (viewMode == AgendaViewMode.week) message = "No hay tareas esta semana";
        if (viewMode == AgendaViewMode.month) message = "No hay tareas este mes";

        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(message),
          ),
        );
      }

      return ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          if (item is AgendaHeader) {
            final isMonthView = viewMode == AgendaViewMode.month;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                item.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isMonthView ? Colors.blue : null,
                ),
              ),
            );
          } else if (item is AgendaTaskItem) {
            return TaskCard(
              tarea: item.tarea,
              onToggle: (_) => ref.read(tasksProvider.notifier).toggleTarea(item.tarea.id),
            );
          }
          return const SizedBox.shrink();
        },
      );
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
            child: buildList(),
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
