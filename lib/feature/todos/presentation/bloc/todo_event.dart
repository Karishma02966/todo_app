import 'package:todo_app/feature/todos/domain/entity/todo.dart';

abstract class TodoEvent {}

class LoadTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  AddTodo(this.title);
}

class ToggleTodo extends TodoEvent {
  final Todo todo;
  ToggleTodo(this.todo);
}

class DeleteTodo extends TodoEvent {
  final int id;
  DeleteTodo(this.id);
}
