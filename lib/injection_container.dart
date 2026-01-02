import 'package:get_it/get_it.dart';
import 'package:todo_app/feature/todos/data/data_source/todo_local_services.dart';
import 'package:todo_app/feature/todos/data/data_source/todo_remote_services.dart';
import 'package:todo_app/feature/todos/data/repositories/todo_repo_impl.dart';
import 'package:todo_app/feature/todos/domain/repositry/todo_repository.dart';
import 'package:todo_app/feature/todos/presentation/bloc/todo_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// -------------------------------
  /// BLoC
  /// -------------------------------
  sl.registerFactory(() => TodoBloc(sl()));

  /// -------------------------------
  /// Repository
  /// -------------------------------
  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(sl(), sl()),
  );

  /// -------------------------------
  /// Data Sources
  /// -------------------------------
  sl.registerLazySingleton(() => TodoRemoteDataSource());
  sl.registerLazySingleton(() => TodoLocalDataSource());
}
