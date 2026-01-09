import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/cubit/addtask_cubit.dart';
import 'package:todomate/cubit/addtask_state.dart';
import 'package:todomate/domain/entities/todo.dart';
import 'package:todomate/domain/usecases/add_todo.dart';
import 'package:uuid/uuid.dart';

class AddTaskScreen extends StatelessWidget {
  AddTaskScreen({super.key});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final _uuid = const Uuid();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AddTaskCubit>(
      create: (context) =>
          AddTaskCubit(addTodoUseCase: context.read<AddTodoUseCase>()),
      child: BlocListener<AddTaskCubit, AddTaskState>(
        listener: (context, state) {
          if (state is AddTaskSuccess) {
            // Close screen on success
            Navigator.of(context).pop();
          } else if (state is AddTaskError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(appBar: _appBar(), body: _body(context)),
        ),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      backgroundColor: AppColors.secondary,
      centerTitle: true,
      leading: RotatedBox(
        quarterTurns: 2,
        child: Image.asset(AppIcons.arrowLeft, color: AppColors.tertiary),
      ),
      title: const Text('Add Task'),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.notifications_sharp),
        ),
      ],
    );
  }

  Widget _body(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      child: Column(
        children: [
          _inputField('Project Name', controller: titleController),
          const SizedBox(height: 15),
          _inputField(
            'Description',
            controller: descriptionController,
            maxLines: 4,
          ),
          const SizedBox(height: 30),
          // Start Date
          _datePickerField(
            context,
            'Start Date',
            onDateSelected: (date) =>
                context.read<AddTaskCubit>().updateStartDate(date),
            selectedDate: context.select(
              (AddTaskCubit cubit) => cubit.state.startDate,
            ),
          ),
          const SizedBox(height: 30),
          // End Date
          _datePickerField(
            context,
            'End Date',
            onDateSelected: (date) =>
                context.read<AddTaskCubit>().updateEndDate(date),
            selectedDate: context.select(
              (AddTaskCubit cubit) => cubit.state.endDate,
            ),
          ),
          const SizedBox(height: 30),
          // Add Project Button
          BlocBuilder<AddTaskCubit, AddTaskState>(
            builder: (context, state) {
              return InkWell(
                onTap: state is AddTaskLoading
                    ? null
                    : () {
                        if (titleController.text.isEmpty ||
                            descriptionController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please fill all fields'),
                            ),
                          );
                          return;
                        }

                        final todo = Todo(
                          id: _uuid.v4(),
                          title: titleController.text,
                          description: descriptionController.text,
                          startDate: context
                              .read<AddTaskCubit>()
                              .state
                              .startDate,
                          endDate: context.read<AddTaskCubit>().state.endDate,
                        );

                        context.read<AddTaskCubit>().addTodo(todo);
                      },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: AppColors.primary,
                  ),
                  child: Center(
                    child: state is AddTaskLoading
                        ? SizedBox(
                            height: 10,
                            width: 10,
                            child: const CircularProgressIndicator(
                              color: AppColors.secondary,
                            ),
                          )
                        : const Text(
                            'Add Project',
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _inputField(
    String label, {
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(10),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label, border: InputBorder.none),
      ),
    );
  }

  Widget _datePickerField(
    BuildContext context,
    String label, {
    required DateTime? selectedDate,
    required ValueChanged<DateTime> onDateSelected,
  }) {
    return InkWell(
      onTap: () async {
        final pickedDate = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (pickedDate != null) onDateSelected(pickedDate);
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedDate != null
                  ? '${selectedDate.day}-${selectedDate.month}-${selectedDate.year}'
                  : 'Select date',
              style: const TextStyle(fontSize: 14),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}
