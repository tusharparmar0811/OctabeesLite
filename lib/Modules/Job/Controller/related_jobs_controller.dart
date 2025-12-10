import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;

import '../../../all_models.dart';

class RelatedJobController extends GetxController {
  RxBool showLoading = false.obs;
  var taskSearch = TaskSearch();
  var draw = 1;
  int start = 0;
  int totalRecords = 0;
  var actualId;
  RxList<TaskListModel> taskList = <TaskListModel>[].obs;

  @override
  Future<void> onReady() async {
    showLoading.value = true;
    var arguments = Get.arguments;
    if (arguments != null) {
      actualId = arguments[0] ?? '';
    }
    await GetTaskList();
    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    // update();
    _const.KIsLoading.value = false;
    Get.delete<RelatedJobController>();
    super.onDelete();
  }

  OnLazyLoad() async {
    if (start < totalRecords) {
      await GetTaskList();
    }
  }

  GetTaskList() async {
    try {
      String orderType = _const.kOrderType;
      if (orderType == 'Complaint') {
        orderType = 'Ticket';
      }

      _const.KIsLoading.value = true;
      // update();
      taskSearch.ReferenceId = _const.KBasicInfoId.value;
      taskSearch.PageType = orderType;
      // taskSearch.draw = draw.toString();
      taskSearch.length = _const.kLength;
      taskSearch.start = start;
      // taskSearch.Search = null.toString();

      var response = await APIRepository()
          .SaveData('Lead', 'GetTaskList', taskSearch.toJson());
      if (response != null) {
        start += _const.kLength;
        draw += 1;
        totalRecords = response['recordsFiltered'];
        var addToList = List<TaskListModel>.from(
            response['data'].map((x) => TaskListModel.fromJson(x)));

        _const.KIsLoading.value = false;

        addToList.removeWhere((element) => element.Id == actualId);

        taskList.addAll(addToList);
        update();
      }
    } catch (ex) {
      showLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
  }
}
