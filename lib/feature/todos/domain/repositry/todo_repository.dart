import 'package:todo_app/feature/todos/domain/entity/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<Todo> addTodo(String title);
  Future<void> updateTodo(Todo todo);
  Future<void> deleteTodo(int id);
}
