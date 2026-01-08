import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/domain/entities/todo.dart';

class TododetailsScreen extends StatelessWidget {
  final Todo todo;

  const TododetailsScreen({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: _appBar(),
      body: _body(),
    );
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side: Todo details
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(todo.title), // dynamic title
                    Text(todo.description), // dynamic description
                    Row(
                      children: [
                        Icon(Icons.timer_outlined, color: AppColors.primary),
                        // Text(
                        //   ' ${todo.time ?? 'Not set'}', // dynamic time
                        //   style: TextStyle(color: AppColors.primary),
                        // ),
                      ],
                    ),
                  ],
                ),

                // Right side: Icon & status
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.lightPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(AppIcons.briefcase),
                    ),
                    SizedBox(height: 5),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.lightPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      // child: Text(
                      //   todo.isDone ? 'Done' : 'Pending', // dynamic status
                      //   style: TextStyle(color: AppColors.primary),
                      // ),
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
