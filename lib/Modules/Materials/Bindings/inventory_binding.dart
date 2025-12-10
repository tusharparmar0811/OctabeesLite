import 'package:get/get.dart';

import '../Controller/inventory_controller.dart';

class InventoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InventoryController(), fenix: true);
  }
}
