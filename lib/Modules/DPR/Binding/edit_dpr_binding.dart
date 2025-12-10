
import 'package:get/get.dart';
import 'package:octabees/Modules/DPR/Controller/edit_dpr_controller.dart';

class EditDPRBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<EditDPRController>(EditDPRController(),
    );
  }
}