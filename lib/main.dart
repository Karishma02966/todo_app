import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app/feature/auth/presentation/login_screen.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo_bloc.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo_event.dart';

import 'injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('todos');

  // Initialize dependency injection
  await init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoBloc>(create: (_) => sl<TodoBloc>()..add(LoadTodos())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Todo App',
        theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
        home: const LoginPage(),
      ),
    );
  }
}
