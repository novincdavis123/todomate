import 'package:todomate/data/models/todo_model.dart';

abstract class TodoRemoteDataSource {
  /// Fetch all todos
  Future<List<TodoModel>> getTodos();

  /// Fetch single todo by ID
  Future<TodoModel?> getTodoById(String id);

  /// Add a new todo
  Future<TodoModel> addTodo(TodoModel todo);

  /// Update a todo (e.g., mark as done)
  Future<TodoModel> updateTodo(TodoModel todo);
}
