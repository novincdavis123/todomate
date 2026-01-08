import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

Future<void> selectDate(BuildContext context, Rxn<DateTime> targetDate) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: targetDate.value ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );

  if (pickedDate != null) {
    targetDate.value = pickedDate; // update the reactive variable
    log("Selected date: ${targetDate.value}");
  }
}
