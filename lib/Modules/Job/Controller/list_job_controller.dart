import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/app_routes.dart';

class JobListController extends GetxController {
  var jobSearch = JobSearch().obs;

  RxBool hideStarTaskButton = false.obs;

  RxList<IDValuePair> assignToList = <IDValuePair>[].obs;
  RxList<DropdownList> taskCategoryList = <DropdownList>[].obs;

  RxList<JobList> jobList = <JobList>[].obs;
  RxList<TaskStatusViewModel> taskStatusViewModelList =
      <TaskStatusViewModel>[].obs;
  late APIRepository appServices;
  var draw = 1;
  int start = 0;
  int index = 0;
  int totalRecords = 0;
  var finalPosition;
  var address = ''.obs;
  RxBool showLoading = false.obs;
  var jobLists = JobList().obs;
  DateTime dateToday =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  DateTime nextday = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day + 1);
  Rx<TaskStatusViewModel> taskStatusViewModel = TaskStatusViewModel().obs;
  RxBool showStatus = true.obs;
  RxBool showFromDate = true.obs;
  RxBool showToDate = true.obs;

  @override
  void onInit() {
    appServices = APIRepository();
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;
    showLoading.value = true;
    getJobStatusData();
    getTaskUserList();
    categoryData('');
    await onTaskTabChange(1);
    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    //
    KIsLoading.value = false;
    Get.delete<JobListController>();
    super.onDelete();
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getJobList();
    }
  }

  search() async {
    start = 0;
    totalRecords = 0;
    jobList.clear();
    await getJobList();
    jobList.refresh();
  }

  clearSearch() async {
    draw = 1;
    start = 0;
    jobSearch.value.TaskCategoryId = null;
    jobSearch.value.UserId = null;
    jobList.clear();
    await getJobList();
    jobList.refresh();
  }

  onTaskTabChange(int index) async {
    try {
      TaskStatusViewModel? status;
      KIsLoading.value = true;
      start = 0;
      totalRecords = 0;
      jobSearch.value = JobSearch();
      jobList.clear();
      switch (index) {
        case 0:
          showFromDate.value = true;
          showToDate.value = true;
          showStatus.value = true;
          break;
        //case 0 for all's list
        case 1:
          //Today's List
          jobSearch.value.FromDate = dateToday;
          jobSearch.value.ToDate = dateToday;
          showFromDate.value = false;
          showToDate.value = false;
          showStatus.value = true;

          break;

        case 2:
          //Upcoming List
          jobSearch.value.FromDate = nextday;
          showFromDate.value = true;
          showToDate.value = true;
          showStatus.value = true;

          break;
        case 3: //Completed List'
          status = taskStatusViewModelList
              .firstWhereOrNull((element) => element.Name == 'Completed');
          showStatus.value = false;
          showFromDate.value = true;
          showToDate.value = true;

          break;
        case 4: //pending List
          status = taskStatusViewModelList
              .firstWhereOrNull((element) => element.Name == 'Pending');
          showStatus.value = false;
          showFromDate.value = true;
          showToDate.value = true;
          break;

        case 5: //reschedule List
          status = taskStatusViewModelList
              .firstWhereOrNull((element) => element.Name == 'Rescheduled');
          showStatus.value = false;
          showFromDate.value = true;
          showToDate.value = true;
          break;
      }
      if (status == null && [3, 4, 5].contains(index)) {
        showToastMessage('Status Not Found', Type: 2);
        KIsLoading.value = false;
        return;
      }
      jobSearch.value.Status = status?.Id.value;
      await getJobList(callback: (addToList) {
        jobList.clear();
        jobList.addAll(addToList);
        jobList.refresh();
        KIsLoading.value = false;
      });
    } catch (ex) {
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
    }
  }

  getTaskUserList() async {
    try {
      var response = await appServices.GetDetailsWithoutId(
          'Common', 'GetTaskUserList?Id=null&param_1=Job&param_2=null');
      if (response != null) {
        assignToList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (ex) {
      InsertLog(ex);
    }
    assignToList.refresh();
  }

  categoryData(orderType) async {
    try {
      var response = await appServices.GetDetailsWithoutId(
          'Lookup', 'CategoryData?Type=$orderType'); //type = order type
      if (response != null) {
        taskCategoryList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
    } catch (ex) {
      InsertLog(ex);
    }
    taskCategoryList.refresh();
  }

  getJobList({Function? callback}) async {
    try {
      KIsLoading.value = true;
      jobSearch.value.draw = draw.toString();
      jobSearch.value.length = kLength;
      jobSearch.value.start = start;
      jobSearch.value.IsFromMobileAPP = true;
      var response = await APIRepository().SaveData(
          'Job', 'GetJobList?userrole=$KUserRole', jobSearch.toJson());
      if (response != null) {
        start += kLength;
        draw += 1;
        totalRecords = response['recordsFiltered'];
        var addToList = List<JobList>.from(
            response['data'].map((x) => JobList.fromJson(x)));
        if (callback != null) {
          callback(addToList);
        } else {
          jobList.addAll(addToList);
        }
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    KIsLoading.value = false;
  }

  getJobStatusData() async {
    try {
      var response =
          await appServices.GetDetailsWithoutId('Job', 'GetJobStatusData');
      if (response != null) {
        taskStatusViewModelList.value = List<TaskStatusViewModel>.from(
            response.map((x) => TaskStatusViewModel.fromJson(x)));
      }
    } catch (ex) {
      InsertLog(ex);
    }
    taskStatusViewModelList.refresh();
  }

//for edit case Get.to name
  onListItemTap(id) async {
    KBasicInfoId.value = '';
    var map = {'Id': id};
    var response = await Get.toNamed(Routes.VIEW_JOB, arguments: map);
    KBasicInfoId.value = '';
    kShowAddMedia.value = true;
    kShowDeleteMedia.value = true;
    KJobId.value = '';
    kOrderType = '';
    kShowAddDocument.value = true;
    await search();
  }

  openSearchBottomCard(context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(5),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () async {
                      Navigator.pop(context);
                      jobSearch.value.FromDate =
                          showFromDate.value == true ? null : dateToday;
                      jobSearch.value.ToDate =
                          showToDate.value == true ? null : dateToday;
                      jobSearch.value.TaskCategoryId = null;
                      jobSearch.value.Status = showStatus.value == true
                          ? null
                          : jobSearch.value.Status;
                      jobSearch.value.UserId = null;
                      jobSearch.value.TaskCategoryId = null;
                      jobList.clear();
                      await clearSearch();
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //cancel
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      KIsLoading.value = true;
                      totalRecords = 0;
                      start = 0;
                      jobList.clear();
                      Get.back();
                      await getJobList();
                      KIsLoading.value = false;
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //done
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Obx(
                  () => Column(
                    children: [
                      CommonDropDown(
                        value: jobSearch.value.UserId,
                        label: 'Assign To',
                        dropDownElements: assignToList,
                        onChanged: (dynamic newSelectedValue) {
                          jobSearch.value.UserId = newSelectedValue.Id;
                        },
                      ),
                      CommonDateTimePicker(
                        isEnable: showFromDate.value,
                        label: 'From' ':',
                        time: false,
                        value: jobSearch.value.FromDate,
                        onChanged: (DateTime? newDate) {
                          jobSearch.value.FromDate = newDate;
                        },
                      ),
                      CommonDateTimePicker(
                        isEnable: showToDate.value,
                        label: 'To' ':',
                        time: false,
                        value: jobSearch.value.ToDate,
                        onChanged: (DateTime? newDate) {
                          jobSearch.value.ToDate = newDate;
                        },
                      ),
                      CommonDropDown(
                        label: 'Task Category',
                        value: jobSearch.value.TaskCategoryId,
                        dropDownElements: taskCategoryList,
                        onChanged: (dynamic newSelectedValue) {
                          jobSearch.value.TaskCategoryId = newSelectedValue.Id;
                        },
                      ),
                      CommonDropDown(
                        label: 'Status',
                        isEnable: showStatus.value,
                        dropDownElements: taskStatusViewModelList.value,
                        value: jobSearch.value.Status,
                        onChanged: (dynamic newSelectedValue) {
                          jobSearch.value.Status = newSelectedValue.Id;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      elevation: 5,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
}
