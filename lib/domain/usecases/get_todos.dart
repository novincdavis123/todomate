import 'package:todomate/data/repositories/todo_repository.dart';
import 'package:todomate/domain/entities/todo.dart';

class GetTodosUseCase {
  final TodoRepository repository;

  GetTodosUseCase({required this.repository});

  /// Execute the usecase
  Future<List<Todo>> call() async {
    // You can add extra business logic here if needed
    return await repository.getTodos();
  }
}
