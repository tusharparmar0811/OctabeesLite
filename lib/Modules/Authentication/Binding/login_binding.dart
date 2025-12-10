import 'package:get/get.dart';
import 'package:octabees/Modules/Authentication/Controller/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LogInController(), fenix: true);
  }
}
