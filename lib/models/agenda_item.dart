import 'tarea.dart';

sealed class AgendaItem {}

class AgendaHeader extends AgendaItem {
  final String title;
  AgendaHeader(this.title);
}

class AgendaTaskItem extends AgendaItem {
  final Tarea task;
  AgendaTaskItem(this.task);
}

class AgendaEmpty extends AgendaItem {
  final String message;
  AgendaEmpty(this.message);
}
