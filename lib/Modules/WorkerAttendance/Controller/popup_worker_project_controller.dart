import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

import '../../../all_models.dart';

class WorkerProjectPopupController extends GetxController {
  
  late APIRepository appServices;
  RxBool clearQuickSearch = false.obs;
  // var orderNo = ''.obs;
  var orderNoSearch = OrderNoSearch().obs;
  RxList<WorkerProjectsList> workerProjectList = <WorkerProjectsList>[].obs;
  int start = 0;

  int totalRecords = 0;
  int draw = 0;
  @override
  void onInit() async {
    appServices = APIRepository();
  // orderNo = Get.arguments ?? '';
  // await SearchOrderNo();
    super.onInit();
  }
  @override
  void onReady() async {
    KIsLoading.value = true;
    // orderNo = Get.arguments ?? '';
    await SearchOrderNo();
    KIsLoading.value = false;
    super.onReady();
  }

  search() async {
    start = 0;
    totalRecords = 0;
    workerProjectList.clear();
    await SearchOrderNo(callback: (output) {
      workerProjectList.clear();
      workerProjectList.addAll(output);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await SearchOrderNo();
    }
  }

  clearSearch() async {
    // orderNo.value = '';
    orderNoSearch.value = OrderNoSearch();
    clearQuickSearch.value = false;
    workerProjectList.clear();
    start = 0;
    totalRecords = 0;
    await SearchOrderNo();
    update();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<WorkerProjectPopupController>();
    super.onDelete();
  }

  SearchOrderNo({Function? callback}) async {
    try {
      KIsLoading.value = true;
      orderNoSearch.value.BranchId = KBranchId;
      orderNoSearch.value.UserId = KUserId.toLowerCase();
      orderNoSearch.value.start = start;
      orderNoSearch.value.length = kLength;
      orderNoSearch.value.draw = draw.toString();

      orderNoSearch.value.OrderType =
          'CustomerOrder,SubOrder,CustomerOrderNew,Lead,SubProject,AMC,Complaints';

          var response = await appServices.GetDetailsWithoutId('WorkerProfile',
          'GetProjectDetailsBasedOnUsers?SupervisorId=$KUserId&UserRole=$KUserRole&BranchId=$KBranchId'); //type = order type
      if (response != null) {
        start += kLength;
        draw += 1;
        var output = List<WorkerProjectsList>.from(
            response.map((x) => WorkerProjectsList.fromJson(x)));
        if (callback != null) {
          callback(output);
        } else {
          workerProjectList.addAll(output);
        }
      }
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
  }
}
