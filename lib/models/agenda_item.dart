import 'tarea.dart';

sealed class AgendaItem {}

class HeaderItem extends AgendaItem {
  final String title;
  HeaderItem(this.title);
}

class TaskItem extends AgendaItem {
  final Tarea task;
  TaskItem(this.task);
}

class EmptyItem extends AgendaItem {
  final String message;
  EmptyItem(this.message);
}
