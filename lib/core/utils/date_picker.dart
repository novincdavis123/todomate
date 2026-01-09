import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';

// Reusable date picker field
Widget selectDate(
  BuildContext context,
  String label,
  DateTime? date,
  void Function(DateTime) onPicked,
) {
  return InkWell(
    onTap: () async {
      final pickedDate = await showDatePicker(
        context: context,
        initialDate: date ?? DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
      );
      if (pickedDate != null) {
        onPicked(pickedDate); // call Cubit method
      }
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
            date != null
                ? '${date.day}-${date.month}-${date.year}'
                : 'Select date',
            style: const TextStyle(fontSize: 14),
          ),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    ),
  );
}
