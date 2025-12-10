import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Authentication/View/login_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';
import '../../CommonModules/View/popup_project_view.dart';
import '../../CommonModules/Model/common_models.dart';
import '../../Others/app_routes.dart';

class QuickTaskController extends GetxController {
  List<UserList> assignToList = [];
  RxList<LookupViewModel> taskCategoryList = <LookupViewModel>[].obs;
  RxList<LookupViewModel> taskPriorityList = <LookupViewModel>[].obs;
  List<IDValuePair> jobStatusList = [];
  RxList<jobSurveyDetails> surveyList = <jobSurveyDetails>[].obs;
  String screenCode = '', checkInCheckOutId = '';

  List<double> hoursList = [];
  Rx<Task> jobData = Task().obs;
  RxBool initLoading = false.obs;
  RxBool isJobStarted = false.obs, actionRights = false.obs;
  TextEditingController projectTextController = TextEditingController();
  RxBool isLead = false.obs;
  RxBool isProject = false.obs;
  RxBool isQuotation = false.obs;
  RxBool isCustomerOrder = false.obs;
  RxBool isCustomer = false.obs;
  RxBool isPurchaseOrder = false.obs;
  RxBool hideShowTaskComplete = false.obs;
  var feedBackCount = 0.obs;
  var jobSurveyCount = 0.obs;

  @override
  void onInit() async {
    try {
      if (Get.arguments != null) {
        var arguments = Get.arguments;
        String pageType = arguments['PageType'];
        if (arguments != null && arguments is Map) {
          if (pageType == 'Lead') {
            isLead.value = true;
          }
          if (pageType == 'CustomerOrder') {
            isProject.value = true;
          }
          if (pageType == 'Quotation') {
            isQuotation.value = true;
          }
          if (pageType == 'CustomerOrderNew') {
            isCustomerOrder.value = true;
          }
          if (pageType == 'Customer') {
            isCustomer.value = true;
          }
          if (pageType == 'PurchaseOrder') {
            isPurchaseOrder.value = true;
          }
          checkInCheckOutId = arguments['CheckInCheckOutId'] ?? '';
        }
      }
    } catch (ex) {
      print(ex);
    }
    super.onInit();
  }

  @override
  void onReady() async {
    await setValuesFromLocalStorage();
    KIsLoading.value = true;
    initLoading.value = true;
    //KJobId.value = '';
    try {
      if (!IsNullOrEmpty(checkInCheckOutId)) {
        kOrderType = 'CustomerOrder';
      }
      checkRights();
      getJobStatusData();
      // await getTaskCategoryData();

      if (IsNullOrEmpty(checkInCheckOutId)) {
        if (isLead.value == true) {
          kOrderType = 'Lead';
        } else if (isQuotation.value == true) {
          kOrderType = 'Quotation';
        } else if (isCustomerOrder.value == true) {
          kOrderType = 'CustomerOrderNew';
        } else if (isProject.value == true) {
          kOrderType = 'CustomerOrder';
        } else if (isCustomer.value == true) {
          kOrderType = 'Customer';
        } else if (isPurchaseOrder.value == true) {
          kOrderType = 'PurchaseOrder';
        }
        await getTaskCategoryData();
      }

      await getTaskPriorityData();
      jobData.value.TaskTime = (1.00).toDouble();
    } catch (e) {
      InsertLog(e);
    }
    initLoading.value = false;
    KIsLoading.value = false;
    KIsLoading.refresh();
    update();
    super.onReady();
  }

