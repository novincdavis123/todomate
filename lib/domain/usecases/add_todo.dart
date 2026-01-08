import 'package:todomate/data/repositories/todo_repository.dart';
import 'package:todomate/domain/entities/todo.dart';

class AddTodoUseCase {
  final TodoRepository repository;

  AddTodoUseCase({required this.repository});

  /// Execute the usecase
  Future<Todo> call(Todo todo) async {
    // You can add extra business logic here if needed
    return await repository.addTodo(todo);
  }
}
