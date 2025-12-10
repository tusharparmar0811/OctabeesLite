import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/app_routes.dart';
import '../../Others/common_widgets.dart';

class LeaveListingController extends GetxController {
  final TextEditingController quickSearch = TextEditingController();
  late APIRepository appService;
  var isLoading = false.obs;
  RxBool clearQuickSearch = false.obs;

  var leaveSearch = LeavesSearch().obs;
  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  RxList<LeavesList> leavesList = <LeavesList>[].obs;
  RxList<IDValuePair> designationList = <IDValuePair>[].obs;
  RxList<IDValuePair> departmentList = <IDValuePair>[].obs;
  RxList<IDValuePair> leaveStatusList = <IDValuePair>[].obs;
  RxList<IDValuePair> leavePeriodList = <IDValuePair>[].obs;
  RxList<IDValuePair> leaveTypeList = <IDValuePair>[].obs;
  DateTime dateToday =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  RxInt currnetTabIndex = 0.obs;
  RxBool showStatus = true.obs;
  RxBool showFromDate = true.obs;
  RxBool showToDate = true.obs;
  RxList<LeavesBalanceVM> leaveBalanceList = <LeavesBalanceVM>[].obs;
  String employeeId = '';
  @override
  void onInit() async {
    kOrderType = 'Leave';
    clearQuickSearch.value = false;
    appService = APIRepository();
    leavesList.clear();
    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    isLoading.value = true;
    getDesignation();
    getDepartment();
    getLeavePeriod();
    getLeaveType();
    getLeaveStatus();

    await getEmployeNameByUserId();
    await getLeavesBalanceByEmpId();
    isLoading.value = false;
    KIsLoading.value = false;

    super.onReady();
  }

  void onDispose() async {
    Get.delete<LeaveListingController>();
    super.onDelete();
  }

  getLeavesList({Function? callback}) async {
    KIsLoading.value = true;

    try {
      leaveSearch.value.BranchId = KBranchId;
      leaveSearch.value.IsFromMobileAPP = true;
      leaveSearch.value.draw = draw.toString();
      leaveSearch.value.start = start;
      leaveSearch.value.length = kLength;
      leaveSearch.value.userrole = KUserRole.split(',');
      var response = await appService.SaveData(
          'Leaves', 'GetLeavesList', leaveSearch.value.toJson());
      if (response != null) {
        start += kLength;
        draw++;
        totalRecords = response['recordsFiltered'];
        var addToList = List<LeavesList>.from(
          response['data'].map((x) => LeavesList.fromJson(x)),
        );

        if (callback != null) {
          callback(addToList);
        } else {
          leavesList.addAll(addToList);
        }
      }

      leavesList.refresh();

      update();
      // return leavesList;
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;

    update();
  }

  search() async {
    start = 0;
    totalRecords = 0;
    leavesList.clear();
    await getLeavesList(callback: (addToList) {
      leavesList.clear();
      leavesList.addAll(addToList);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getLeavesList();
    }
  }

  openSearchBottomCard() {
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
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      isLoading.value = true;
                      leaveSearch.value.FromDate = null;
                      leaveSearch.value.ToDate = null;
                      leaveSearch.value.SearchStatus = showStatus.value == true
                          ? null
                          : leaveSearch.value.SearchStatus;
                      leaveSearch.value.EmployeeName = null;
                      leaveSearch.value.Designation = null;
                      leaveSearch.value.Department = null;
                      leaveSearch.value.LeavePeriod = null;
                      leaveSearch.value.LeaveType = null;
                      draw = 0;
                      start = 0;
                      clearSearchData();

                      Get.back();
                      await getLeavesList(callback: (addToList) {
                        leavesList.clear();
                        leavesList.addAll(addToList);
                      });
                      isLoading.value = false;
                      update();
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () async {
                      isLoading.value = true;
                      totalRecords = 0;
                      start = 0;

                      Get.back();
                      await getLeavesList(callback: (addToList) {
                        leavesList.clear();
                        leavesList.addAll(addToList);
                      });
                      isLoading.value = false;
                      update();
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    CommonTextField(
                      value: leaveSearch.value.EmployeeName ?? '',
                      label: 'Employee Name' ':',
                      onChanged: (value) {
                        leaveSearch.value.EmployeeName = value;
                      },
                    ),
                    CommonDropDown(
                      value: leaveSearch.value.Designation,
                      label: 'Designation',
                      dropDownElements: designationList,
                      onChanged: (dynamic newSelectedValue) async {
                        leaveSearch.value.Designation = newSelectedValue.Id;

                        update();
                      },
                    ),
                    CommonDropDown(
                      value: leaveSearch.value.Department,
                      label: 'Department',
                      dropDownElements: departmentList,
                      onChanged: (dynamic newSelectedValue) async {
                        leaveSearch.value.Department = newSelectedValue.Id;

                        update();
                      },
                    ),
                    CommonDropDown(
                      isEnable: showStatus.value,
                      value: leaveSearch.value.SearchStatus,
                      label: 'Status',
                      dropDownElements: leaveStatusList,
                      onChanged: (dynamic newSelectedValue) async {
                        leaveSearch.value.SearchStatus = newSelectedValue.Id;

                        update();
                      },
                    ),
                    CommonDropDown(
                      value: leaveSearch.value.LeavePeriod,
                      label: 'Leave Period',
                      dropDownElements: leavePeriodList,
                      onChanged: (dynamic newSelectedValue) async {
                        leaveSearch.value.LeavePeriod = newSelectedValue.Id;

                        update();
                      },
                    ),
                    CommonDateTimePicker(
                      label: 'From Date' ':',
                      time: false,
                      value: leaveSearch.value.FromDate,
                      onChanged: (DateTime? newdate) {
                        leaveSearch.value.FromDate = newdate;
                      },
                    ),
                    CommonDateTimePicker(
                      label: 'To Date' ':',
                      time: false,
                      value: leaveSearch.value.ToDate,
                      onChanged: (DateTime? newdate) {
                        leaveSearch.value.ToDate = newdate;
                      },
                    ),
                    CommonDropDown(
                      value: leaveSearch.value.LeaveType,
                      label: 'LeaveType',
                      dropDownElements: leaveTypeList,
                      onChanged: (dynamic newSelectedValue) async {
                        leaveSearch.value.LeaveType = newSelectedValue.Id;

                        update();
                      },
                    ),
                  ],
                ),
              ),
            )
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

