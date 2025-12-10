import 'package:get/get.dart';
import 'package:octabees/Modules/Job/Controller/related_jobs_controller.dart';

class RelatedJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<RelatedJobController>(
      RelatedJobController(),
    );
  }
}
