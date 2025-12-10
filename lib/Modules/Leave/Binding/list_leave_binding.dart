import 'package:get/get.dart';

import '../Controller/list_leave_controller.dart';

class LeaveBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LeaveListingController(), fenix: true);
  }
}
