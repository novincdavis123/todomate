import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todomate/core/constants/supabase_constants.dart';
import 'package:todomate/cubit/todo_cubit.dart';
import 'package:todomate/data/datasources/todo_datasource_impl.dart';
import 'package:todomate/data/repositories/todo_repository_impl.dart';
import 'package:todomate/domain/usecases/add_todo.dart';
import 'package:todomate/domain/usecases/get_todos.dart';
import 'package:todomate/presentation/screens/dashboard/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // supabase initialisation
  await Supabase.initialize(
    url: SupabaseConstants.url,
    anonKey: SupabaseConstants.anonKey,
  );

  final supabaseClient = Supabase.instance.client;

  // Remote data source
  final todoRemoteDataSource = TodoRemoteDataSourceImpl(client: supabaseClient);

  // Repository
  final todoRepository = TodoRepositoryImpl(
    remoteDataSource: todoRemoteDataSource,
  );

  // Use cases
  final getTodosUseCase = GetTodosUseCase(repository: todoRepository);
  final addTodoUseCase = AddTodoUseCase(repository: todoRepository);

  runApp(
    // Provide repositories, use cases,
    // and TodoCubit globally to the app
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TodoRepositoryImpl>.value(value: todoRepository),
        RepositoryProvider<GetTodosUseCase>.value(value: getTodosUseCase),
        RepositoryProvider<AddTodoUseCase>.value(value: addTodoUseCase),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TodoCubit>(
            create: (context) => TodoCubit(
              getTodosUseCase: getTodosUseCase,
              addTodoUseCase: addTodoUseCase,
            ),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todomate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardScreen(),
    );
  }
}
