import 'tarea.dart';

/// Clase sellada para representar los elementos de la lista de la agenda.
/// Esto permite usar ListView.builder de manera eficiente y un manejo de tipos seguro.
sealed class AgendaItem {}

/// Encabezado de sección (ej. "Lunes, 12 Oct", "Semana del 10 Oct")
class AgendaHeader extends AgendaItem {
  final String title;
  AgendaHeader(this.title);
}

/// Item de tarea
class AgendaTaskItem extends AgendaItem {
  final Tarea tarea;
  AgendaTaskItem(this.tarea);
}

/// Item para mostrar cuando no hay tareas
class AgendaEmptyItem extends AgendaItem {
  final String message;
  AgendaEmptyItem(this.message);
}
