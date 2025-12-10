import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Documents/View/documents_view.dart';
import 'package:octabees/Modules/Job/View/create_job_view.dart';
import 'package:octabees/Modules/Lead/View/view_lead_view.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';
import '../../Others/app.dart';

class JobController extends GetxController {
  List<AdditionalFieldGroupModel> additionalFieldGroupModel =
      <AdditionalFieldGroupModel>[].obs;
  final DateTime createTaskTime =
      DateTime.now().subtract(const Duration(days: 5));
  final GlobalKey<FormBuilderState> rescheduleTaskKey =
      GlobalKey<FormBuilderState>();

  RxList<TaskListModel> taskList = <TaskListModel>[].obs;

  var leadFormsViewModel = <LeadFormsViewModel>[].obs;

  RxList<ViewAdditinalFieldDetails> viewAdditionalFieldDetails =
      <ViewAdditinalFieldDetails>[].obs;
  var taskLists = TaskListModel().obs;
  RxBool showLoading = false.obs;
  final String formattedDate = DateFormat.yMMMMEEEEd().format(DateTime.now());

  DateFormat dateFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
  Rx<TaskListModel> tasks = TaskListModel().obs;
  RxList<TaskCommentsViewModal> TCVM = <TaskCommentsViewModal>[].obs;
  RxList<TaskScheduleViewModal> TSVM = <TaskScheduleViewModal>[].obs;
  RxList<TaskStatusViewModel> statusList = <TaskStatusViewModel>[].obs;
  var finalPosition;
  var address = ''.obs;
  String long = '', lat = '';
  RxBool actionRights = false.obs;
  RxBool rescheduleFlag = false.obs;
  RxBool rescheduleRights = false.obs;
  RxBool relatedTaskRights = false.obs, hideShowTaskComplete = false.obs;

  RxDouble totalQuantity = 0.0.obs;
  var completedPercentage = 0.0.obs;
  RxDouble pendingQuantity = 0.0.obs;
  RxDouble completedQuantity = 0.0.obs;

  double currentProgress = 0.0;
  DateTime todayDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  String? remark = '';
  double? target = 0.0;

  bool createNewTaskWhileCompletingCurrentTask = false;

  ScheduleViewModal scheduleViewModal = ScheduleViewModal();

  late Storage localStorage;
  @override
  void onInit() {
    try {
      showLoading.value = true;
      var arguments = Get.arguments;
      if (arguments != null && arguments is Map) {
        KJobId.value = arguments['Id'];
      }
      if (kOrderType.isEmpty) {
        kOrderType = 'Task';
      }
      localStorage = Storage();
      // await GetTaskDetailsById();
      checkRights();
      // getTaskUserList();
      showLoading.value = false;
      super.onInit();
    } catch (e) {
      print(e);
    }
  }

  checkRights() {
    // TODO: Set Rights Here
    actionRights.value = (hasRole('Administrator') ||
        (hasRights('LEAD_JOBS', 'ACTION') && kOrderType == 'Lead') ||
        (hasRights('AMC_JOBS', 'ACTION') && kOrderType == 'AMC') ||
        (hasRights('JOB_DETAILS', 'ACTION') && kOrderType == 'Task') ||
        (hasRights('TENDER_JOBS', 'ACTION') && kOrderType == 'Tender') ||
        (hasRights('COMPAINT_JOBS', 'ACTION') && kOrderType == 'Complaint') ||
        (hasRights('COST_TASKS', 'ACTION') && kOrderType == 'Costing') ||
        (hasRights('QUO_JOBS', 'ACTION') && kOrderType == 'Quotation') ||
        (hasRights('CUSTNEW_JOBS', 'ACTION') &&
            kOrderType == 'CustomerOrderNew') ||
        (hasRights('INV_JOBS', 'ACTION') && kOrderType == 'Invoice') ||
        (hasRights('CUST_JOBS', 'ACTION') &&
            (kOrderType == 'CustomerOrder' || kOrderType == 'SubOrder')) ||
        (hasRights('PURC_JOBS', 'ACTION') && kOrderType == 'PurchaseOrder') ||
        (hasRights('BILL_JOBS', 'ACTION') && kOrderType == 'Bill') ||
        (hasRights('OMP_JOBS', 'ACTION') && kOrderType == 'OMProjects') ||
        (hasRights('CUSTOMER_TASKS', 'ACTION') && kOrderType == 'Customer'));
    mediaGalleryController.checkRights();
  }

