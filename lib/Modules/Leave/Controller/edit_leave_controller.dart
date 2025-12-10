import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/common.dart';

class EditLeaveController extends GetxController {
  late APIRepository appService;

  var isLoading = false.obs;
  RxList<IDValuePair> leaveStatusList = <IDValuePair>[].obs;
  RxList<IDValuePair> leavePeriodList = <IDValuePair>[].obs;
  RxList<IDValuePair> leaveTypeList = <IDValuePair>[].obs;
  RxList<IDValuePair> employeeList = <IDValuePair>[].obs;
  RxList<IDValuePair> employeeName = <IDValuePair>[].obs;
  RxList<LeavesBalanceVM> leaveBalanceList = <LeavesBalanceVM>[].obs;

  var leaveRequest = LeavesRequestt();

  var leaveCount = LeavesCount();
  String? pendingStatusId = '',
      leavePeriodId = '',
      maritalStatus = '',
      halfDayId = '',
      singleDayId = '',
      eName = '',
      statusName = '';
  var saveLeave = Leaves();
  int totalRecords = 0;
  var gMStatusFlag = true;
  RxBool showLoading = true.obs, showCancelButton = true.obs;
  var leaveData = LeavesList();

  RxBool approvedflag = false.obs,
      isAdmin = false.obs,
      valdationFlag = true.obs;
  RxList<HistoryDetails> leaveHistoryList = <HistoryDetails>[].obs;
  RxList<IDValuePair> leaveTypeDetails = <IDValuePair>[].obs;
  var gmr = GMR();

