import 'package:todomate/domain/entities/todo.dart';

/// Data Model for To-Do
class TodoModel extends Todo {
  TodoModel({
    required super.id,
    required super.title,
    required super.description,
    super.isCompleted = false,
    super.startDate,
    super.endDate,
  });

  /// Create a TodoModel from a Map (from Supabase)
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      isCompleted: map['isCompleted'] as bool? ?? false,
      startDate: map['startDate'] != null
          ? DateTime.parse(map['startDate'] as String)
          : null,
      endDate: map['endDate'] != null
          ? DateTime.parse(map['endDate'] as String)
          : null,
    );
  }

  /// Convert a TodoModel to a Map (to store in Supabase)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
    };
  }
}
