import 'package:todomate/data/repositories/todo_repository.dart';
import 'package:todomate/domain/entities/todo.dart';

class GetTodosUseCase {
  GetTodosUseCase({required this.repository});
  final TodoRepository repository;

  /// Execute the usecase
  Future<List<Todo>> call() async {
    return await repository.getTodos();
  }
}
