
import 'package:get/get.dart';
import '../Controller/view_job_controller.dart';

class JobViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<JobController>(JobController(),
    );
  }
}