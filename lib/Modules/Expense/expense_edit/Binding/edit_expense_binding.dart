import 'package:get/get.dart';
import 'package:octabees/Modules/Expense/expense_edit/Controller/edit_expense_controller.dart';

class EditExpenseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditExpenseController(), fenix: true);
  }
}
