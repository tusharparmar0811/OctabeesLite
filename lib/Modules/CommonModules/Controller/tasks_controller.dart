import 'package:get/get.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/app_constants.dart';
import '../../Others/app_routes.dart';
import '../../Others/common.dart';

class TasksController extends GetxController {
  int taskStart = 0;
  int taskTotalRecords = 0;
  var taskList = <TaskListModel>[].obs;
  var taskSearch = TaskSearch();
  int taskDraw = 0;
  late APIRepository appService;
  String orderType = '';
  bool viewRight = false;
  String screenCode = '';

  int start = 0;
  int totalRecords = 0;
  int draw = 0;

  RxList<IDValuePair> getWBSActivityNameByProjectList = <IDValuePair>[].obs;

  RxList<String> myStringList = RxList();

  @override
  void onInit() {
    appService = APIRepository();
    setRights();
    checkRight();
    super.onInit();
  }

  search() async {
    taskStart = 0;
    taskTotalRecords = 0;
    await getTaskList(
      callback: (listofTask) {
        taskList.clear();
        taskList.addAll(listofTask);
        taskList.refresh();
        update();
      },
    );
  }

  setRights() {
    /* set Order wise screencode over here && Right code can be in any case (lower/caps) */
    // TODO: Set Rights Here
    orderType = kOrderType;
    if (kOrderType == 'Lead') {
      screenCode = 'LEAD_JOBS';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'Quotation') {
      screenCode = 'QUO_JOBS';
    } else if (kOrderType == 'Complaint') {
      orderType = 'Ticket';
      screenCode = 'COMPAINT_JOBS';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_JOBS';
    } else if (kOrderType == 'SubOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'Customer') {
      screenCode = 'CUSTOMER_TASKS';
    } else if (kOrderType == 'PurchaseOrder') {
      screenCode = 'PURC_JOBS';
    }
  }

  checkRight() {
    viewRight = ((hasRights(screenCode, 'VIEW') || hasRole('Administrator')) &&
        isModuleVisible(screenCode));
  }

  refreshTaskList() async {
    taskStart = 0;
    taskTotalRecords = 0;
    getWBSActivityNameByProject();
    await getTaskList(
      callback: (listofTask) {
        taskList.clear();
        taskList.addAll(listofTask);
        taskList.refresh();
        update();
      },
    );
  }

  onTaskLazyLoad() async {
    if (taskStart < taskTotalRecords) {
      await getTaskList();
    }
  }

  getTaskList({Function? callback}) async {
    try {
      KIsLoading.value = true;
      update();
      taskSearch.start = taskStart;
      taskSearch.length = kLength;
      taskSearch.ReferenceId = KBasicInfoId.value;
      taskSearch.PageType = orderType;
      taskSearch.draw = taskDraw.toString();
      if (IsNullOrEmpty(taskSearch.Search)) {
        taskSearch.Search = null;
      }

      var response =
          await appService.SaveData('Lead', 'GetTaskList', taskSearch.toJson());
      var aboutToAddList = List<TaskListModel>.from(
          response['data'].map((x) => TaskListModel.fromJson(x)));

      // Order by JobDate (ascending order) T/24-25/3894
      aboutToAddList.sort((a, b) => a.JobDate!.compareTo(b.JobDate!));

      taskTotalRecords = response['recordsFiltered'] ?? 0;

      taskStart += kLength;
      if (callback != null) {
        callback(aboutToAddList);
      } else {
        taskList.addAll(aboutToAddList);
      }
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
    }
  }

  getWBSActivityNameByProject() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'Common', 'GetWBSActivityNameByProject?Id=${KBasicInfoId.value}');
      if (response != null) {
        RxList<GetWBSActivityNameByProject>
            getWBSActivityNameByProjectListTemp =
            <GetWBSActivityNameByProject>[].obs;

        getWBSActivityNameByProjectListTemp.value =
            List<GetWBSActivityNameByProject>.from(
                response.map((x) => GetWBSActivityNameByProject.fromJson(x)));

        // Map GetWBSActivityNameByProject to IDValuePair
        getWBSActivityNameByProjectList = getWBSActivityNameByProjectListTemp
            .map((activity) {
              return IDValuePair()
                ..Id = activity.OrderProcessId
                ..Name = activity.ProcessName;
            })
            .toList()
            .obs;
      }
    } catch (e) {
      InsertLog(e);
    }
    getWBSActivityNameByProjectList.refresh();
  }

  onItemTap(TaskListModel item) async {
    var basicinfoId = KBasicInfoId.string;
    var orderType = kOrderType;
    var productLine = kProductline;
    var map = {'Id': item.Id};
    await Get.toNamed(Routes.VIEW_JOB, arguments: map);
    await refreshTaskList();
    KJobId.value = '';
    KBasicInfoId.value = basicinfoId;
    kOrderType = orderType;
    kProductline = productLine;
    kShowAddDocument.value = true;
    mediaGalleryController.checkRights();
    update();
  }
}
