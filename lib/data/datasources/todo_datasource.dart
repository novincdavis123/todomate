import 'package:todomate/data/models/todo_model.dart';

abstract class TodoRemoteDataSource {
  /// Fetch all todos
  Future<List<TodoModel>> getTodos();

  /// Add a new todo
  Future<TodoModel> addTodo(TodoModel todo);
}
