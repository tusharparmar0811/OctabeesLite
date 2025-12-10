
import 'package:get/get.dart';
import '../Controller/create_job_controller.dart';

class CreateJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CreateJobController>(CreateJobController(),
    );
  }
}