
import 'package:get/get.dart';
import 'package:octabees/Modules/Complaints/Controller/edit_complaint_controller.dart';

class EditComplaintBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<EditComplaintController>(EditComplaintController(),);
  }
}