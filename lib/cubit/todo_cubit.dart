import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todomate/domain/entities/todo.dart';
import 'package:todomate/domain/usecases/add_todo.dart';
import 'package:todomate/domain/usecases/get_todos.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit({required this.getTodosUseCase, required this.addTodoUseCase})
    : super(TodoInitial());
  final GetTodosUseCase getTodosUseCase;
  final AddTodoUseCase addTodoUseCase;

  /// Fetch all todos from repository
  Future<void> fetchTodos() async {
    emit(TodoLoading());
    try {
      final todos = await getTodosUseCase();
      emit(TodosLoaded(todos: todos));
    } catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }

  /// Add a new todo
  Future<void> addTodo(Todo todo) async {
    emit(TodoLoading());
    try {
      await addTodoUseCase(todo);
      emit(TodoAdded());
      // Optionally fetch the updated list after adding
      await fetchTodos();
    } catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }
}
