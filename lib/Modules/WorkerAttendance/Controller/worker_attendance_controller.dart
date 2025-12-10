import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/all_models.dart';
import '../../Others/app.dart';
import '../../Others/common_widgets.dart';
import '../View/popup_worker_project_view.dart';

class WorkerAttendanceController extends GetxController {
  RxBool showLoading = false.obs;

  late APIRepository appServices;

  WorkerProjectsList? workerProjects = WorkerProjectsList();
  DateTime attendanceDate = DateTime.now();
  DateTime attendanceTime = DateTime.now();

  final GlobalKey<FormBuilderState> jobFormKey = GlobalKey<FormBuilderState>();

  RxList<WorkerDataForApp> workerDataForAppList = <WorkerDataForApp>[].obs;
  RxList<WorkerDataForApp> unChangedWorkerDataForAppList =
      <WorkerDataForApp>[].obs;

  WorkerAttendanceVM workerAttendanceVM = WorkerAttendanceVM();
  WorkerAttendance workerAttendance = WorkerAttendance();

  @override
  void onInit() async {
    appServices = APIRepository();
    KIsLoading.value = false;
    showLoading.value = false;
    super.onInit();
  }

  onTabChanged(int index) {
    // Call your logic here
    for (var item in unChangedWorkerDataForAppList) {
      item.IsSelected = null;
    }
    switch (index) {
      case 0:
        workerDataForAppList.value = unChangedWorkerDataForAppList
            .where((x) => x.IsPresent == null)
            .toList();
        break;
      case 1:
        workerDataForAppList.value = unChangedWorkerDataForAppList
            .where((x) => x.IsPresent == true)
            .toList();
        break;
      case 2:
        workerDataForAppList.value = unChangedWorkerDataForAppList
            .where((x) => x.IsPresent == false)
            .toList();
        break;
    }
  }

  showProjectPopup() async {
    showLoading.value = true;
    var result = await Get.to(() => const WorkerProjectPopUpPageView());
    showLoading.value = false;
    if (result != null) {
      workerProjects = WorkerProjectsList.fromJson(result);
      await getWorkerDataListForMobileApp(workerProjects?.OrderId);
    } else {
      workerProjects = null;
    }
    showLoading.value = false;
  }

  getWorkerDataListForMobileApp(String? orderId) async {
    showLoading.value = true;
    try {
      DateTime mergedDateTime = DateTime(
          attendanceDate.year,
          attendanceDate.month,
          attendanceDate.day,
          attendanceTime.hour,
          attendanceTime.minute,
          attendanceTime.second);
      var response = await appServices.GetDetailsWithoutId('WorkerProfile',
          'GetWorkerDataListForMobileApp?SupervisorId=$KUserId&ProjectId=$orderId&Date=$mergedDateTime'); //type = order type
      if (response != null) {
        unChangedWorkerDataForAppList.value = List<WorkerDataForApp>.from(
            response.map((x) => WorkerDataForApp.fromJson(x)));

        if (unChangedWorkerDataForAppList.isNotEmpty) {
          workerDataForAppList.value = unChangedWorkerDataForAppList
              .where((x) => x.IsPresent == null)
              .toList();
        } else {
          showToastMessage('Workers not found Or not assigned!', Type: 4);
        }
      } else {
        showToastMessage('Workers not found Or not assigned!', Type: 4);
      }
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    showLoading.value = false;
  }

  saveWorkerAttendanceDateForMobileApp(String? status) async {
    showLoading.value = true;
    try {
      workerAttendanceVM.WorkerIds = workerDataForAppList
          .where((x) => x.IsSelected == true)
          .map((e) => e.WorkerId)
          .whereType<String>()
          .toList();
      if (workerAttendanceVM.WorkerIds != null &&
          workerAttendanceVM.WorkerIds!.isNotEmpty) {
        DateTime now = DateTime.now();
        DateTime mergedDateTime = DateTime(
          attendanceDate.year,
          attendanceDate.month,
          attendanceDate.day,
          attendanceTime.hour,
          attendanceTime.minute,
          now.second,
          now.millisecond,
        );

        workerAttendanceVM.CreatedBy = KUserId;
        workerAttendanceVM.AttendanceDateTime = mergedDateTime;
        workerAttendanceVM.ReferenceId = workerProjects?.OrderId;
        workerAttendanceVM.Status = status == 'YetToCheckIn'
            ? 'checkin'
            : status == 'CheckedIn'
                ? 'checkout'
                : '';

        var response = await appServices.SaveData(
            'WorkerProfile',
            'SaveWorkerAttendanceDateForMobileApp',
            workerAttendanceVM.toJson());

        if (response != null) {
          if (response['message'] != null && response['message'] == 'success') {
            await getWorkerDataListForMobileApp(workerProjects!.OrderId);
            showToastMessage('Attendance saved successfully!', Type: 1);
          } else if (response['message'] != null &&
              response['message'] == 'fail') {
            showErrorDialog('Error',
                'Worker(s) ${(response['WorkerNames'] as List).join(', ')} already working in other project!');
          }
        }
        update();
      } else {
        showToastMessage('Please select at least one worker!', Type: 4);
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    showLoading.value = false;
  }

  editWorkerAttendanceDateForMobileApp() async {
    showLoading.value = true;
    try {
      DateTime now = DateTime.now();
      DateTime mergedCheckInDateTime = DateTime(
        attendanceDate.year,
        attendanceDate.month,
        attendanceDate.day,
        workerAttendance.CheckIn!.hour,
        workerAttendance.CheckIn!.minute,
        now.second,
        now.millisecond,
      );

      if (workerAttendance.CheckOut != null) {
        DateTime mergedCheckOutDateTime = DateTime(
          attendanceDate.year,
          attendanceDate.month,
          attendanceDate.day,
          workerAttendance.CheckOut!.hour,
          workerAttendance.CheckOut!.minute,
          now.second,
          now.millisecond,
        );

        workerAttendance.CheckOut = mergedCheckOutDateTime;
      }

      workerAttendance.ReferenceId = workerProjects!.OrderId;
      workerAttendance.UpdatedBy = KUserId;
      workerAttendance.CheckIn = mergedCheckInDateTime;

      var response = await appServices.SaveData('WorkerProfile',
          'EditWorkerAttendanceDateForMobileApp', workerAttendance.toJson());

      if (response != null) {
        if (response != null && response['Status'] == 'success') {
          await getWorkerDataListForMobileApp(workerProjects!.OrderId);
          showToastMessage('Attendance updated successfully!', Type: 1);
          showLoading.value = false;
          // update();
          return true;
        } else if (response != null && response['Status'] == 'fail') {
          showToastMessage(response['ErrorMessage'], Type: 2);
          showLoading.value = false;
          return false;
        }
      }
    } catch (ex) {
      showLoading.value = false;
      showToastMessage(ex.toString(), Type: 2);
      InsertLog(ex);
      rethrow;
    }
    showLoading.value = false;
    return true;
  }
}
