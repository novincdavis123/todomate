import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/cubit/addtask_cubit.dart';
import 'package:todomate/cubit/todo_cubit.dart';
import 'package:todomate/cubit/todo_state.dart';
import 'package:todomate/presentation/screens/addtask/addtask_screen.dart';
import 'package:todomate/presentation/screens/tododetails/tododetails_screen.dart';
import 'package:todomate/presentation/widgets/todotitle_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch todos when screen opens
    context.read<TodoCubit>().fetchTodos();

    return Scaffold(
      appBar: _appBar(),
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          if (state is TodoLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TodoError) {
            return Center(child: Text('Error: ${state.message}'));
          } else if (state is TodosLoaded) {
            final todos = state.todos;

            if (todos.isEmpty) {
              return const Center(child: Text('No tasks yet'));
            }

            final icons = [
              AppIcons.briefcase,
              AppIcons.userOctagon,
              AppIcons.book1,
              AppIcons.book2,
            ];
            final colors = [
              AppColors.lightPink,
              AppColors.lightPurple,
              AppColors.lightOrange,
              AppColors.lightYellow,
            ];

            return Column(
              children: [
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Row(
                    children: [
                      const Text(
                        'Task  To do   ',
                        style: TextStyle(fontSize: 24),
                      ),
                      CircleAvatar(
                        radius: 15,
                        child: Text(todos.length.toString()),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20),
                    shrinkWrap: true,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 20),
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      final icon = icons[index % icons.length];
                      final color = colors[index % colors.length];

                      return TodotitleCard(
                        icon: icon,
                        text: todo.title,
                        color: color,
                        screen: TododetailsScreen(todo: todo),
                      );
                    },
                  ),
                ),
              ],
            );
          } else {
            // default fallback
            return const SizedBox.shrink();
          }
        },
      ),
      floatingActionButton: _floatingButton(context),
    );
  }

  AppBar _appBar() {
    return AppBar(
      backgroundColor: AppColors.secondary,
      surfaceTintColor: AppColors.secondary,
      leadingWidth: 100,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: CachedNetworkImage(
            imageUrl:
                'https://images.unsplash.com/photo-1602424158241-3f69eec96df2?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
            fit: BoxFit.cover,
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
              ),
            ),
            placeholder: (context, url) => Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ),
      ),
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text('Hello'), Text('Livia Vaccaro')],
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.notifications_sharp),
        ),
      ],
    );
  }

  Padding _floatingButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.of(context)
              .push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (context) => AddTaskCubit(
                      addTodoUseCase: context.read(), // pass AddTodoUseCase
                    ),
                    child: AddTaskScreen(),
                  ),
                ),
              )
              .then((_) {
                // Refresh todos after returning from AddTaskScreen
                if (context.mounted) {
                  context.read<TodoCubit>().fetchTodos();
                }
              });
        },
        child: const Icon(Icons.add, color: AppColors.secondary),
      ),
    );
  }
}
