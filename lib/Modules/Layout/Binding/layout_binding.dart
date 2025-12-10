import 'package:get/get.dart';
import 'package:octabees/Modules/Layout/Controller/layout_controller.dart';

class LayoutBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LayoutController(), fenix: true);
  }
}
