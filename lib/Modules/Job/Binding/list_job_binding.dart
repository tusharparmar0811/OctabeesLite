
import 'package:get/get.dart';
import 'package:octabees/Modules/Job/Controller/list_job_controller.dart';

class JobListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<JobListController>(JobListController(),
    );
  }
}