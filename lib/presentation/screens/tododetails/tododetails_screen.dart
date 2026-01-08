import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/domain/entities/todo.dart';

class TododetailsScreen extends StatelessWidget {
  final Todo todo;

  const TododetailsScreen({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _appBar(), body: _body());
  }

  // appBar of the screen
  AppBar _appBar() {
    return AppBar(
      backgroundColor: AppColors.secondary,
      centerTitle: true,
      leading: RotatedBox(
        quarterTurns: 2,
        child: Image.asset(AppIcons.arrowLeft, color: AppColors.tertiary),
      ),
      title: Text('Todo Detaills'),
    );
  }

  // body of the screen
  Column _body() {
    return Column(
      children: [
        SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side: Todo details
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(todo.title, style: TextStyle(fontSize: 14)),
                    Text(todo.description, style: TextStyle(fontSize: 11)),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined, color: AppColors.primary),
                        Text(
                          todo.endDate != null
                              ? '${todo.endDate!.day.toString().padLeft(2, '0')}-'
                                    '${todo.endDate!.month.toString().padLeft(2, '0')}-'
                                    '${todo.endDate!.year}'
                              : 'Not set',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),

                // Right side: Icon & status
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.lightPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(AppIcons.briefcase),
                    ),
                    SizedBox(height: 15),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.lightPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        todo.isCompleted ? 'Done' : 'Pending', // dynamic status
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
