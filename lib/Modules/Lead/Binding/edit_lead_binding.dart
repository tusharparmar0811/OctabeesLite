import 'package:get/get.dart';
import 'package:octabees/Modules/Lead/Controller/edit_lead_controller.dart';

class EditLeadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditLeadController(), fenix: true);
  }
}
