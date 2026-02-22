import 'tarea.dart';

sealed class AgendaItem {}

class AgendaHeader extends AgendaItem {
  final String title;
  AgendaHeader(this.title);
}

class AgendaTask extends AgendaItem {
  final Tarea task;
  AgendaTask(this.task);
}
