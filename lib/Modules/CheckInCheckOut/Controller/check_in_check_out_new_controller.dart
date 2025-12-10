// ignore_for_file: file_names

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Authentication/View/login_view.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Job/View/quick_task_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/Services/usertracking_service.dart';
import 'package:octabees/all_models.dart';

import '../../Others/app.dart';
import '../../Others/common_widgets.dart';

class CheckInCheckOutNewController extends GetxController {
  // #region Define Variables here
  final String formattedDate = DateFormat.yMMMMEEEEd().format(DateTime.now());
  RxBool showUserActivityLog = false.obs, showNOButton = true.obs;
  userActivityLog userActivityLogModel = userActivityLog();
  // RxList<UserActivityLogViewModel> userActivityList =
  //     <UserActivityLogViewModel>[].obs;
  RxList<TaskListModel> taskList = <TaskListModel>[].obs;
  RxBool showCheckOut = false.obs;
  var timeSheet = TimeSheetViewModel().obs;
  late APIRepository appServices;
  late Storage storage;
  late locationServiceModel? finalPosition;
  String? completeStatusId;
  RxString currentBreakId = ''.obs;
  bool isUserTrackingEnable = false,
      isTrackingEnableForTheUser = false,
      addTaskRight = false;
  RxList<UserShiftViewModel> userShiftList = <UserShiftViewModel>[].obs;
  List<TimeSheetViewModel> allTimeSheetList = <TimeSheetViewModel>[];
  RxBool hideShowTaskComplete = false.obs;
  RxString checkInCheckOutRemarks = ''.obs;
  // #endregion

