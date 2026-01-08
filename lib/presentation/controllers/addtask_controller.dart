import 'package:get/get.dart';

class AddTaskController extends GetxController {
  var startDate = Rxn<DateTime>(); // nullable reactive
  var endDate = Rxn<DateTime>();
}
