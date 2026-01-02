import 'package:todo_app/feature/todos/data/data_source/todo_local_services.dart';
import 'package:todo_app/feature/todos/data/data_source/todo_remote_services.dart';
import 'package:todo_app/feature/todos/data/model/todo_model.dart';
import 'package:todo_app/feature/todos/domain/entity/todo.dart';
import 'package:todo_app/feature/todos/domain/repositry/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remote;
  final TodoLocalDataSource local;

  TodoRepositoryImpl(this.remote, this.local);

  @override
  Future<List<Todo>> getTodos() async {
    try {
      final todos = await remote.fetchTodos();
      local.cacheTodos(todos);
      return todos;
    } catch (_) {
      return local.getTodos();
    }
  }

  @override
  Future<Todo> addTodo(String title) async {
    return await remote.addTodo(title);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final todoModel = TodoModel.fromEntity(todo);
    await remote.updateTodo(todoModel);
  }

  @override
  Future<void> deleteTodo(int id) async {
    await remote.deleteTodo(id);
  }
}
