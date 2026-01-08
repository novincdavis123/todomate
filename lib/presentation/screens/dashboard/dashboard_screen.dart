import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/presentation/controllers/controller.dart';
import 'package:todomate/presentation/screens/addtask/addtask_screen.dart';
import 'package:todomate/presentation/screens/tododetails/tododetails_screen.dart';
import 'package:todomate/presentation/widgets/todotitle_card.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  // Initialize the controller using GetX
  final TodoController controller = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: _appBar(),
      body: _body(),
      floatingActionButton: _floatingButton(context),
    );
  }

  // appBar
  AppBar _appBar() {
    return AppBar(
      backgroundColor: AppColors.secondary,
      leadingWidth: 100,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: CircleAvatar(radius: 20, backgroundColor: AppColors.primary),
      ),
      title: Column(children: [Text('Hello'), Text('Name')]),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Icon(Icons.notifications_sharp),
        ),
      ],
    );
  }

  // body of the screen
  Widget _body() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      // Prepare lists for icons, colors, and screens
      List icons = [
        AppIcons.briefcase,
        AppIcons.userOctagon,
        AppIcons.book1,
        AppIcons.book2,
      ];
      List colors = [
        AppColors.lightPink,
        AppColors.lightPurple,
        AppColors.lightOrange,
        AppColors.lightYellow,
      ];

      // If no todos, show empty state
      if (controller.todos.isEmpty) {
        return Center(child: Text('No tasks yet'));
      }

      return Column(
        children: [
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Text('Task  To do   ', style: TextStyle(fontSize: 24)),
                CircleAvatar(
                  radius: 15,
                  child: Text(controller.todos.length.toString()),
                ),
              ],
            ),
          ),
          ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: 20),
            padding: EdgeInsets.all(20),
            shrinkWrap: true,
            itemCount: controller.todos.length,
            itemBuilder: (BuildContext context, int index) {
              final todo = controller.todos[index];

              // Cycle icons and colors if there are more todos than predefined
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
        ],
      );
    });
  }

  // floating add button
  Padding _floatingButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => AddtaskScreen()))
              .then((_) {
                // Refresh todos after returning from AddTask
                controller.fetchTodos();
              });
        },
        child: Icon(Icons.add, color: AppColors.secondary),
      ),
    );
  }
}
