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

    final agendaItems = buildAgendaItems(viewMode, selectedDate, tasks);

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
                      child: Text(_getEmptyMessage(viewMode)),
                    ),
                  )
                : ListView.builder(
                    itemCount: agendaItems.length,
                    itemBuilder: (context, index) {
                      final item = agendaItems[index];
                      return switch (item) {
                        AgendaHeader(title: final t, isMonthView: final isMonth) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(t,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isMonth ? Colors.blue : null,
                                )),
                          ),
                        AgendaTaskItem(tarea: final t) => TaskCard(
                            tarea: t,
                            onToggle: (_) =>
                                ref.read(tasksProvider.notifier).toggleTarea(t.id),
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

  String _getEmptyMessage(AgendaViewMode viewMode) {
    switch (viewMode) {
      case AgendaViewMode.day:
        return "No hay tareas para hoy";
      case AgendaViewMode.week:
        return "No hay tareas esta semana";
      case AgendaViewMode.month:
        return "No hay tareas este mes";
    }
  }
}
