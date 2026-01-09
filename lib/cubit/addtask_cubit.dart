import 'package:bloc/bloc.dart';
import 'package:todomate/domain/entities/todo.dart';
import 'package:todomate/domain/usecases/add_todo.dart';
import 'addtask_state.dart';

class AddTaskCubit extends Cubit<AddTaskState> {
  AddTaskCubit({required this.addTodoUseCase}) : super(const AddTaskInitial());
  final AddTodoUseCase addTodoUseCase;

  // Update title
  void updateTitle(String title) {
    emit(
      AddTaskUpdated(
        title: title,
        description: state.description,
        startDate: state.startDate,
        endDate: state.endDate,
      ),
    );
  }

  // Update description
  void updateDescription(String description) {
    emit(
      AddTaskUpdated(
        title: state.title,
        description: description,
        startDate: state.startDate,
        endDate: state.endDate,
      ),
    );
  }

  // Update start date
  void updateStartDate(DateTime date) {
    emit(
      AddTaskUpdated(
        title: state.title,
        description: state.description,
        startDate: date,
        endDate: state.endDate,
      ),
    );
  }

  // Update end date
  void updateEndDate(DateTime date) {
    emit(
      AddTaskUpdated(
        title: state.title,
        description: state.description,
        startDate: state.startDate,
        endDate: date,
      ),
    );
  }

  // Add todo
  Future<void> addTodo(Todo todo) async {
    emit(
      AddTaskLoading(
        title: state.title,
        description: state.description,
        startDate: state.startDate,
        endDate: state.endDate,
      ),
    );

    try {
      await addTodoUseCase.call(todo);
      emit(
        AddTaskSuccess(
          title: state.title,
          description: state.description,
          startDate: state.startDate,
          endDate: state.endDate,
        ),
      );
    } catch (e) {
      emit(
        AddTaskError(
          e.toString(),
          title: state.title,
          description: state.description,
          startDate: state.startDate,
          endDate: state.endDate,
        ),
      );
    }
  }
}
