import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:todo_app/feature/todos/data/model/todo_model.dart';

class TodoRemoteDataSource {
  final client = http.Client();

  Future<List<TodoModel>> fetchTodos() async {
    final res = await client.get(
      Uri.parse('https://jsonplaceholder.typicode.com/todos'),
    );

    final List list = json.decode(res.body);
    return list.map((e) => TodoModel.fromJson(e)).toList();
  }

  Future<TodoModel> addTodo(String title) async {
    final res = await client.post(
      Uri.parse('https://jsonplaceholder.typicode.com/todos'),
      body: json.encode({'title': title, 'completed': false}),
      headers: {'Content-Type': 'application/json'},
    );

    return TodoModel.fromJson(json.decode(res.body));
  }

  Future<void> updateTodo(TodoModel todo) async {
    await client.patch(
      Uri.parse('https://jsonplaceholder.typicode.com/todos/${todo.id}'),
      body: json.encode(todo.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<void> deleteTodo(int id) async {
    await client.delete(
      Uri.parse('https://jsonplaceholder.typicode.com/todos/$id'),
    );
  }
}
