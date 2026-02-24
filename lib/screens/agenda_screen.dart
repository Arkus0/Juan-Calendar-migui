import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/agenda_item.dart';
import '../providers/agenda_provider.dart';
import '../providers/app_providers.dart';
import '../providers/data_providers.dart';
import '../widgets/task_card.dart';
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
            child: Text(
              "Fecha seleccionada: ${DateFormat('d/MM/yyyy').format(selectedDate)}",
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: agendaItems.length,
              itemBuilder: (context, index) {
                final item = agendaItems[index];
                switch (item) {
                  case HeaderItem(title: final title):
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: viewMode == AgendaViewMode.month ? Colors.blue : null,
                        ),
                      ),
                    );
                  case TaskItem(tarea: final t):
                    return TaskCard(
                      tarea: t,
                      onToggle: (_) => ref.read(tasksProvider.notifier).toggleTarea(t.id),
                    );
                  case EmptyItem(message: final msg):
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(msg),
                      ),
                    );
                }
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
