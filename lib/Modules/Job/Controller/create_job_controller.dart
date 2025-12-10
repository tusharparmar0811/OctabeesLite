import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/common_services.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/common.dart';
import '../../Others/extension.dart';
import 'view_job_controller.dart';

class CreateJobController extends GetxController {
  RxBool showLoading = false.obs;
  RxList<TaskStatusViewModel> taskStatusViewModelList =
      <TaskStatusViewModel>[].obs;
  RxList<IDValuePair> assignToList = <IDValuePair>[].obs;
  RxList<DropdownList> dropdownList = <DropdownList>[].obs;
  RxList<DropdownList> taskPriorityList = <DropdownList>[].obs;
  Rx<TaskStatusViewModel> taskStatusViewModel = TaskStatusViewModel().obs;
  var tasks = Task().obs;
  var oldTaksValue = TaskListModel().obs;
  var rescheduleId;
  RxBool valueFirst = false.obs;
  final DateTime createTaskTime =
      DateTime.now().subtract(const Duration(days: 5));
  RxString duration = ''.obs;
  final GlobalKey<FormBuilderState> jobFormKey = GlobalKey<FormBuilderState>();
  var assignToLists = IDValuePair().obs;
  var dropdownLists = DropdownList().obs;
  var taskStatusViewModels = TaskStatusViewModel().obs;
  RxList<DropdownList> durationDropdown = <DropdownList>[].obs;
  RxBool rescheduleFlag = false.obs;
  RxBool createNewTaskWhileCompletingCurrentTaskFlag = false.obs;
  List<String>? initValue;
  RxString referenceId = ''.obs;
  RxString type = ''.obs;
  var saveRights = false.obs;
  String screenCode = '';
  late APIRepository appServices;
  @override
  void onInit() {
    appServices = APIRepository();
    // List of arguments sequence
    // 0 = type (for which type of taks is (reschedule or reassignee))
    // 1 = Task Module only for reschedule
    if (Get.arguments != null) {
      List arguments = Get.arguments as List;
      type.value = arguments.isNotEmpty ? arguments[0].toString() : '';
      if (type.value == 'reschedule') {
        rescheduleFlag.value = true;
        oldTaksValue.value = arguments.length > 1 ? arguments[1] : null;
      } else if (type.value == 'createNewTaskWhileCompletingCurrentTask') {
        createNewTaskWhileCompletingCurrentTaskFlag.value = true;
      }
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;
    showLoading.value = true;
    try {
      tasks.value.TaskTime = (1.00).toDouble();
      checkRight();
      await getJobStatusData();
      await getTaskUserList();
      if (rescheduleFlag.isTrue) {
        await rescheduledTaskAssing();
      } else {
        tasks.value.AssignToList?.clear();
        tasks.value.StartDate = DateTime.now().add(const Duration(hours: 1));
      }
      var pendingList = taskStatusViewModelList.where((element) =>
          element.Name!.toLowerCase().replaceAll(' ', '') ==
          'pending'.toLowerCase().replaceAll(' ', ''));
      if (pendingList.isNotEmpty) {
        tasks.value.Status = pendingList.first.Id;
        tasks.value.StatusName = pendingList.first.Name;
      }
      await categoryData();
      await priorityData();
      if (tasks.value.TeamId == null && tasks.value.Id != null) {
        initValue = [tasks.value.AssignTo ?? ''];
        tasks.value.AssignToList = [];
        for (var item in tasks.value.AssignToList ?? <String>[]) {
          initValue.value.add(item);
        }
      }

      if (tasks.value.TeamId != null && rescheduleFlag.isTrue) {
        initValue = tasks.value.AssignToList ?? [];
      }

      if (tasks.value.Id.isEmpty && rescheduleFlag.isFalse) {
        var exists =
            assignToList.firstWhereOrNull((element) => element.Id == KUserId);
        if (exists != null) {
          initValue = [KUserId];
        }
      }
      for (var user in initValue.value) {
        tasks.value.AssignToList ??= [];
        tasks.value.AssignToList.value
            .addIf(!tasks.value.AssignToList.value.contains(user), user);
      }
    } catch (e) {
      Get.back();
      showToastMessage('Error While Fetching Data');
    }
    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    type.value = '';
    oldTaksValue.value = TaskListModel();
    rescheduleFlag.value = false;
    KIsLoading.value = false;
    KisFromLead.value = false;
    Get.delete<CreateJobController>();
    super.onDelete();
  }

  createTask() async {
    KIsLoading.value = true;
    try {
      tasks.value.IsFromMobileAPP = true;
      tasks.value.TenantId = KTenantId;
      tasks.value.IsTeam;
      if (tasks.value.AssignToList == null) {
        tasks.value.AssignToList = [];
        tasks.value.AssignToList?.add(tasks.value.AssignTo ?? '');
      }
      /* Code comment Start === Ticket T/24-25/2385 */
      if (kOrderType != 'Task') {
        tasks.value.ReferenceId = KBasicInfoId.value;
      }
      /* Code comment End === Ticket T/24-25/2385 */

      // tasks.value.ReferenceId = KBasicInfoId.value;

      log('CreateTask : ${tasks.toJson()}');
      var response = await appServices.SaveData(
          'Lead', 'CreateTask?userrole=$KUserRole', tasks.toJson());
      if (response != null) {
        tasks.value.Id = response['Id'];
        log(response['Id']);
        log(oldTaksValue.value.Id ?? '');
        // tasks.value = Task.fromJson(response);
        update();

        if (rescheduleFlag.isTrue) {
          var reschedule = taskStatusViewModelList.value.firstWhere((element) =>
              element.Name!.toLowerCase().replaceAll(' ', '') ==
              'rescheduled'.toLowerCase().replaceAll(' ', ''));
          oldTaksValue.value.Status = reschedule.Id;
          oldTaksValue.value.StatusName = reschedule.Name;
          if (oldTaksValue.value.AssignToList == null) {
            oldTaksValue.value.AssignToList = [];
            oldTaksValue.value.AssignToList
                ?.add(oldTaksValue.value.AssignTo ?? '');
          }

          // if (oldTaksValue.value.AssignToList != null ||
          //     oldTaksValue.value.AssignTo != null) {
          //   oldTaksValue.value.AssignToList
          //       ?.add(oldTaksValue.value.AssignTo ?? '');
          // }
          oldTaksValue.value.IsFromMobileAPP = true;
          var response = await appServices.SaveData(
              'Lead', 'CreateTask?userrole=$KUserRole', oldTaksValue.toJson());
          var task = Task.fromJson(response);
        } else if (createNewTaskWhileCompletingCurrentTaskFlag.isTrue) {
          late JobController _jobController = Get.put(JobController());
          await _jobController.createTask(2);
        }
        TaskListModel taskModelList = TaskListModel.fromJson(tasks.toJson());
        taskModelList.TaskCategory = dropdownList
                .firstWhereOrNull((s) => s.Id == tasks.value.TaskCategoryId)
                ?.Name ??
            '';
        addTaskEventToCalander(taskModelList);
      }
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      update();
      InsertLog(ex);
      rethrow;
    }
  }

  getJobStatusData() async {
    showLoading.value = true;
    try {
      var response =
          await appServices.GetDetailsWithoutId('Job', 'GetJobStatusData');
      if (response != null) {
        taskStatusViewModelList.value = List<TaskStatusViewModel>.from(
            response.map((x) => TaskStatusViewModel.fromJson(x)));
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  getTaskUserList() async {
    showLoading.value = true;
    try {
      dynamic response;
      if (kOrderType == 'Task') {
        response = await appServices.GetDetailsWithoutId(
            'Common', "GetTaskUserList?Id=&param_1='Job'&param_2=");
      } else if (kOrderType == 'Customer' || kOrderType == 'AMC') {
        response = await appServices.GetDetailsWithoutId('Common',
            'GetTaskUserList?Id=&param_1=$kOrderType&param_2=$kProductline');
      } else {
        response = await appServices.GetDetailsByThreeParam(
            'Common',
            'GetUsersByProductLineId',
            kProductline,
            kOrderType,
            KBasicInfoId.string);
      }

      if (response != null) {
        assignToList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  categoryData() async {
    showLoading.value = true;
    var orderType = kOrderType;
    if (orderType == 'Complaint') {
      orderType = 'Ticket';
    } else if (orderType == 'Task') {
      orderType = '';
    }
    try {
      var response = await appServices.GetDetailsWithoutId(
          'Lookup', 'CategoryData?Type=' '$orderType'); //type = order type
      if (response != null) {
        dropdownList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  priorityData() async {
    showLoading.value = true;
    try {
      var response = await appServices.GetDetailsWithoutId('Lookup',
          'GetLookupDataWithParentId?param_1=TaskPriority'); //type = order type
      if (response != null) {
        taskPriorityList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  setRights() {
    /* set Order wise screencode over here && Right code can be in any case (lower/caps) */
    // TODO: Set Rights Here
    if (kOrderType == 'Task') {
      screenCode = 'JOB_DETAILS';
    } else if (kOrderType == 'Lead') {
      screenCode = 'LEAD_JOBS';
    } else if (kOrderType == 'AMC') {
      screenCode = 'AMC_JOBS';
    } else if (kOrderType == 'Task') {
      screenCode = 'JOB_DETAILS';
    } else if (kOrderType == 'Tender') {
      screenCode = 'TENDER_JOBS';
    } else if (kOrderType == 'Complaint') {
      screenCode = 'COMPAINT_JOBS';
    } else if (kOrderType == 'Costing') {
      screenCode = 'COST_TASKS';
    } else if (kOrderType == 'Quotation') {
      screenCode = 'QUO_JOBS';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_JOBS';
    } else if (kOrderType == 'Invoice') {
      screenCode = 'INV_JOBS';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'SubOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'PurchaseOrder') {
      screenCode = 'PURC_JOBS';
    } else if (kOrderType == 'Bill') {
      screenCode = 'BILL_JOBS';
    } else if (kOrderType == 'OMProjects') {
      screenCode = 'OMP_JOBS';
    } else if (kOrderType == 'Customer') {
      screenCode = 'CUSTOMER_TASKS';
    }
  }

  checkRight() async {
    await setRights();
    String rightCode = 'ADD';
    if (screenCode == 'COST_TASKS') {
      rightCode = 'EDIT';
    }
    saveRights.value =
        (hasRights(screenCode, rightCode) || hasRole('Administrator')) &&
            isModuleVisible(screenCode);
  }

  rescheduledTaskAssing() async {
    var response = await appServices.GetDetailsByFourParam(
      'Lead',
      'RescheduledTaskAssing',
      oldTaksValue.value.Id,
      'Rescheduled',
      null,
      null,
    );
    if (response != null) {
      tasks.value = Task.fromJson(response);
      tasks.value.Id = '';
    }
  }
}
