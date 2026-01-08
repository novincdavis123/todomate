import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todomate/data/models/todo_model.dart';
import 'package:uuid/uuid.dart';

class TodoController extends GetxController {
  final SupabaseClient client = Supabase.instance.client;

  // Reactive list of todos
  var todos = <TodoModel>[].obs;

  // Loading state
  var isLoading = false.obs;

  final _uuid = Uuid();

  @override
  void onInit() {
    super.onInit();
    fetchTodos();
  }

  /// Fetch all todos from Supabase
  Future<void> fetchTodos() async {
    try {
      isLoading.value = true;

      final response = await client.from('todos').select();

      // Map each row to TodoModel
      todos.value = (response as List)
          .map((e) => TodoModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching todos: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Add a new todo
  Future<void> addTodo({
    required String title,
    required String description,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final todo = TodoModel(
        id: _uuid.v4(),
        title: title,
        description: description,
        startDate: startDate,
        endDate: endDate,
        isCompleted: false,
      );

      final responseList = await client
          .from('todos')
          .insert(todo.toMap())
          .select();

      if (responseList.isNotEmpty) {
        todos.add(TodoModel.fromMap(responseList.first));
      }
    } catch (e) {
      print('Error adding todo: $e');
    }
  }

  /// Update an existing todo
  Future<void> updateTodo(TodoModel todo) async {
    try {
      final responseList = await client
          .from('todos')
          .update(todo.toMap())
          .eq('id', todo.id)
          .select();

      if (responseList.isNotEmpty) {
        final index = todos.indexWhere((t) => t.id == todo.id);
        if (index != -1) {
          todos[index] = TodoModel.fromMap(responseList.first);
          todos.refresh();
        }
      }
    } catch (e) {
      print('Error updating todo: $e');
    }
  }

  /// Get a todo by id
  TodoModel? getTodoById(String id) {
    return todos.firstWhereOrNull((t) => t.id == id);
  }
}
