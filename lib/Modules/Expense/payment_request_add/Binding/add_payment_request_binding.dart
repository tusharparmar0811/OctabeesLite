import 'package:get/get.dart';
import 'package:octabees/Modules/Expense/payment_request_add/Controller/add_payment_request_controller.dart';

class AddPaymentRequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddPaymentRequestController(), fenix: true);
  }
}
