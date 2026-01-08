import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todomate/data/datasources/todo_datasource.dart';
import 'package:todomate/data/models/todo_model.dart';

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final SupabaseClient client;
  final String tableName = 'todos';

  TodoRemoteDataSourceImpl({required this.client});

  /// Fetch all todos
  @override
  Future<List<TodoModel>> getTodos() async {
    try {
      final data = await client.from(tableName).select() as List<dynamic>;

      return data
          .map((e) => TodoModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching todos: $e');
    }
  }

  /// Fetch a single todo by ID
  @override
  Future<TodoModel?> getTodoById(String id) async {
    try {
      final data = await client
          .from(tableName)
          .select()
          .eq('id', id)
          .maybeSingle();

      if (data == null) return null;

      return TodoModel.fromMap(data);
    } catch (e) {
      throw Exception('Error fetching todo by ID: $e');
    }
  }

  /// Add a new todo
  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    try {
      // Insert the todo and select the inserted row
      final response = await client
          .from('todos')
          .insert(todo.toMap())
          .select()
          .single(); // Returns PostgrestResponse<Map<String, dynamic>>

      // In v1+, errors throw automatically, so no need for response.error

      return TodoModel.fromMap(response); // response itself is the data
    } catch (e) {
      throw Exception('Error adding todo: $e');
    }
  }

  /// Update an existing todo
  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    try {
      final data = await client
          .from(tableName)
          .update(todo.toMap())
          .eq('id', todo.id)
          .select()
          .single();

      return TodoModel.fromMap(data);
    } catch (e) {
      throw Exception('Error updating todo: $e');
    }
  }
}
