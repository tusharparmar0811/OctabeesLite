
import 'package:get/get.dart';

import '../Controller/survey_form_controller.dart';

class SurveryFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SurveyFormController>(SurveyFormController(),
    );
  }
}