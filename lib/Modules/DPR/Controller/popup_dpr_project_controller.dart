import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

import '../../../all_models.dart';

class DPRProjectPopupController extends GetxController {
  RxBool clearQuickSearch = false.obs;
  // var orderNo = ''.obs;
  var orderNoSearch = OrderNoSearch().obs;
  RxList<ProjectList> projectList = <ProjectList>[].obs;
  int start = 0;

  int totalRecords = 0;
  int draw = 0;
  // @override
  // void onInit() async {
  // orderNo = Get.arguments ?? '';
  // await SearchOrderNo();
  //   super.onInit();
  // }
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
    projectList.clear();
    await SearchOrderNo(callback: (output) {
      projectList.clear();
      projectList.addAll(output);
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
    projectList.clear();
    start = 0;
    totalRecords = 0;
    await SearchOrderNo();
    update();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<DPRProjectPopupController>();
    super.onDelete();
  }

  SearchOrderNo({Function? callback}) async {
    try {
      KIsLoading.value = true;
      APIRepository http = APIRepository();
      orderNoSearch.value.BranchId = KBranchId;
      orderNoSearch.value.UserId = KUserId.toLowerCase();
      orderNoSearch.value.start = start;
      orderNoSearch.value.length = kLength;
      orderNoSearch.value.draw = draw.toString();

      orderNoSearch.value.OrderType =
          'CustomerOrder,SubOrder,CustomerOrderNew,Lead,SubProject,AMC,Complaints';
      // orderNoSearch.value.OrderNo = orderNo.string;
      var response =
          await http.SaveData('Order', 'SearchOrderNo', orderNoSearch.toJson());
      if (response != null) {
        start += kLength;
        draw += 1;
        var output = List<ProjectList>.from(
            response['data'].map((x) => ProjectList.fromJson(x)));
        totalRecords = response['recordsFiltered'];
        if (callback != null) {
          callback(output);
        } else {
          projectList.addAll(output);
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
