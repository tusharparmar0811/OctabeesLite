import 'package:get/get.dart';

import '../Controller/edit_leave_controller.dart';

class EditLeaveBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditLeaveController(), fenix: true);
  }
}
