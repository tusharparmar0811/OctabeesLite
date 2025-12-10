
import 'package:get/get.dart';
import 'package:octabees/Modules/Order/Controller/view_order_controller.dart';

class OrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<OrderController>(OrderController(),
    );
  }
}