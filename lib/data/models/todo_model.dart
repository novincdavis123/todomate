import 'package:todomate/domain/entities/todo.dart';

class TodoModel extends Todo {
  TodoModel({
    required super.id,
    required super.title,
    required super.description,
    super.isCompleted = false,
    super.startDate,
    super.endDate,
  });

  /// Create a TodoModel from Supabase Map
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      isCompleted: map['iscompleted'] as bool? ?? false,
      startDate: map['startdate'] != null
          ? DateTime.parse(map['startdate'] as String)
          : null,
      endDate: map['enddate'] != null
          ? DateTime.parse(map['enddate'] as String)
          : null,
    );
  }

  /// Convert TodoModel to Supabase Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iscompleted': isCompleted,
      'startdate': startDate?.toIso8601String(),
      'enddate': endDate?.toIso8601String(),
    };
  }
}
