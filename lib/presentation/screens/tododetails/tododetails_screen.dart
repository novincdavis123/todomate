import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';

class TododetailsScreen extends StatelessWidget {
  const TododetailsScreen({super.key});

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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Office project'),
                    Text('Has to do some optimisation'),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined, color: AppColors.primary),
                        Text(
                          ' 10:00 AM',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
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
                      child: Text(
                        'Done',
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
