import 'dart:convert';

import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../all_models.dart';
import '../../Others/app_constants.dart';

class EditRegularizationController extends GetxController {
  RxBool showLoading = false.obs;
  RxBool isEdit = false.obs;
  RxBool btnAllSaveVisible = false.obs;

  late APIRepository appServices;
  DateTime? newCheckIn;
  DateTime? newCheckOut;
  String? comments;
  String? pendingStatusId;
  RxList<RegularizationList> userCheckInOutData = <RegularizationList>[].obs;

  RxList<UserList> userList = <UserList>[].obs;

  SaveRegularizationRequest saveRegularizationRequest =
      SaveRegularizationRequest();
  Regularization regularization = Regularization();
  List<RegularizationPreDataMapping> regularizationPreDataMapping =
      <RegularizationPreDataMapping>[];
  RxList<RegularizationList> regularizationList = <RegularizationList>[].obs;
  Rx<RegularizationList> regularizationListModel = RegularizationList().obs;

  final DateTime today = DateTime.now();
  final DateTime dayBeforeYesterday =
      DateTime.now().subtract(const Duration(days: 2));
  late APIRepository http;

  @override
  void onInit() async {
    try {
      appServices = APIRepository();
      http = APIRepository();
      KBasicInfoId.value = '';
      var arguments = Get.arguments;
      if (arguments != null) {
        KBasicInfoId.value = arguments[0] ?? '';
      }
    } catch (ex) {
      InsertLog(ex);
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    showLoading.value = true;
    try {
      await getUserList();
      await getCategoryTypeByNameLeaveStatus();
      await editRegularizationbyId();
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Fetching Data', Type: 2);
    }
    showLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    showLoading.value = false;
    KBasicInfoId.value = '';
    Get.delete<EditRegularizationController>();
    super.onDelete();
  }

  editRegularizationbyId() async {
    try {
      if (KBasicInfoId.value != '') {
        APIRepository http = APIRepository();
        var response = await http.GetDetailsWithoutId('Regularization',
            'EditRegularizationbyId?Id=${KBasicInfoId.value}');
        if (response != null) {
          regularizationList.value = List<RegularizationList>.from(
              response['EmpRegularizationPreDataMapping']
                  .map((x) => RegularizationList.fromJson(x)));
          regularizationListModel.value = regularizationList[0];

          var filledData = fillMissingDates(regularizationListModel.value.Date!,
              regularizationListModel.value.Date!, regularizationList);
          userCheckInOutData = filledData;

          isEdit.value = true;
          if (userCheckInOutData[0].StatusName == 'Cancelled' ||
              userCheckInOutData[0].StatusName == 'Approved' ||
              userCheckInOutData[0].StatusName == 'Rejected') {
            btnAllSaveVisible.value = true;
          } else {
            btnAllSaveVisible.value = false;
          }
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  getUserList() async {
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsByThreeParam(
          'AssetUsage',
          'GetEmployeeUserListByShowOwnData',
          KBranchId,
          KUserRole,
          'Regularization');
      if (response != null) {
        userList.value =
            List<UserList>.from(response.map((x) => UserList.fromJson(x)));
        if (userList.length == 1) {
          regularizationListModel.value.EmployeeId = userList[0].Id;
        } else {
          regularizationListModel.value.EmployeeId = await getEmployeeIdbasedonUserId();
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  getEmployeeIdbasedonUserId() async {
    try {
      var employeeId = await appServices.GetDetailsWithoutId(
          'CommonHR', 'GetEmployeeIdbasedonUserId?UserId=$KUserId');
      if (employeeId != null) {
        return employeeId;
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  getEmployeeTimeSheetData() async {
    if (!IsNullOrEmpty(regularizationListModel.value.EmployeeId) &&
        !IsNullOrEmpty(regularizationListModel.value.FromDate.toString()) &&
        !IsNullOrEmpty(regularizationListModel.value.ToDate.toString())) {
      showLoading.value = true;
      try {
        var response = await appServices.GetDetailsWithoutId('Regularization',
            'GetEmployeeTimeSheetData?EmployeeId=${regularizationListModel.value.EmployeeId}&FromDate=${regularizationListModel.value.FromDate}&ToDate=${regularizationListModel.value.ToDate}&UserId=$KUserId');
        if (response != null) {
          userCheckInOutData.clear();

          if (response['resultOfPreDataExistingDate'] != null &&
              response['resultOfPreDataExistingDate'].length > 0) {
            showErrorDialog('Warning',
                'Regularization already is In Pending for These Dates for the Employee : ${response['resultOfPreDataExistingDate']}');
          } else if (response['resultOfEmpLeavesDates'] != null &&
              response['resultOfEmpLeavesDates'].length > 0) {
            showErrorDialog('Warning',
                'Regularization cannot be applied, as the employee is already associated with Leave on the specified dates : ${response['resultOfEmpLeavesDates']}');
          } else {
            var filledData = fillMissingDates(
                regularizationListModel.value.FromDate!,
                regularizationListModel.value.ToDate!,
                userCheckInOutData);
            userCheckInOutData
                .assignAll(filledData); // ✅ keeps reactivity intact
          }
        } else {
          showToastMessage('Data not found!', Type: 4);
        }
      } catch (ex) {
        InsertLog(ex);
        rethrow;
      }
      showLoading.value = false;
    }
  }

  getCategoryTypeByNameLeaveStatus() async {
    try {
      var response = await appServices.GetDetailsWithoutId('CommonHR',
          'CategoryNameById?CategoryName=LeaveStatus&LookupName=Pending');
      if (response != null) {
        pendingStatusId = response;
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  List<DateTime> createDateRange(DateTime fromDate, DateTime toDate) {
    List<DateTime> dates = [];
    DateTime currentDate = fromDate;

    while (currentDate.isBefore(toDate.add(const Duration(days: 1)))) {
      dates.add(currentDate);
      currentDate = currentDate.add(const Duration(days: 1));
    }
    return dates;
  }

  dynamic fillMissingDates(DateTime fromDate, DateTime toDate,
      List<RegularizationList> filteredData) {
    List<DateTime> dateRange = createDateRange(fromDate, toDate);
    RxList<RegularizationList> result = RxList<RegularizationList>();

    for (DateTime date in dateRange) {
      String dateString = date.toIso8601String().split('T')[0];
      String dayOfWeek = [
        'Sunday',
        'Monday',
        'Tuesday',
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday'
      ][date.weekday % 7];

      RegularizationList? found = filteredData.firstWhereOrNull(
        (item) =>
            (item.OldCheckIn?.toString().startsWith(dateString) ?? false) ||
            (item.OldCheckOut?.toString().startsWith(dateString) ?? false) ||
            (item.NewCheckIn?.toString().startsWith(dateString) ?? false) ||
            (item.NewCheckOut?.toString().startsWith(dateString) ?? false),
      );

      if (found != null &&
          (found.OldCheckIn != null ||
              found.OldCheckOut != null ||
              found.NewCheckIn != null ||
              found.NewCheckOut != null)) {
        found.Date = date;
        found.Day = dayOfWeek;
        found.IsTimeSheetData = true;
        result.add(found);
      } else {
        result.add(
          RegularizationList()
            ..Date = date
            ..Day = dayOfWeek
            ..NewCheckIn = null
            ..NewCheckOut = null
            ..IsTimeSheetData = false
            ..StatusId = pendingStatusId,
        );
      }
    }

    return result;
  }

  void deleteItem(index) {
    if (userCheckInOutData.length == 1) {
      showToastMessage('You can not delete this!', Type: 4);
      return;
    }
    userCheckInOutData.removeAt(index);
    userCheckInOutData.refresh();
    update();
  }

  Future<bool?> saveRegularizationData(String? status) async {
    if (userCheckInOutData.isNotEmpty) {
      if (!userCheckInOutData.any((x) =>
          x.Comments == null ||
          x.NewCheckIn == null ||
          x.NewCheckOut == null)) {
        showLoading.value = true;
        try {
          if (status != null) {
            regularization.StatusId =
                IsNullOrEmpty(regularizationListModel.value.StatusId)
                    ? pendingStatusId
                    : regularizationListModel.value.StatusId;
            regularization.FromDate = regularizationListModel.value.FromDate;
            regularization.ToDate = regularizationListModel.value.ToDate;
            regularization.EmployeeId =
                regularizationListModel.value.EmployeeId;

            for (var item in userCheckInOutData) {
              regularizationPreDataMapping.add(RegularizationPreDataMapping()
                ..FromDate = regularization.FromDate
                ..ToDate = regularization.ToDate
                ..OldCheckIn = item.OldCheckIn
                ..OldCheckOut = item.OldCheckOut
                ..NewCheckIn = item.NewCheckIn
                ..NewCheckOut = item.NewCheckOut
                ..Comments = item.Comments
                ..EmployeeId = regularization.EmployeeId
                ..ReferenceId = null
                ..Id = item.Id
                ..StatusId = item.StatusId
                ..CreatedDate = DateTime.now()
                ..UpdatedDate = DateTime.now());
            }

            saveRegularizationRequest.regularization = regularization;
            saveRegularizationRequest.regularizationPreDataMapping =
                regularizationPreDataMapping;

            //print(jsonEncode(saveRegularizationRequest.toJson()));

            var response = await appServices.SaveData(
                'Regularization',
                'SaveRegularizationData?IsAmin=${hasRole('Administrator')}&BranchId=$KBranchId',
                saveRegularizationRequest.toJson());

            if (response != null) {
              showToastMessage('Regularization saved successfully!', Type: 1);
              return true;
            }
            update();
          } else {
            showToastMessage('Something went wrong!', Type: 4);
            return false;
          }
        } catch (ex) {
          InsertLog(ex);
          return false;
          // rethrow;
        }
        showLoading.value = false;
      } else {
        showToastMessage(
            'Please fill all CheckIn, CheckOut and Reasons fields!',
            Type: 4);
      }
    } else {
      showToastMessage('Please select from & to dates!', Type: 4);
    }
    return null;
  }

  Future<bool?> saveRegularizationPreMappingData(String? status) async {
    showLoading.value = true;
    try {
      if (userCheckInOutData.isNotEmpty) {
        for (var item in userCheckInOutData) {
          regularizationPreDataMapping.add(RegularizationPreDataMapping()
            ..FromDate = item.FromDate
            ..ToDate = item.ToDate
            ..OldCheckIn = item.OldCheckIn
            ..OldCheckOut = item.OldCheckOut
            ..NewCheckIn = item.NewCheckIn
            ..NewCheckOut = item.NewCheckOut
            ..Comments = item.Comments
            ..EmployeeId = item.EmployeeId
            ..ReferenceId = null
            ..Id = item.Id
            ..StatusId = item.StatusId);
        }

        var response = await appServices.SaveData(
            'Regularization',
            'SaveRegularizationPreMappingData?IsAmin=${hasRole('Administrator')}',
            regularizationPreDataMapping.toJsonList());

        if (response != null) {
          if (response != null && response == 'ok') {
            showToastMessage('Regularization saved successfully!', Type: 1);
            return true;
          } else {
            showToastMessage('Something went wrong!', Type: 2);
            return false;
          }
        }
        update();
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    showLoading.value = false;
    return false;
  }
}
