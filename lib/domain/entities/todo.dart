class Todo {
  final String id;
  final String title;
  final String description;
  bool isCompleted;
  final DateTime? startDate;
  final DateTime? endDate;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    this.startDate,
    this.endDate,
  });

  /// Copy with method for immutability & updating fields
  Todo copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }
}
