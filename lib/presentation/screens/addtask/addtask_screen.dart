import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/core/utils/date_picker.dart';

class AddtaskScreen extends StatelessWidget {
  const AddtaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        // backgroundColor: AppColors.secondary,
        appBar: _appbar(),
        body: _body(context),
      ),
    );
  }

  // appBar of the screen
  AppBar _appbar() {
    return AppBar(
      backgroundColor: AppColors.secondary,
      centerTitle: true,
      leading: RotatedBox(
        quarterTurns: 2,
        child: Image.asset(AppIcons.arrowLeft, color: AppColors.tertiary),
      ),
      title: Text('Add task'),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Icon(Icons.notifications_sharp),
        ),
      ],
    );
  }

  // body of the screen
  SingleChildScrollView _body(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.all(10),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'Project Name',

                border: InputBorder.none,
              ),
            ),
          ),
          SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.all(10),
            child: TextFormField(
              maxLines: 4,
              decoration: InputDecoration(
                alignLabelWithHint: true,
                labelText: 'Description',
                border: InputBorder.none,
              ),
            ),
          ),
          SizedBox(height: 30),
          InkWell(
            onTap: () => selectDate(context),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Start Date', style: TextStyle(fontSize: 9)),
                      Text('01 May, 2022', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),
          InkWell(
            onTap: () => selectDate(context),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('End Date', style: TextStyle(fontSize: 9)),
                      Text('01 May, 2022', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),
          InkWell(
            onTap: () {
              // Navigator.of(context).push(
              //   MaterialPageRoute(
              //     builder: (context) => DashboardScreen(),
              //   ),
              // );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColors.primary,
              ),
              child: Center(
                child: const Text(
                  'Add Project',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
