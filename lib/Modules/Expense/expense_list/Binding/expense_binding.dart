import 'package:get/get.dart';
import 'package:octabees/Modules/Expense/expense_list/Controller/expense_controller.dart';

class ExpenseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ExpenseController(), fenix: true);
  }
}
