import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo-state.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo_bloc.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo_event.dart';

class TodoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (_, state) {
          if (state is TodoLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TodoLoaded) {
            return RefreshIndicator(
              onRefresh: () async => context.read<TodoBloc>().add(LoadTodos()),
              child: ListView.builder(
                itemCount: state.todos.length,
                itemBuilder: (_, i) {
                  final todo = state.todos[i];
                  return ListTile(
                    title: Text(todo.title),
                    leading: Checkbox(
                      value: todo.completed,
                      onChanged: (_) =>
                          context.read<TodoBloc>().add(ToggleTodo(todo)),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () =>
                          context.read<TodoBloc>().add(DeleteTodo(todo.id)),
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          _showAddTodoBottomSheet(context);
        },
      ),
    );
  }

  void _showAddTodoBottomSheet(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add New Task',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              /// TextField
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: 'Enter task title',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              /// Add Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  child: const Text('ADD'),
                  onPressed: () {
                    final title = controller.text.trim();

                    if (title.isEmpty) return;

                    context.read<TodoBloc>().add(AddTodo(title));
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