  @override
  Future<void> onReady() async {
    await setValuesFromStorage();
    KIsLoading.value = true;
    showLoading.value = true;
    kShowAddDocument.value = false;
    kShowAddMedia.value = true;
    kShowAddDocument.value = false;
    kShowDeleteMedia.value = true;
    getJobStatusData();
    setValuesFromLocalStorage();
    await getTaskDetailsById();
    showLoading.value = false;
    KIsLoading.value = false;

    super.onReady();
  }

  void onDispose() {
    KisFromLead.value = false;
    super.dispose();
  }

  Future<void> setValuesFromStorage() async {
    String? cookiesStringValue =
        await localStorage.getItem('CreateNewTaskWhileCompletingCurrentTask');
    createNewTaskWhileCompletingCurrentTask = jsonDecode(
                cookiesStringValue != null && cookiesStringValue != ''
                    ? cookiesStringValue.toString()
                    : '{"InMobile":"false"}')['InMobile']
            .toLowerCase() !=
        'false';
  }

  getJobStatusData() async {
    showLoading.value = true;
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('Job', 'GetJobStatusData');
      if (response != null) {
        statusList.value = List<TaskStatusViewModel>.from(
            response.map((x) => TaskStatusViewModel.fromJson(x)));
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getTaskDetailsById() async {
    showLoading.value = true;
    try {
      APIRepository http = APIRepository();
      var JobId;
      if (!IsNullOrEmpty(KJobId.value)) {
        JobId = KJobId.value;
      } else {
        JobId = KBasicInfoId.value;
      }
      var response = await http.GetDetailsWithoutId(
          'Lead', 'GetTaskDetailsById?TaskId=$JobId');
      if (response != null) {
        tasks.value = TaskListModel.fromJson(response);
        if (tasks.value.ProcessStatusName != null) {
          getTaskScheduleById();
        }
        getTaskCommentHistoryById();
        KBasicInfoId.value = tasks.value.ReferenceId.isEmpty
            ? KJobId.string
            : (tasks.value.ReferenceId ?? '');
        kProductline = tasks.value.ProductLineId.value;

        kOrderType = tasks.value.PageType.isEmpty
            ? 'Task'
            : (tasks.value.PageType ?? '');
        if (tasks.value.StatusName == 'Completed') {
          kShowAddMedia.value = false;
          kShowDeleteMedia.value = false;
        } else {
          kShowAddMedia.value = true;
          kShowDeleteMedia.value = true;
        }
        await checkRights();
        await documentTabController.checkRights();
        await mediaGalleryController.checkRights();
        rescheduleRights.value = (actionRights.isTrue) &&
            ((tasks.value.AssignTo ?? '').toLowerCase() ==
                    KUserId.toLowerCase() ||
                (tasks.value.CreatedById ?? '') == KUserId.toLowerCase() ||
                hasRole('Administrator')) &&
            (tasks.value.StatusName != 'Rescheduled' &&
                tasks.value.StatusName != 'Completed' &&
                tasks.value.StatusName != 'Reassigned');

        relatedTaskRights.value = tasks.value.ReferenceId.hasValue;

        showLoading.value = false;
        update();
        // multiFloatingActionButton();
      }
    } catch (ex) {
      showToastMessage('Error in Fetching Data', Type: 2);
      KIsLoading.value = false;
      InsertLog(ex);
      Get.back();
    }
  }

  getTaskScheduleById() async {
    showLoading.value = true;
    try {
      TSVM.clear();
      APIRepository http = APIRepository();
      var response = await http.SaveData(
          'Order',
          'GetTaskScheduleById?OrderId=${tasks.value.ReferenceId}&ProcessStatusId=${tasks.value.ProcessStatusId}&UserId=$KUserId',
          null);
      if (response != null) {
        TSVM.value = List<TaskScheduleViewModal>.from(
          response.map((x) => TaskScheduleViewModal.fromJson(x)),
        );

        totalQuantity.value =
            TSVM.value.fold(0, (sum, item) => sum + (item.Target ?? 0.0));

        completedQuantity.value =
            TSVM.value.fold(0, (sum, item) => sum + (item.ActualTarget ?? 0));

        pendingQuantity.value = totalQuantity.value - completedQuantity.value;

        completedPercentage.value = (totalQuantity.value > 0)
            ? double.parse(
                ((completedQuantity.value / totalQuantity.value) * 100)
                    .toStringAsFixed(2))
            : 0.0;

        showLoading.value = false;
        update();
      }
    } catch (ex) {
      showToastMessage('Error in Fetching Data', Type: 2);
      KIsLoading.value = false;
      InsertLog(ex);
      Get.back();
    }
  }

  getScheduleDetailsByDate() async {
    showLoading.value = true;
    try {
      TaskScheduleViewModal? temp = TSVM
          .where((x) =>
              x.Date!.year == todayDate.year &&
              x.Date!.month == todayDate.month &&
              x.Date!.day == todayDate.day)
          .firstOrNull;
      if (temp != null) {
        target = temp.Target;
      } else {
        target = 0.0;
      }
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('Order',
          'GetScheduleDetailsByDate?referenceId=${tasks.value.ReferenceId}&processStatusId=${tasks.value.ProcessStatusId}&taskDate=$todayDate');
      if (response != null) {
        scheduleViewModal = ScheduleViewModal.fromJson(response);
        currentProgress = scheduleViewModal.ActualTarget ?? 0.0;
        remark = scheduleViewModal.Remark;
        update();
      }
      showLoading.value = false;
    } catch (ex) {
      showToastMessage('Error in Fetching Data', Type: 2);
      KIsLoading.value = false;
      InsertLog(ex);
      Get.back();
    }
  }

  saveScheduleDetail() async {
    showLoading.value = true;
    try {
      APIRepository http = APIRepository();
      var saveScheduleModel = ScheduleViewModal();
      saveScheduleModel.ReferenceId = tasks.value.ReferenceId;
      saveScheduleModel.ProcessStatusId = tasks.value.ProcessStatusId;
      saveScheduleModel.ActualTarget = currentProgress;
      saveScheduleModel.TaskDate = todayDate;
      saveScheduleModel.Remark = remark;
      saveScheduleModel.UserId = KUserId;
      saveScheduleModel.Target = target;
      var response = await http.SaveData(
          'Order', 'SaveScheduleDetailsByDate', saveScheduleModel);
      if (response != null) {
        if (response.toLowerCase().toString().contains('success') ){
          showToastMessage(response, Type: 1);
        await getTaskScheduleById();
        } else {
          showToastMessage(response, Type: 2);
        }
        await getTaskDetailsById();
        showLoading.value = false;
        update();
      }
    } catch (ex) {
      showToastMessage('Error in Saving Data', Type: 2);
      KIsLoading.value = false;
      InsertLog(ex);
      Get.back();
    }
  }

  getTaskCommentHistoryById() async {
    showLoading.value = true;
    try {
      TCVM.clear();
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId(
          'Lead', 'GetTaskCommentsHistoryById?Id=${KJobId.value}');
      if (response != null) {
        TCVM.value = List<TaskCommentsViewModal>.from(
          response.map((x) => TaskCommentsViewModal.fromJson(x)),
        );
        showLoading.value = false;
        update();
      }
    } catch (ex) {
      showToastMessage('Error in Fetching Data', Type: 2);
      KIsLoading.value = false;
      InsertLog(ex);
      Get.back();
    }
  }

  createTask(int index) async {
    KIsLoading.value = true;
    try {
      APIRepository http = APIRepository();
      tasks.value.IsFromMobileAPP = true;
      tasks.value.AssignToList?.clear();
      tasks.value.AssignToList ??= <String>[];
      tasks.value.AssignToList?.add(tasks.value.AssignTo ?? '');
      for (var element in statusList) {
        {
          if (index == 0) {
            if ((element.Name ?? '').toLowerCase().replaceAll(' ', '') ==
                'pending') {
              tasks.value.Status = element.Id;
              tasks.value.StatusName = element.Name;
              tasks.value.Comments = 'Task Created From Mobile App';
              break;
            }
          } else if (index == 1) {
            if (element.Name == 'InProgress') {
              tasks.value.Status = element.Id;
              tasks.value.StatusName = element.Name;
              tasks.value.Comments = 'Task Started From Mobile App';
              break;
            }
          } else if (index == 2) {
            if (element.Name == 'Completed') {
              tasks.value.Status = element.Id;
              tasks.value.StatusName = element.Name;
              tasks.value.Comments = 'Task Completed From Mobile App';
              break;
            }
          }
        }
      }
      // tasks.value.StartDate = DateTime.now();// commemnted as

      var response = await http.SaveData(
          'Lead', 'CreateTask?userrole=$KUserRole', tasks.toJson());
      if (response != null) {
        if (index == 1) {
          showToastMessage(Type: 1, 'Task Started Successfully');
          await saveCheckInDetails(0);
        } else if (index == 2) {
          showToastMessage(Type: 1, 'Task Completed Successfully');
          await saveCheckInDetails(1);

          // afterCompleteJob();
        }
        if (index != 0) {
          await getTaskDetailsById();
        }
        update();
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  // ,ReferenceId
  onFormTap(id, taskId) async {
    //Id is survey Id , CategoryId is TaskID in api call
    bool isTaskCompleted = false;
    if (tasks.value.StatusName == 'Completed') {
      isTaskCompleted = true;
    }
    var map = {
      'surveyId': id,
      'taskId': taskId,
      'referenceId': tasks.value.ReferenceId,
      'isTaskCompleted': isTaskCompleted,
    };

    await Get.toNamed(Routes.SURVEY_FORM, arguments: map);
    KIsLoading.value = true;
    await getTaskDetailsById();
    KIsLoading.value = false;
  }

  saveCheckInDetails(type) async {
    try {
      // await getLocation();
      var location = await getLocation();
      if (location != null) {
        KIsLoading.value = true;
        var response = await APIRepository().SaveData(
            'Lead',
            'SaveCheckInDetails?TaskId=${KJobId.value}&CheckedLocation=${location.address}&Type=$type&UserId=$KUserId&Latitude=${location.latitude}&Longitude=${location.longitude}',
            null);

        if (type == 0) {
          tasks.value.CheckIn = DateTime.now();
          tasks.value.CheckInLocation = address.value;
          if (finalPosition != null) {
            tasks.value.CheckinLatitude = finalPosition.latitude;
            tasks.value.CheckinLongitude = finalPosition.longitude;
          } else {
            return;
          }
        }
        if (type == 1) {
          tasks.value.CheckOut = DateTime.now();
          tasks.value.CheckOutLocation = address.value;
          if (finalPosition != null) {
            tasks.value.CheckoutLatitude = finalPosition.latitude;
            tasks.value.CheckoutLongitude = finalPosition.longitude;
          } else {
            return;
          }
        }
        if (response != null) {
          KIsLoading.value = false;
          update();
        }
      }
    } catch (ex) {
      KIsLoading.value = false;
      update();
      rethrow;
    }
  }

  onTapReschedule() async {
    showLoading.value = true;
    var response = await Get.toNamed(Routes.CREATE_TASK, arguments: [
      'reschedule',
      tasks.value,
    ]);
    KIsLoading.value = true;
    await getTaskDetailsById();
    showLoading.value = false;
    KIsLoading.value = false;
    tasks.refresh();
    controller.update();
  }

  ontapRelatedJob(refId, type, id) async {
    await Get.toNamed(Routes.Related_Job, arguments: [id]);
    tasks.refresh();
    controller.update();
  }

//FAB
  multiFloatingActionButton() {
    return Obx(() {
      return SpeedDial(
        visible: showLoading.value != true,
        animatedIcon: AnimatedIcons.menu_close,
        children: [
          SpeedDialChild(
              visible: rescheduleRights.value &&
                  (kIsDisableFields.isFalse || hasRole('Administrator')),
              label: 'Reschedule Task',
              child: const Icon(Icons.calendar_month_sharp),
              onTap: () async {
                if (rescheduleRights.value) {
                  await onTapReschedule(
                      // tasks.value.Id
                      );
                } else {
                  showToastMessage(
                      'Reschedule Task is not applicable to this task',
                      Type: 3);
                }
              }),
          SpeedDialChild(
              visible: relatedTaskRights.value,
              label: 'Related Task',
              child: const Icon(Icons.notes_sharp),
              onTap: () async {
                if (relatedTaskRights.value) {
                  await ontapRelatedJob(
                      KBasicInfoId.value, tasks.value.PageType, tasks.value.Id);
                } else {
                  showToastMessage(
                      'Related Task is not applicable to this task',
                      Type: 3);
                }
              }),
        ],
      );
    });
  }

  setValuesFromLocalStorage() async {
    String stringCookiesValue =
        await localStorage.getItem('HideShowTaskComplete');
    if (stringCookiesValue != '' &&
        stringCookiesValue.toLowerCase().replaceAll(' ', '') == 'true') {
      hideShowTaskComplete.value = true;
    }
  }

  onListItemTap(id) async {
    KBasicInfoId.value = '';
    await Get.toNamed(Routes.VIEW_LEAD, arguments: [id]);
    KBasicInfoId.value = id;
  }
}
