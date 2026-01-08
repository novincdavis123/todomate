import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/presentation/controllers/controller.dart';

class AddtaskScreen extends StatelessWidget {
  AddtaskScreen({super.key});

  // GetX controller
  final TodoController controller = Get.put(TodoController());

  // Text controllers
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  // Reactive dates
  final Rxn<DateTime> startDate = Rxn<DateTime>();
  final Rxn<DateTime> endDate = Rxn<DateTime>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(appBar: _appbar(), body: _body(context)),
    );
  }

  // AppBar
  AppBar _appbar() {
    return AppBar(
      backgroundColor: AppColors.secondary,
      centerTitle: true,
      leading: RotatedBox(
        quarterTurns: 2,
        child: Image.asset(AppIcons.arrowLeft, color: AppColors.tertiary),
      ),
      title: const Text('Add task'),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.notifications_sharp),
        ),
      ],
    );
  }

  // Body
  SingleChildScrollView _body(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          const SizedBox(height: 15),
          // Project Name
          Container(
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(10),
            child: TextFormField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Project Name',
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 15),
          // Description
          Container(
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(10),
            child: TextFormField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                alignLabelWithHint: true,
                labelText: 'Description',
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 30),
          // Start Date
          Obx(
            () => InkWell(
              onTap: () => selectDate(context, startDate),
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Start Date', style: TextStyle(fontSize: 9)),
                        Text(
                          startDate.value != null
                              ? "${startDate.value!.day}-${startDate.value!.month}-${startDate.value!.year}"
                              : 'Select date',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          // End Date
          Obx(
            () => InkWell(
              onTap: () => selectDate(context, endDate),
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('End Date', style: TextStyle(fontSize: 9)),
                        Text(
                          endDate.value != null
                              ? "${endDate.value!.day}-${endDate.value!.month}-${endDate.value!.year}"
                              : 'Select date',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          // Add Project Button
          InkWell(
            onTap: () async {
              if (titleController.text.isEmpty ||
                  descriptionController.text.isEmpty) {
                Get.snackbar('Error', 'Please fill all fields');
                return;
              }

              await controller.addTodo(
                title: titleController.text,
                description: descriptionController.text,
                startDate: startDate.value,
                endDate: endDate.value,
              );

              Get.back(); // go back after adding
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColors.primary,
              ),
              child: const Center(
                child: Text(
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

// Updated selectDate to use Rxn<DateTime>
Future<void> selectDate(BuildContext context, Rxn<DateTime> targetDate) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: targetDate.value ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );

  if (pickedDate != null) {
    targetDate.value = pickedDate;
  }
}
