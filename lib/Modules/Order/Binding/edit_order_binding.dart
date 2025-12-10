import 'package:get/get.dart';
import 'package:octabees/Modules/Order/Controller/edit_order_controller.dart';

class EditOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<EditOrderController>(EditOrderController());
  }
}
