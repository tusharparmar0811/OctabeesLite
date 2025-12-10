import 'package:get/get.dart';
import 'package:octabees/Modules/DPR/Controller/list_dpr_controller.dart';

class DPRListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DRPListController>(
      DRPListController(),
    );
  }
}
