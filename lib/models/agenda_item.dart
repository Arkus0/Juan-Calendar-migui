import '../models/tarea.dart';

sealed class AgendaItem {
  const AgendaItem();
}

class HeaderItem extends AgendaItem {
  final String title;

  const HeaderItem(this.title);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HeaderItem && other.title == title;
  }

  @override
  int get hashCode => title.hashCode;
}

class TaskItem extends AgendaItem {
  final Tarea tarea;

  const TaskItem(this.tarea);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskItem && other.tarea == tarea;
  }

  @override
  int get hashCode => tarea.hashCode;
}

class EmptyItem extends AgendaItem {
  final String message;

  const EmptyItem(this.message);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EmptyItem && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
