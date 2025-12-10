
import 'package:get/get.dart';
import 'package:octabees/Modules/Order/Controller/list_order_controller.dart';

class OrderListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<OrderListController>(OrderListController(),
    );
  }
}