  setRights() {
    // TODO: Set Rights Here
    if (kOrderType == 'Lead') {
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

  checkRights() {
    setRights();
    actionRights.value =
        ((hasRole('Administrator') || hasRights(screenCode, 'ACTION')) &&
                isModuleVisible(screenCode)) ||
            !IsNullOrEmpty(checkInCheckOutId);
  }

  getAssignToData() async {
    try {
      var response =
          await APIRepository().GetDetailsWithoutId('User', 'GetUserList');
      assignToList =
          List<UserList>.from(response.map((x) => UserList.fromJson(x)));
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getTaskCategoryData() async {
    try {
      var orderType = kOrderType;
      if (orderType == 'Complaint') {
        orderType = 'Ticket';
      } else if (orderType == 'Task') {
        orderType = '';
      }
      var response = await APIRepository()
          .GetDetailsWithoutId('Lookup', 'CategoryData?Type=$orderType');
      taskCategoryList.clear();
      jobData.value.TaskCategoryId = null;
      if (response != null) {
        taskCategoryList.value = List<LookupViewModel>.from(
            response.map((x) => LookupViewModel.fromJson(x)));
      }

      update();
      taskCategoryList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getTaskPriorityData() async {
    try {
      var response = await APIRepository()
          .GetDetailsWithoutId('Lookup', 'GetLookupDataWithParentId?param_1=TaskPriority');
      taskPriorityList.clear();
      jobData.value.TaskPriorityId = null;
      if (response != null) {
        taskPriorityList.value = List<LookupViewModel>.from(
            response.map((x) => LookupViewModel.fromJson(x)));
      }

      update();
      taskPriorityList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getJobStatusData() async {
    try {
      var response =
          await APIRepository().GetDetailsWithoutId('Job', 'GetJobStatusData');

      jobStatusList =
          List<IDValuePair>.from(response.map((x) => IDValuePair.fromJson(x)));

      // for (var data in jobStatusList) {
      //   if (data.Name == 'Pending') {
      //     pendingStatus = data.Id;
      //   } else if (data.Name == 'Rescheduled') {
      //     rescheduleStatus = data.Id;
      //   }
      // }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  saveNewJob(type) async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        Geolocator.requestPermission();
      }
      KIsLoading.value = true;
      String? statusId = '';
      jobData.value.AssignTo = KUserId;
      jobData.value.ReferenceId = KBasicInfoId.value;
      if (!IsNullOrEmpty(jobData.value.AssignTo)) {
        jobData.value.AssignToList ??= [];
        (jobData.value.AssignToList ?? []).clear();
        (jobData.value.AssignToList ?? []).addIf(
            !((jobData.value.AssignToList ?? []).contains(KUserId)), KUserId);
      }

      for (var element in jobStatusList) {
        {
          if (type == 0) {
            if (element.Name == 'Pending') {
              jobData.value.StatusName = 'Pending';
              statusId = element.Id;
              break;
            }
          } else if (type == 1) {
            if (element.Name == 'InProgress') {
              jobData.value.StatusName = 'InProgress';
              statusId = element.Id;
              break;
            }
          } else if (type == 2) {
            if (element.Name == 'Completed') {
              jobData.value.StatusName = 'Completed';
              statusId = element.Id;
              break;
            }
          }
        }
      }
      jobData.value.Status = statusId;
      jobData.value.StartDate = DateTime.now().add(const Duration(hours: 1));
      jobData.value.TimeSheetId = checkInCheckOutId;
      jobData.value.IsFromMobileAPP = true;

      var res = await APIRepository()
          .SaveData('Lead', 'CreateTask', jobData.toJson());

      if (res != null) {
        var result = CreateTaskModel.fromJson(res);

        jobSurveyCount.value = result.JobSurveyCount ?? 0;
        feedBackCount.value = result.FeedBackCount ?? 0;

        KJobId.value = result.TaskIds.isNotEmpty ? result.TaskIds[0] : '';
        if (type == 1) {
          checkIn(0, KJobId.value);
          // jobData.value.StartDate = DateTime.now();
          jobData.value.Id = KJobId.value;
          isJobStarted.value = true;
          showToastMessage('Task Started Successfully', Type: 1);
          update();
        } else if (type == 2) {
          checkIn(1, KJobId.value);
          Get.back();
          isJobStarted.value = false;
          jobData.value.StatusName = 'Completed';

          showToastMessage('Task Completed Successfully', Type: 1);
          if (IsNullOrEmpty(checkInCheckOutId)) {
            afterCompleteJob();
          }
        }
        // if (type == 1) {
        //   TaskListModel taskModelList =
        //       TaskListModel.fromJson(jobData.toJson());
        //   taskModelList.TaskCategory = taskCategoryList
        //       .firstWhere((s) => s.Id == jobData.value.TaskCategoryId)
        //       .Name
        //       .value;
        // } // commented due to not foound any implimentation and showing error
        await getSurveyDetailsBasedonJobType(
            jobData.value.TaskCategoryId ?? '');
      }
      KIsLoading.value = false;
    } catch (ex) {
      if (ex.toString().contains('location')) {
        showToastMessage('Location permission is required');
      }
      KIsLoading.value = false;
      InsertLog(ex);
    }
    KIsLoading.value = false;
    KIsLoading.refresh();
  }

  getSurveyDetailsBasedonJobType(String taskCategoryId) async {
    try {
      KIsLoading.value = true;
      var response = await APIRepository().GetDetailsWithoutId(
          'Job', 'GetSurveyDetailsBasedonJobType?JobTypeId=$taskCategoryId');
      surveyList.value = List<jobSurveyDetails>.from(
          response.map((x) => jobSurveyDetails.fromJson(x)));
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
    }
  }

  onFormTap(id, taskId) async {
    bool isTaskCompleted = false;
    if (jobData.value.StatusName == 'Completed') {
      isTaskCompleted = true;
    }
    var map = {
      'surveyId': id,
      'taskId': taskId,
      'referenceId': jobData.value.ReferenceId,
      'isTaskCompleted': isTaskCompleted,
    };

    await Get.toNamed(Routes.SURVEY_FORM, arguments: map);
  }

  checkIn(type, String jobId) async {
    try {
      var location = await getLocation(checkPermission: false);
      var response = await APIRepository().SaveData(
        'Lead',
        'SaveCheckInDetails',
        null,
        queryParameters: {
          'TaskId': jobId,
          'CheckedLocation': (location?.address) ?? '',
          'Type': type,
          'Latitude': (location?.latitude) ?? 0.00,
          'Longitude': (location?.longitude) ?? 0.00,
        },
      );
      if (response != null) {
        if (type == 0) {
          jobData.value.CheckIn = DateTime.now();
          jobData.value.CheckInLocation = (location?.address) ?? '';
          jobData.value.CheckinLatitude = (location?.latitude) ?? 0.00;
          jobData.value.CheckinLongitude = (location?.longitude) ?? 0.00;
        }
        if (type == 1) {
          jobData.value.CheckOut = DateTime.now();
          jobData.value.CheckOutLocation = (location?.address) ?? '';
          jobData.value.CheckoutLatitude = (location?.latitude) ?? 0.00;
          jobData.value.CheckoutLongitude = (location?.longitude) ?? 0.00;
        }
      }
    } catch (ex) {
      rethrow;
    } finally {
      KIsLoading.value = false;
      update();
    }
  }

  afterCompleteJob() {
    Get.defaultDialog(
        title: 'Confirmation!',
        titleStyle: const TextStyle(color: Colors.red),
        middleText: 'Do you want to setup Next Task?',
        confirm: Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, // Background color
            ),
            onPressed: () async {
              await Get.offAndToNamed(Routes.CREATE_TASK);
              if (Get.currentRoute == Routes.QuickTask) {
                Navigator.pop(Get.context!);
              }
            },
            child: const Text(
              'Yes',
              style: TextStyle(color: Colors.white, fontSize: 16.0),
            ),
          ),
        ),
        cancel: Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(
            Radius.circular(5),
          )),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent, // Background color
            ),
            onPressed: () {
              // Get.offNamedUntil(Routes.VIEW_LEAD, (route) => true);
              Get.back();
            },
            child: const Text(
              'No',
              style: TextStyle(color: Colors.white, fontSize: 16.0),
            ),
          ),
        ),
        radius: 10.0);
  }

  showProjectPopup(String orderType) async {
    try {
      var jsonValue = await Get.to(() => ProjectPopUpView(),
          arguments: [KUserId, orderType]);
      if (jsonValue != null) {
        if (jsonValue.toString().contains('EntityType')) {
          var returnedValues = entityWOProductline.fromJson(jsonValue);
          KBasicInfoId.value = returnedValues.Id ?? '';
          jobData.value.OrderNo = '${returnedValues.EntityName}';

          projectTextController.text = jobData.value.OrderNo ?? '';
        } else {
          var returnedValues = OrderNoList.fromJson(jsonValue);
          KBasicInfoId.value = returnedValues.Id ?? '';
          jobData.value.OrderNo = returnedValues.SearchCompanyName ?? '';
          projectTextController.text = returnedValues.SearchCompanyName ?? '';
        }
      }
      jobData.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  setValuesFromLocalStorage() async {
    String stringCookiesValue =
        await localStorage.getItem('HideShowTaskComplete');
    if (stringCookiesValue != '' &&
        stringCookiesValue.toLowerCase().replaceAll(' ', '') == 'true') {
      hideShowTaskComplete.value = true;
    }
  }
}
