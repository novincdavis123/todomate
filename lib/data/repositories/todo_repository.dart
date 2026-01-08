import 'package:todomate/domain/entities/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<Todo?> getTodoById(String id);
  Future<Todo> addTodo(Todo todo);
  Future<Todo> updateTodo(Todo todo);
}