  clearSearchData() async {
    clearQuickSearch.value = false;
    quickSearch.clear();
    update();
  }

  getDesignation() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Designation');
      if (response != null) {
        designationList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      designationList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getDepartment() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Department');
      if (response != null) {
        departmentList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      departmentList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeaveStatus() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeaveStatus');
      if (response != null) {
        leaveStatusList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      leaveStatusList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeavePeriod() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeavePeriod');
      if (response != null) {
        leavePeriodList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      leavePeriodList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeaveType() async {
    try {
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeaveType');
      if (response != null) {
        leaveTypeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
      leaveTypeList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  createNew() async {
    var map = {'ShowCancelButton': false};

    await Get.toNamed(Routes.Edit_Leave, arguments: map);
    KBasicInfoId.value = '';
    await clearSearchData();
    await search();
  }

  onTabChange(int index) async {
    try {
      currnetTabIndex.value = index;
      KIsLoading.value = true;
      leaveSearch = LeavesSearch().obs;
      leavesList.clear();
      start = 0;

      switch (index) {
        case 0:
          await getLeavesBalanceByEmpId();
          KIsLoading.value = false;
          break;
        case 1:
          leaveSearch.value.SearchStatus = '';
          showStatus.value = true;
          break;

        case 2:
          //Pending's List
          leaveSearch.value.SearchStatus = leaveStatusList
              .firstWhereOrNull((element) => element.Name == 'Pending')
              ?.Id;
          showStatus.value = false;
          break;
        case 3:
          //Approved's List
          leaveSearch.value.SearchStatus = leaveStatusList
              .firstWhereOrNull((element) => element.Name == 'Approved')
              ?.Id;

          showStatus.value = false;

          break;

        case 4:
          //Rejected's List
          leaveSearch.value.SearchStatus = leaveStatusList
              .firstWhereOrNull((element) => element.Name == 'Rejected')
              ?.Id;

          showStatus.value = false;

          break;

        case 5:
          //Cancelled's List
          leaveSearch.value.SearchStatus = leaveStatusList
              .firstWhereOrNull((element) => element.Name == 'Cancelled')
              ?.Id;

          showStatus.value = false;

          break;
      }
      leaveSearch.refresh();
      update();
      if (index != 0) {
        await getLeavesList(callback: (addToList) {
          leavesList.clear();
          leavesList.addAll(addToList);
          KIsLoading.value = false;
          update();
        });
      }
    } catch (ex) {
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      KIsLoading.value = false;
    }
  }

  getEmployeNameByUserId() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'Leaves', 'GetEmployeNameByUserId');
      if (response != null) {
        var tempEmployeeList = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        if (tempEmployeeList.isNotEmpty) {
          employeeId = tempEmployeeList.first.ID ?? '';
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeavesBalanceByEmpId() async {
    try {
      if (employeeId != '') {
        var response = await appService.GetDetailsWithoutId(
            'Leaves', 'GetLeavesBalanceByEmpId?EmployeeId=$employeeId');
        if (response != null) {
          leaveBalanceList.value = List<LeavesBalanceVM>.from(
              response.map((x) => LeavesBalanceVM.fromJson(x)));
        }
      }
      leaveBalanceList.refresh();
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error while getting data');
    }
  }
}
