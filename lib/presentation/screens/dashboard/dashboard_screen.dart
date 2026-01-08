import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/presentation/screens/addtask/addtask_screen.dart';
import 'package:todomate/presentation/screens/tododetails/tododetails_screen.dart';
import 'package:todomate/presentation/widgets/todotitle_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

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
  Column _body() {
    List icons = [
      AppIcons.briefcase,
      AppIcons.userOctagon,
      AppIcons.book1,
      AppIcons.book2,
    ];
    List items = [
      'Office Project',
      'Personal Project',
      'Daily Study',
      'Daily Study',
    ];
    List colors = [
      AppColors.lightPink,
      AppColors.lightPurple,
      AppColors.lightOrange,
      AppColors.lightYellow,
    ];
    List screens = [
      TododetailsScreen(),
      TododetailsScreen(),
      TododetailsScreen(),
      TododetailsScreen(),
    ];
    return Column(
      children: [
        SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Row(
            children: [
              Text('Task  To do   ', style: TextStyle(fontSize: 24)),
              CircleAvatar(radius: 15, child: Text('4')),
            ],
          ),
        ),
        ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 20),
          padding: EdgeInsets.all(20),
          shrinkWrap: true,
          itemCount: items.length,
          itemBuilder: (BuildContext context, int index) {
            return TodotitleCard(
              icon: icons[index],
              text: items[index],
              color: colors[index],
              screen: screens[index],
            );
          },
        ),
      ],
    );
  }

  // floating add button
  Padding _floatingButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddtaskScreen()));
        },
        child: Icon(Icons.add, color: AppColors.secondary),
      ),
    );
  }
}
