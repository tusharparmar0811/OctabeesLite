
import 'package:get/get.dart';
import 'package:octabees/Modules/Regularization/Controller/edit_regularization_controller.dart';

class EditRegularizationBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<EditRegularizationController>(EditRegularizationController(),
    );
  }
}