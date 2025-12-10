import 'package:get/get.dart';
import 'package:octabees/Modules/Lead/Controller/view_lead_controller.dart';

class LeadViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LeadViewController(), fenix: true);
  }
}
