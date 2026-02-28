import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/agenda_item.dart';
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
    final viewMode = ref.watch(agendaViewProvider);
    final agendaItems = ref.watch(agendaItemsProvider);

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
          // ⚡ Bolt Optimization: Virtualization
          // Replaced standard `ListView` with `ListView.builder` to enable virtualization.
          // This ensures that Flutter only builds and lays out the widgets
          // that are currently visible on screen, dramatically reducing memory usage
          // and layout time for large sets of data.
          Expanded(
            child: ListView.builder(
              itemCount: agendaItems.length,
              itemBuilder: (context, index) {
                final item = agendaItems[index];
                return switch (item) {
                  HeaderItem h => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        h.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: viewMode == AgendaViewMode.month ? Colors.blue : null,
                        ),
                      ),
                    ),
                  TaskItem t => TaskCard(
                      tarea: t.tarea,
                      onToggle: (_) => ref.read(tasksProvider.notifier).toggleTarea(t.tarea.id),
                    ),
                  EmptyItem e => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(e.message),
                      ),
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
