import 'package:todomate/data/repositories/todo_repository.dart';
import 'package:todomate/domain/entities/todo.dart';

class UpdateTodo {
  final TodoRepository repository;

  UpdateTodo(this.repository);

  Future<Todo> call(Todo todo) async {
    return await repository.updateTodo(todo);
  }
}