  // #region controller specific methods
  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<CheckInCheckOutNewController>();
    super.onDelete();
  }

  @override
  void onInit() async {
    appServices = APIRepository();
    checkRight();
    storage = Storage();
    super.onInit();
  }

  @override
  void onReady() async {
    await setValuesFromLocalStorage();
    KIsLoading.value = true;
    kOrderType = '';
    try {
      String check = await storage.getItem('UserActivityLog');
      if (check.toString().toLowerCase().replaceAll(' ', '') == 'true') {
        showUserActivityLog.value = true;
      }
      check = await storage.getItem('IsUserTrackingEnable');
      if (check.toLowerCase().replaceAll(' ', '') == 'true') {
        isUserTrackingEnable = true;
      }
      check = await storage.getItem('IsTrackingEnablefortheUser');
      if (check.toLowerCase().replaceAll(' ', '') == 'true') {
        isTrackingEnableForTheUser = true;
      }
      // await getCNCOLocation();
      getjobStatusData();
      await getTimeSheetData();
    } catch (ex) {
      Get.back();
      showToastMessage('Error while Fetching Data', Type: 2);
    }
    KIsLoading.value = false;
    super.onReady();
  }
  // #endregion

  getTimeSheetData() async {
    try {
      var response =
          await appServices.GetDetailsWithoutId('Lead', 'GetTimeSheetData');
      if (response != null) {
        timeSheet.value = TimeSheetViewModel.fromJson(response);
        userShiftList.value = timeSheet.value.UserShiftList ?? [];
        List<TaskListModel>? listOfBreaks = timeSheet.value.ListOfBreaks;
        allTimeSheetList = timeSheet.value.AllTimeSheetList ?? [];
        if (listOfBreaks != null && listOfBreaks.value.isNotEmpty) {
          TaskListModel? lastbreak = timeSheet.value.ListOfBreaks.value.last;
          if (lastbreak != null) {
            if (lastbreak.StartDate != null && lastbreak.EndDate == null) {
              currentBreakId.value = lastbreak.Id.value;
            }
          }
        }
        // #region make a list of activity and fill checkin/checkout into it
        taskList.clear();

        // #region 1st checkin Entry
        var checkInMain = TaskListModel();
        checkInMain.CheckIn = timeSheet.value.CheckIn;
        checkInMain.IsCheckIn = true;
        checkInMain.CheckInLocation = timeSheet.value.CheckInLocation;
        checkInMain.IsActivity = false;
        taskList.add(checkInMain);
        // #endregion

        List<TaskListModel> taskListwithBreakTimeforSorting = [];

        if (listOfBreaks != null) {
          for (TaskListModel item in listOfBreaks.value) {
            item.IsABreak = true;
            item.IsActivity = true;
            item.CompareDate = item.StartDate;
            taskListwithBreakTimeforSorting.add(item);
          }
        }

        if (timeSheet.value.TaskList != null &&
            (timeSheet.value.TaskList ?? []).isNotEmpty) {
          for (TaskListModel item in timeSheet.value.TaskList ?? []) {
            item.IsABreak = false;
            if ((item.EntityName ?? '').contains('(')) {
              item.EntityName = (item.EntityName ?? '').split('(')[0];
            }
            var checkIn = TaskListModel.fromJson(item.toJson());
            checkIn.IsActivity = true;
            checkIn.IsCheckIn = true;
            checkIn.CompareDate = checkIn.CheckIn ?? checkIn.CheckOut;
            checkIn.IsGeoLocationAvailable =
                true; // this variable use for showcheckin button
            taskListwithBreakTimeforSorting.add(checkIn);

            var checkOut = TaskListModel();
            if (item.CheckOut != null) {
              checkOut = TaskListModel.fromJson(item.toJson());
              checkOut.IsActivity = true;
              checkOut.IsCheckIn = false;
              checkOut.CompareDate = checkOut.CheckOut;
              checkOut.IsGeoLocationAvailable =
                  false; // this variable use for showcheckin button
              taskListwithBreakTimeforSorting.add(checkOut);
            }
          }
          try {
            // this try catch block added because
            // sometimes Task do not have Checkin checkout then they do not able see the module
            taskListwithBreakTimeforSorting
                .sort((a, b) => a.CompareDate!.compareTo(b.CompareDate!));
          } catch (e) {
            log('Error While sorting Tasks');
          }
          // #region Add Task Option enable using this condition
          var lastItem = (timeSheet.value.TaskList ?? []).last;
          if (lastItem.CheckIn != null &&
              lastItem.CheckOut != null &&
              timeSheet.value.CheckOut == null &&
              addTaskRight) {
            var x = TaskListModel();
            x.IsABreak = false;
            x.IsGeoLocationAvailable = true;
            taskListwithBreakTimeforSorting.add(x);
          }
          // #endregion
        } else {
          //Add Task Option enable using this condition
          if (timeSheet.value.CheckOut == null && addTaskRight) {
            var x = TaskListModel();
            x.IsGeoLocationAvailable = true;
            x.IsABreak = false;
            taskListwithBreakTimeforSorting.add(x);
          }
        }

        taskList.addAll(taskListwithBreakTimeforSorting);
        // #region Last CheckOut Entry
        if (timeSheet.value.CheckOut != null) {
          var checkOut = TaskListModel();
          checkOut.CheckOut = timeSheet.value.CheckOut;
          checkOut.CheckOutLocation = timeSheet.value.CheckOutLocation;
          checkOut.IsCheckIn = false;
          checkOut.IsActivity = false;
          checkOut.IsGeoLocationAvailable = false;
          taskList.add(checkOut);
        }
        // #endregion
        // #endregion

        showCheckOut.value = timeSheet.value.CheckOut != null ? false : true;
      }
      timeSheet.refresh();
      showNOButton.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

// #region code for save start and end date
  endTheDay() async {
    stopTracking();
    await saveTimeSheetWeb(1, null);
  }

  startTheDay(String? userShiftId) async {
    trackUserLocation();
    await saveTimeSheetWeb(0, userShiftId);
  }

  saveTimeSheetWeb(int type, String? userShiftId) async {
    KIsLoading.value = true;
    try {
      var timeSheetData = TimeSheetData();

      finalPosition = await getLocation();

      if (finalPosition != null) {
        timeSheetData.Latitude = finalPosition!.latitude;
        timeSheetData.Longitude = finalPosition!.longitude;
        timeSheetData.CheckedLocation = finalPosition!.address;
      } else {
        showToastMessage('Location permission is required to continue.',
            Type: 4);
        KIsLoading.value = false;
        Geolocator.requestPermission();
        return;
      }
      timeSheetData.Type = type;
      timeSheetData.TimeSheetId = timeSheet.value.Id;
      timeSheetData.ShiftId = type == 1 ? timeSheet.value.ShiftId : userShiftId;
      if (type == 0) {
        timeSheetData.CheckInRemarks = checkInCheckOutRemarks.value;
      } else {
        timeSheetData.CheckOutRemarks = checkInCheckOutRemarks.value;
      }
      var data = timeSheetData.toJson();
      var response =
          await appServices.SaveData('TimeSheet', 'SaveTimeSheetWeb', data);
      if (response != null) {
        if (type == 0) {
          timeSheetData.TimeSheetId = response;
          showCheckOut.value = true;
          showToastMessage('DayStartedSuccessfully'.tr, Type: 1);
          // saveTimeSheetForUserTracking(0, timeSheetData.TimeSheetId);
        } else if (type == 1) {
          showCheckOut.value = false;
          showToastMessage('DayEndedSuccessfully'.tr, Type: 1);
          // saveTimeSheetForUserTracking(1, timeSheetData.TimeSheetId);
        }
        checkInCheckOutRemarks = ''.obs;
      } else {
        throw Exception('Response is null');
      }
      await getTimeSheetData();
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Saving Data.');
    }
    KIsLoading.value = false;
    KIsLoading.refresh();
  }
// #endregion

  addQuickTask() async {
    var map = {
      'PageType': 'CheckInCheckOut',
      'CheckInCheckOutId': timeSheet.value.Id,
    };
    await Get.to(() => const QuickTask(), arguments: map);
    KJobId.value = '';
    kOrderType = '';
    KBasicInfoId.value = '';
    KIsLoading.value = true;
    await getTimeSheetData();
    KIsLoading.value = false;
  }

  completeTask(String id) async {
    KIsLoading.value = true;
    try {
      var location = await getLocation();
      if (location == null) {
        KIsLoading.value = false;
        showToastMessage('Location permission are required to continue');
        return;
      }
      var task = timeSheet.value.TaskList!
          .firstWhereOrNull((element) => element.Id == id);
      if (task != null) {
        if (task.AssignTo.hasValue) {
          task.AssignToList ??= [];
          (task.AssignToList ?? []).clear();
          (task.AssignToList ?? []).addIf(
              !((task.AssignToList ?? []).contains(task.AssignTo)),
              task.AssignTo);
        }
        task.Status = completeStatusId;
        var response0 =
            await appServices.SaveData('Lead', 'CreateTask', task.toJson());
        if (response0 != null) {
          var type = 1;
          var response = await APIRepository().SaveData(
            'Lead',
            'SaveCheckInDetails',
            null,
            queryParameters: {
              'TaskId': id,
              'CheckedLocation': (location.address) ?? '',
              'Type': type,
              'Latitude': (location.latitude) ?? 0.00,
              'Longitude': (location.longitude) ?? 0.00,
            },
          );
          if (response != null) {
            showToastMessage('Task Completed Successfully', Type: 1);
          }
          await getTimeSheetData();
        }
      } else {
        throw Exception('Task not found');
      }
    } catch (e) {
      showToastMessage('Error Occured While Saving Data', Type: 2);
      InsertLog(e);
    }

    KIsLoading.value = false;
  }

  getjobStatusData() async {
    try {
      var response =
          await appServices.GetDetailsWithoutId('Job', 'GetJobStatusData');
      if (response != null) {
        var jobStatusList = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        var completeStatus = jobStatusList.firstWhereOrNull((element) =>
            (element.Name ?? '').toLowerCase().replaceAll(' ', '') ==
            'completed');
        if (completeStatus != null) {
          completeStatusId = completeStatus.Id;
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  trackUserLocation() async {
    if (await requestAlwaysTrackPermissions() &&
        isUserTrackingEnable &&
        isTrackingEnableForTheUser) {
      WidgetsFlutterBinding.ensureInitialized();
      initializeUserTracking(appServices);
      kIsTrackingStillOn = true;
      await Storage().setItem('UserTrackingList', '');
      final service = FlutterBackgroundService();
      service.invoke('setAsBackground');
    }
  }

  saveTimeSheetForUserTracking(int type, String? timeSheetId) async {
    try {
      var location = await getLocation();
      if (location != null) {
        await appServices.SaveData(
            'TimeSheet',
            'SaveTimeSheet?TimeSheetId=$timeSheetId&CheckedLocation=${location.address}&Type=$type&Latitude=${location.latitude}&Longitude=${location.longitude}&CheckInRemarks=$checkInCheckOutRemarks&CheckOutRemarks=$checkInCheckOutRemarks',
            null);
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  Future<bool> requestAlwaysTrackPermissions() async {
    try {
      var status = await Geolocator.checkPermission();
      if (status != LocationPermission.always) {
        status = await Geolocator.requestPermission();
      }
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    }
  }

  stopTracking() async {
    WidgetsFlutterBinding.ensureInitialized();
    var storage = Storage();
    var isUserTrackingEnable = await storage.getItem('IsUserTrackingEnable');
    var isTrackingEnablefortheUser =
        await storage.getItem('IsTrackingEnablefortheUser');
    if (isUserTrackingEnable.toLowerCase().replaceAll(' ', '') == 'true' &&
        isTrackingEnablefortheUser.toLowerCase().replaceAll(' ', '') ==
            'true') {
      final service = FlutterBackgroundService();

      if (await service.isRunning()) {
        service.invoke('stopService');
        kIsTrackingStillOn = false;
      }
    }
  }

  checkRight() async {
    bool leadRight = checkRightWithVisibility(kOrderType, 'LEAD_JOBS', 'EDIT');
    bool quotationRight =
        checkRightWithVisibility(kOrderType, 'QUO_JOBS', 'EDIT');
    bool coRight = checkRightWithVisibility(kOrderType, 'CUSTNEW_JOBS', 'EDIT');
    bool projectRight =
        checkRightWithVisibility(kOrderType, 'CUST_JOBS', 'EDIT');
    bool customerRight =
        checkRightWithVisibility(kOrderType, 'CUSTOMER_TASKS', 'EDIT');
    if (leadRight ||
        quotationRight ||
        coRight ||
        projectRight ||
        customerRight) {
      addTaskRight = true;
    } else {
      addTaskRight = false;
    }
  }

  addBreak() async {
    KIsLoading.value = true;
    try {
      var obj = {
        'TimeSheetId': timeSheet.value.Id,
        'BreakId': currentBreakId.value,
      };
      var startbreak = currentBreakId.isEmpty;
      var response =
          await appServices.SaveData('TimeSheet', 'AddUpdateBreakTime', obj);
      if (response != null) {
        var breakEntry = BreakTime.fromJson(response);
        if (breakEntry.StartTime != null && breakEntry.EndTime == null) {
          currentBreakId.value = breakEntry.Id.value;
        } else {
          currentBreakId.value = '';
        }
        if (!startbreak) {
          await getTimeSheetData();
        } else {
          taskList.refresh();
        }
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Inserting Break');
    }
    KIsLoading.value = false;
    KIsLoading.refresh();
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
