import 'tarea.dart';

sealed class AgendaItem {
  const AgendaItem();
}

class HeaderItem extends AgendaItem {
  final String title;
  const HeaderItem(this.title);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HeaderItem && runtimeType == other.runtimeType && title == other.title;

  @override
  int get hashCode => title.hashCode;
}

class TaskItem extends AgendaItem {
  final Tarea task;
  const TaskItem(this.task);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskItem && runtimeType == other.runtimeType && task == other.task;

  @override
  int get hashCode => task.hashCode;
}

class EmptyItem extends AgendaItem {
  final String message;
  const EmptyItem(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmptyItem && runtimeType == other.runtimeType && message == other.message;

  @override
  int get hashCode => message.hashCode;
}
