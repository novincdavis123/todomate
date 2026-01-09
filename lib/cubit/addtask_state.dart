import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
abstract class AddTaskState extends Equatable {
  const AddTaskState({
    this.title = '',
    this.description = '',
    this.startDate,
    this.endDate,
  });
  final String title;
  final String description;
  final DateTime? startDate;
  final DateTime? endDate;

  @override
  List<Object?> get props => [title, description, startDate, endDate];
}

/// Initial state
class AddTaskInitial extends AddTaskState {
  const AddTaskInitial() : super();
}

/// Loading state while adding todo
class AddTaskLoading extends AddTaskState {
  const AddTaskLoading({
    super.title,
    super.description,
    super.startDate,
    super.endDate,
  });
}

/// Success state after adding todo
class AddTaskSuccess extends AddTaskState {
  const AddTaskSuccess({
    super.title,
    super.description,
    super.startDate,
    super.endDate,
  });
}

/// Error state
class AddTaskError extends AddTaskState {
  final String message;

  const AddTaskError(
    this.message, {
    super.title,
    super.description,
    super.startDate,
    super.endDate,
  });

  @override
  List<Object?> get props => [message, title, description, startDate, endDate];
}

/// State when updating title/description/dates
class AddTaskUpdated extends AddTaskState {
  const AddTaskUpdated({
    required super.title,
    required super.description,
    super.startDate,
    super.endDate,
  });
}