  RxList<IDValuePair> typeList = <IDValuePair>[].obs;
  RxList<IDValuePair> employee = <IDValuePair>[].obs;
  RxString selectedLeaveType = ''.obs;
  RxDouble selectedLeaveBalance = 0.00.obs;
  @override
  void onInit() async {
    try {
      appService = APIRepository();
      var arguments = Get.arguments;
      if (arguments != null && arguments.isNotEmpty && arguments is Map) {
        KBasicInfoId.value = arguments['Id'] ?? '';
        showCancelButton.value = arguments['ShowCancelButton'] ?? '';
        statusName = arguments['StatusName'] ?? '';
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    showLoading.value = true;

    await getEmployeNameByUserId();
    await getEmployeeNames();
    await getLeavePeriod();
    await categoryNameById();
    // await getLeavesHistory();

    if (!IsNullOrEmpty(KBasicInfoId.value)) {
      await editLeavebyId();
    } else {
      saveLeave.StatusId = pendingStatusId;
    }
    getLeavesBalanceByEmpId();
    await getLeaveType();

    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    Get.delete<EditLeaveController>();

    KBasicInfoId.value = '';
    super.onDelete();
  }

  getLeavePeriod() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeavePeriod');
      if (response != null) {
        leavePeriodList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        leavePeriodList.sort((a, b) => (a.Name ?? '')
            .toLowerCase()
            .compareTo((b.Name ?? '').toLowerCase()));
        leavePeriodList.sort((a, b) => (a.Name ?? '').compareTo(b.Name ?? ''));
        for (var x in leavePeriodList) {
          if (x.Name == 'Half Day') {
            halfDayId = x.ID ?? '';
            break;
          }
        }
        for (var x in leavePeriodList) {
          if (x.Name == 'Single Day') {
            singleDayId = x.ID ?? '';
            break;
          }
        }
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeaveType() async {
    try {
      leaveTypeList.clear();
      typeList.clear();
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeaveType');
      if (response != null) {
        leaveTypeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }

      leaveTypeList.sort((a, b) =>
          (a.Name ?? '').toLowerCase().compareTo((b.Name ?? '').toLowerCase()));
      leaveTypeList.sort((a, b) => (a.Name ?? '').compareTo(b.Name ?? ''));

      for (var element in leaveTypeList) {
        if (!IsNullOrEmpty(element.Value)) {
          gmr = GMR.fromJson(jsonDecode((element.Value ?? '')));
          if (gmr.Roles != null &&
              !((gmr.Roles ?? '').contains('All')) &&
              !((gmr.Roles ?? '').contains('Self')) &&
              !(KUserRole.toString().toLowerCase().contains('administrator'))) {
            if (KUserRole.toString()
                .toLowerCase()
                .contains(gmr.Roles.toString())) {
              typeList.add(element);
            }
          } else {
            typeList.add(element);
          }
        }
      }

      if (IsNullOrEmpty(leaveRequest.EmpGender)) {
        for (var item in employeeList) {
          if (item.ID == saveLeave.EmployeeId) {
            leaveCount.EmpGender = item.Gender;
            saveLeave.EmployeeId = item.Id;
            maritalStatus = item.MaritalStatus;
            break;
          }
        }
      } else {
        leaveCount.EmpGender = leaveRequest.EmpGender;
      }
      if (IsNullOrEmpty(saveLeave.Id)) {
        if (leaveCount.EmpGender != null) {
          var name = '';
          if (leaveCount.EmpGender == 'Male') {
            name = 'Maternity';
          } else if (leaveCount.EmpGender == 'Female') {
            name = 'Paternity';
          }
          var index = typeList
              .indexWhere((element) => (element.Name ?? '').contains(name));
          if (index >= 0) {
            typeList.removeAt(index);
          }
          gMStatusFlag = true;
        }

        leaveTypeList.value = typeList.toList();
        if (!KUserRole.toString().toLowerCase().contains('administrator')) {
          if (IsNullOrEmpty(leaveCount.EmpGender)) {
            gMStatusFlag = false;
          }
          if (IsNullOrEmpty(maritalStatus)) {
            gMStatusFlag = false;
          }
          if (gMStatusFlag) {
            for (var element in leaveTypeList) {
              gmr = GMR.fromJson(jsonDecode((element.Value ?? '')));
              var x = gmr;
              var go = true;
              if (!IsNullOrEmpty(x.Gender)) {
                if (leaveCount.EmpGender != x.Gender) {
                  typeList.remove(element);
                  go = false;
                }
              }
              if (go) {
                if (!IsNullOrEmpty(x.MaritalStatus)) {
                  if (maritalStatus != x.MaritalStatus) {
                    typeList.remove(element);
                  }
                }
              }
            }
          }
        }
      }
      leaveTypeList.refresh();
      typeList.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getEmployeNameByUserId() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'Leaves', 'GetEmployeNameByUserId');
      if (response != null) {
        employeeName.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      if (employeeName.isNotEmpty) {
        eName = employeeName.first.Name ?? '';
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  saveLeavesData() async {
    KIsLoading.value = true;

    try {
      saveLeave.ActualLeaves =
          leaveCount.ActualDayRequest ?? saveLeave.ActualLeaves;
      saveLeave.NoofHoliDays = leaveCount.NOfHolidays ?? saveLeave.NoofHoliDays;
      saveLeave.NoofOffDays = leaveCount.NOffDays ?? saveLeave.NoofOffDays;

      saveLeave.IsSandwichLeave = leaveCount.IsSandwichLeaveApply;

      if (IsNullOrEmpty(saveLeave.Id)) {
        saveLeave.Id = '00000000-0000-0000-0000-000000000000';
      }
      employee.value =
          employeeList.where((p0) => p0.ID == saveLeave.EmployeeId).toList();
      leaveTypeDetails.value =
          typeList.where((p0) => p0.Id == saveLeave.LeaveType).toList();
      if (leaveTypeDetails.isNotEmpty) {
        gmr = GMR.fromJson(jsonDecode(leaveTypeDetails[0].Value.toString()));
      }
      if (employee.isNotEmpty && leaveTypeDetails.isNotEmpty) {
        if (employee[0].Gender == 'Male' &&
            (leaveTypeDetails[0].Name ?? '').toLowerCase() ==
                'Maternity Leave'.toLowerCase()) {
          showToastMessage(
            'you can not applied Maternity Leave',
            Type: 4,
          );
          KIsLoading.value = false;

          return null;
        } else if (employee[0].Gender == 'Female' &&
            (leaveTypeDetails[0].Name ?? '').toLowerCase() ==
                'Paternity Leave'.toLowerCase()) {
          showToastMessage(
            'you can not applied Paternity Leave',
            Type: 4,
          );
          KIsLoading.value = false;

          return null;
        }
      }

      var flag = validation();
      if (flag == true) {
        if (employee.isNotEmpty) {
          if (!gMStatusFlag) {
            if (!IsNullOrEmpty(gmr.Gender)) {
              if (IsNullOrEmpty(employee[0].Gender)) {
                showToastMessage(
                    Type: 4, 'Please Add Gender For Selected User ');
                KIsLoading.value = false;

                return null;
              }
            }
            if (!IsNullOrEmpty(gmr.MaritalStatus)) {
              if (IsNullOrEmpty(employee[0].MaritalStatus)) {
                showToastMessage(
                    Type: 4, 'Please Add Marital Status For Selected User ');
                KIsLoading.value = false;

                return null;
              }
            }
          }

          if (!IsNullOrEmpty(leaveTypeDetails[0].Value)) {
            if ((leaveTypeDetails[0].Value ?? '').toLowerCase() == 'self' ||
                (leaveTypeDetails[0].Value ?? '').contains('Self')) {
              if (!hasRole('Administrator')) {
                if (employee[0].userId != KUserId) {
                  showToastMessage(
                      'You can not apply ${leaveCount.LeaveTypeName ?? ''}  for any other Employee');
                  KIsLoading.value = false;
                  return null;
                }
              }
              if (leaveTypeDetails[0].Name == 'Maternity Leave' ||
                  leaveTypeDetails[0].Name == 'Paternity Leave') {
                if (!IsNullOrEmpty(employee[0].MaritalStatus)) {
                  if (employee[0].MaritalStatus != 'Married') {
                    showToastMessage(
                        Type: 4,
                        'You can not apply ${leaveCount.LeaveTypeName ?? ''}Marital Status is${maritalStatus ?? ''}');
                    KIsLoading.value = false;

                    return null;
                  }
                }
              }
            }
          }
        }
        if (leaveCount.dataAviabilityFlag != null) {
          if (leaveCount.dataAviabilityFlag == true) {
            showToastMessage(Type: 4, 'Leave already applied On This Date.');
            KIsLoading.value = false;

            return null;
          }
        }

        if (leaveCount.BalanceFlag != true && leaveCount.BalanceFlag != null) {
          if (leaveCount.LeaveTypeName != null &&
              (leaveCount.LeaveTypeName ?? '')
                  .toLowerCase()
                  .contains('sick leave')) {
            showToastMessage(
                Type: 4,
                'You have only ${leaveCount.AvailableBalance ?? 0} Balance Available in${leaveCount.LeaveTypeName ?? ''} . Other count will go in unpaid leaves');
            KIsLoading.value = false;

            return null;
          } else {
            showToastMessage(
                Type: 4,
                'Insufficient leave balance on ${leaveCount.LeaveTypeName ?? ''}.');
            KIsLoading.value = false;

            return null;
          }
        }

        if (hasRole('Administrator')) {
          isAdmin = true.obs;
        } else {
          isAdmin = false.obs;
        }

        // Example API call where we manipulate the data before sending
        var leavesMap = {
          'Id': saveLeave.Id,
          'FromDate': saveLeave.FromDate?.toIso8601String(),
          'ToDate': saveLeave.ToDate?.toIso8601String(),
          'ActualLeaves': saveLeave.ActualLeaves,
          'LeaveType': saveLeave.LeaveType,
          'Comments': saveLeave.Comments,
          'StatusId': saveLeave.StatusId,
          'EmployeeId': saveLeave.EmployeeId,
          'LeavePeriodId': saveLeave.LeavePeriodId,
          'NoofOffDays': saveLeave.NoofOffDays,
          'NoofHoliDays': saveLeave.NoofHoliDays,
          'IsSandwichLeave': saveLeave.IsSandwichLeave,
          // 'BalanceFlag': true
        };

        var wrappedLeavesMap = {'Leaves': leavesMap, 'isAdmin': isAdmin.value};

        var response = await appService.SaveData_Multipart(
            'Leaves', 'SaveLeavesData?BranchId=$KBranchId', wrappedLeavesMap);
        if (response != null) {
          Get.back();

          showToastMessage('saved sucessfully', Type: 1);
        }
      }
      // return _response;
    } on DioException catch (ex) {
      if (ex.response != null) {
        if (ex.response!.data.toString().toLowerCase().contains('please')) {
          showToastMessage(ex.response!.data.toString(), Type: 4);
          KIsLoading.value = false;
        } else {
          showToastMessage('Error Occured', Type: 4);
          KIsLoading.value = false;
        }
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error Occured', Type: 4);
    }
    KIsLoading.value = false;
  }

  categoryNameById() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId('CommonHR',
          'CategoryNameById?CategoryName=LeaveStatus&LookupName=Pending');
      if (response != null) {
        pendingStatusId = response;
      }
      return pendingStatusId;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getEmployeeNames() async {
    try {
      var response = await APIRepository().GetDetailsByExtraParam('AssetUsage',
          'GetEmployeeUserListByShowOwnData', KBranchId, KUserRole, kOrderType);
      if (response != null) {
        employeeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      employeeList.value = employeeList
          .where((p0) => (p0.UserType ?? '').toLowerCase() != 'user')
          .toList();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  leavesRequest() async {
    try {
      KIsLoading.value = true;

      showLoading.value = true;

      if (saveLeave.FromDate == null) {
        showLoading.value = false;

        KIsLoading.value = false;

        return;
      }
      if (saveLeave.LeavePeriodId == halfDayId ||
          saveLeave.LeavePeriodId == singleDayId) {
        saveLeave.ToDate = saveLeave.FromDate;
      } else {
        saveLeave.ToDate = saveLeave.ToDate;
      }

      leaveRequest = LeavesRequestt.fromJson(saveLeave.toJson());

      leaveRequest.LeavePeriod = saveLeave.LeavePeriodId;
      leaveRequest.BranchId = KBranchId;
      for (var x in leaveTypeList) {
        if (x.ID == saveLeave.LeaveType) {
          leaveRequest.LeaveTypeName = x.Name;
          break;
        }
      }

      for (var item in employeeList) {
        if (item.ID == leaveRequest.EmployeeId) {
          leaveRequest.EmpGender = item.Gender;
          saveLeave.EmployeeId = item.Id;
          break;
        }
      }
      leaveRequest.LeaveID = saveLeave.Id;
      var response =
          await appService.SaveData('Leaves', 'LeavesRequest', leaveRequest);
      if (response != null) {
        leaveCount = LeavesCount.fromJson(response);
      }
      // leaveCount.ActualDayRequest=saveLeave.ActualLeaves??0.0 -(saveLeave.NoofOffDays??0).toInt() - (saveLeave.NoofHoliDays??0) ;
      saveLeave.FromDate = leaveRequest.FromDate;

      // if (saveLeave.LeavePeriodId == halfDayId ||
      //     saveLeave.LeavePeriodId == singleDayId) {
      //   saveLeave.ToDate = leaveRequest.FromDate;
      // } else {
      //   saveLeave.ToDate = saveLeave.ToDate;
      // }
      update();
      showLoading.value = false;
      KIsLoading.value = false;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  editLeavebyId() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'Leaves', 'EditLeavebyId?Id=${KBasicInfoId.value}');
      if (response != null) {
        leaveData = LeavesList.fromJson(response);
        saveLeave = Leaves.fromJson(leaveData.toJson());
      }

      if (statusName != 'Pending') {
        approvedflag = true.obs;
      } else {
        if (hasRights('HR_LEAVES_BASIC', 'EDIT') || hasRole('Administrator')) {
          approvedflag = false.obs;
        } else {
          approvedflag = true.obs;
        }
      }

      for (var item in employeeList) {
        if (item.ID == leaveData.EmployeeId) {
          leaveRequest.EmpGender = item.Gender;
          saveLeave.EmployeeId = item.EmployeeId ?? item.ID;
          maritalStatus = item.MaritalStatus ?? '';
          leaveData.FullName = item.Name;
          break;
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeavesHistory() async {
    // KIsLoading.value = true;
    // showLoading.value=true;
    try {
      leaveHistoryList.clear();
      var response = await APIRepository()
          .GetDetailsById('Leaves', 'GetLeaveHistory', KBasicInfoId.value);
      if (response != null) {
        leaveHistoryList.value = List<HistoryDetails>.from(
            response.map((x) => HistoryDetails.fromJson(x)));
      }
      leaveHistoryList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
    //   showLoading.value=false;
    // KIsLoading.value = false;
  }

  cancelLeavesDataByID() async {
    try {
      var response = await APIRepository()
          .GetDetailsById('Leaves', 'CancelLeavesDataByID', KBasicInfoId.value);
      if (response != null) {
        if (response != 0) {
          Get.back();

          showToastMessage(Type: 1, 'Leaves Cancelled successfully.');
        } else {
          showToastMessage(Type: 2, 'Error in deleting Leaves.');
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  bool validation() {
    valdationFlag = true.obs;
    var holidayError = false;

    if (valdationFlag.value &&
        !IsNullOrEmpty(((leaveCount.NOfHolidays ?? saveLeave.NoofHoliDays) ?? 0)
            .toString())) {
      if (((leaveCount.NOfHolidays ?? saveLeave.NoofHoliDays) ?? 0) != 0 &&
          ((saveLeave.LeavePeriodId == halfDayId ||
              saveLeave.LeavePeriodId == singleDayId))) {
        showToastMessage(Type: 4, 'The Selected Leave Date Is Holiday Only');
        valdationFlag = false.obs;
        holidayError = true;
        KIsLoading.value = false;
        return false;
      }
    }
    var dayRequestError = false;

    if (valdationFlag.value) {
      if (((leaveCount.ActualDayRequest ?? saveLeave.ActualLeaves) ?? 0) == 0 &&
          ((leaveCount.NOffDays ?? saveLeave.NoofOffDays) ?? 0) == 0) {
        showToastMessage(Type: 4, 'Actual Number of Request is required');
        KIsLoading.value = false;
        valdationFlag = false.obs;
        dayRequestError = true;

        return false;
      }
      if (((leaveCount.NOffDays ?? saveLeave.NoofOffDays) ?? 0) > 0.0 &&
          (saveLeave.LeavePeriodId == halfDayId ||
              saveLeave.LeavePeriodId == singleDayId)) {
        showToastMessage('The selected leave is on Off Day!!', Type: 4);
        KIsLoading.value = false;
        valdationFlag = false.obs;
        dayRequestError = true;

        return false;
      }
    }
    if (!holidayError && !dayRequestError && !valdationFlag.value) {
      showToastMessage(Type: 4, 'Please Fill Required Details.');
      valdationFlag = false.obs;
    }
    return valdationFlag.value;
  }

  getLeavesBalanceByEmpId() async {
    try {
      if (IsNullOrEmpty(saveLeave.EmployeeId)) {
        if (employeeName.isNotEmpty) {
          var item = employeeName.first;
          saveLeave.EmployeeId = item.EmployeeId ?? item.ID;
          var response = await appService.GetDetailsWithoutId('Leaves',
              'GetLeavesBalanceByEmpId?EmployeeId=${saveLeave.EmployeeId ?? ''}');
          if (response != null) {
            leaveBalanceList.value = List<LeavesBalanceVM>.from(
                response.map((x) => LeavesBalanceVM.fromJson(x)));
            if (saveLeave.Id.hasValue) {
              var leaveBalance = leaveBalanceList.firstWhereOrNull(
                  (element) => element.ID == saveLeave.LeaveType);
              if (leaveBalance != null) {
                selectedLeaveBalance.value =
                    double.parse(leaveBalance.Value ?? '0');
                selectedLeaveType.value = leaveBalance.Name.value;
              } else {
                var leaveType = leaveTypeList.firstWhereOrNull(
                    (element) => element.ID == saveLeave.LeaveType);
                if (leaveType != null) {
                  selectedLeaveType.value = leaveType.Name.value;
                  selectedLeaveBalance.value = 0;
                }
              }
            }
          }
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
    selectedLeaveBalance.refresh();
  }
}
