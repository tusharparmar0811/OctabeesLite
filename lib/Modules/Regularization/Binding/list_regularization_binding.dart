import 'package:get/get.dart';
import 'package:octabees/Modules/Regularization/Controller/list_regularization_controller.dart';

class RegularizationListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<RegularizationListController>(
      RegularizationListController(),
    );
  }
}
