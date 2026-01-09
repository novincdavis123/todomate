import 'package:equatable/equatable.dart';
import 'package:todomate/domain/entities/todo.dart';

/// Base state
abstract class TodoState extends Equatable {
  const TodoState();

  @override
  List<Object?> get props => [];
}

/// Initial state when nothing has happened yet
class TodoInitial extends TodoState {}

/// Loading state for both fetching and adding todos
class TodoLoading extends TodoState {}

/// State when todos are successfully loaded
class TodosLoaded extends TodoState {
  final List<Todo> todos;

  const TodosLoaded({required this.todos});

  @override
  List<Object?> get props => [todos];
}

/// State when a todo has been successfully added
class TodoAdded extends TodoState {}

/// State when an error occurs
class TodoError extends TodoState {
  final String message;

  const TodoError({required this.message});

  @override
  List<Object?> get props => [message];
}
