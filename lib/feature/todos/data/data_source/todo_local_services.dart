import 'package:hive/hive.dart';
import 'package:todo_app/feature/todos/data/model/todo_model.dart';

class TodoLocalDataSource {
  final box = Hive.box('todos');

  List<TodoModel> getTodos() {
    return box.values.map((e) => TodoModel.fromJson(e)).toList();
  }

  void cacheTodos(List<TodoModel> todos) {
    box.clear();
    for (var todo in todos) {
      box.put(todo.id, todo.toJson());
    }
  }
}
