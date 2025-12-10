
import 'package:get/get.dart';
import 'package:octabees/Modules/Complaints/Controller/list_complaint_controller.dart';

class ComplaintListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ComplaintListController>(ComplaintListController(),);
  }
}