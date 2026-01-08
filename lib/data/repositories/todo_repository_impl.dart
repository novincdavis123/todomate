import 'package:todomate/data/datasources/todo_datasource.dart';
import 'package:todomate/data/models/todo_model.dart';
import 'package:todomate/data/repositories/todo_repository.dart';
import 'package:todomate/domain/entities/todo.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;

  TodoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Todo>> getTodos() async {
    try {
      final List<TodoModel> todos = await remoteDataSource.getTodos();
      return todos;
    } catch (e) {
      throw Exception('Failed to fetch todos: $e');
    }
  }

  @override
  Future<Todo?> getTodoById(String id) async {
    try {
      final TodoModel? todo = await remoteDataSource.getTodoById(id);
      return todo;
    } catch (e) {
      throw Exception('Failed to fetch todo detail: $e');
    }
  }

  @override
  Future<Todo> addTodo(Todo todo) async {
    try {
      final TodoModel todoModel = TodoModel(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        isCompleted: todo.isCompleted,
        startDate: todo.startDate,
        endDate: todo.endDate,
      );
      final result = await remoteDataSource.addTodo(todoModel);
      return result;
    } catch (e) {
      throw Exception('Failed to add todo: $e');
    }
  }

  @override
  Future<Todo> updateTodo(Todo todo) async {
    try {
      final TodoModel todoModel = TodoModel(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        isCompleted: todo.isCompleted,
        startDate: todo.startDate,
        endDate: todo.endDate,
      );
      final result = await remoteDataSource.updateTodo(todoModel);
      return result;
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }
}
