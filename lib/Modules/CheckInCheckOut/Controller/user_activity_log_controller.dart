import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

import '../../../Modules/Others/app.dart';
import '../../../all_models.dart';
import '../../CommonModules/View/popup_project_view.dart';

class UserActivityLogController extends GetxController {
  Rx<userActivityLog> userActivityData = userActivityLog().obs;
  RxList<TaskStatusDropDownModel> taskStatusDropDownModel =
      <TaskStatusDropDownModel>[].obs;
  RxBool showLoading = false.obs;
  RxString ProjectName = ''.obs;

  @override
  void onInit() async {
    showLoading.value = true;
    await GetTaskStatusData();
    showLoading.value = false;
    super.onInit();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<UserActivityLogController>();
    super.onDelete();
  }

  GetTaskStatusData() async {
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('Job', 'GetTaskStatusData');
      var result = List<TaskStatusDropDownModel>.from(
          response.map((x) => TaskStatusDropDownModel.fromJson(x)));
      for (var element in result) {
        element.Id = element.TaskStatusId;
      }
      taskStatusDropDownModel.value = result;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  ShowProjectPopup() async {
    showLoading.value = true;
    try {
      var jsonValue = await Get.to(() => ProjectPopUpView(),
          arguments: ['', 'CustomerOrder']);
      if (jsonValue != null) {
        var returnedValues = OrderNoList.fromJson(jsonValue);
        userActivityData.value.ReferenceId = returnedValues.Id;
        ProjectName.value = returnedValues.SearchCompanyName.toString();
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      showLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
  }
}
