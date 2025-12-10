import 'package:get/get.dart';
import 'package:octabees/Modules/Lead/Controller/list_lead_controller.dart';

class LeadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LeadListingController(), fenix: true);
  }
}
