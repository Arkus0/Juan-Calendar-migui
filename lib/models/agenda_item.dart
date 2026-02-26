import 'tarea.dart';

sealed class AgendaItem {}

class AgendaHeaderItem extends AgendaItem {
  final String title;
  AgendaHeaderItem(this.title);
}

class AgendaTaskItem extends AgendaItem {
  final Tarea tarea;
  AgendaTaskItem(this.tarea);
}

class AgendaEmptyItem extends AgendaItem {
  final String message;
  AgendaEmptyItem(this.message);
}
