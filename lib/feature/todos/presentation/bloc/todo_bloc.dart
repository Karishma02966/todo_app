import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/feature/todos/domain/entity/todo.dart';
import 'package:todo_app/feature/todos/domain/repositry/todo_repository.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo-state.dart';
import 'todo_event.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;

  TodoBloc(this.repository) : super(TodoLoading()) {
    on<LoadTodos>((_, emit) async {
      emit(TodoLoading());
      final todos = await repository.getTodos();
      emit(TodoLoaded(todos));
    });

    on<AddTodo>((event, emit) async {
      if (state is TodoLoaded) {
        final currentTodos = List.of((state as TodoLoaded).todos);

        final newTodo = await repository.addTodo(event.title);

        emit(TodoLoaded([newTodo, ...currentTodos]));
      }
    });

    on<ToggleTodo>((event, emit) async {
      if (state is TodoLoaded) {
        final todos = (state as TodoLoaded).todos.map((todo) {
          if (todo.id == event.todo.id) {
            return Todo(
              id: todo.id,
              title: todo.title,
              completed: !todo.completed,
            );
          }
          return todo;
        }).toList();

        emit(TodoLoaded(todos));

        try {
          await repository.updateTodo(
            Todo(
              id: event.todo.id,
              title: event.todo.title,
              completed: !event.todo.completed,
            ),
          );
        } catch (_) {}
      }
    });

    on<DeleteTodo>((event, emit) async {
      if (state is TodoLoaded) {
        final currentTodos = List.of((state as TodoLoaded).todos);

        currentTodos.removeWhere((todo) => todo.id == event.id);
        emit(TodoLoaded(currentTodos));

        try {
          await repository.deleteTodo(event.id);
        } catch (_) {}
      }
    });
  }
}
