import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';

import '../../../../Services/storage_service.dart';
import '../../../../all_models.dart';

class ExpenseController extends GetxController {
  var isLoading = false.obs;
  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  RxBool showtabs = true.obs;
  RxBool showStartDate = true.obs;
  RxBool showEndDate = true.obs;
  RxDouble expenseTotal = 0.00.obs;
  RxDouble totalApprovedAmount = 0.00.obs;
  RxDouble totalPaidAmount = 0.00.obs;
  RxDouble totalRejectedAmount = 0.00.obs;
  RxDouble totalPendingAmount = 0.00.obs;
  RxDouble totaSendBackAmount = 0.00.obs;
  RxDouble totalAdvanceAmount = 0.00.obs;
  RxDouble totalNetPayable = 0.00.obs;
  late Storage localStorage;
  String baseCurrency = '₹';
  RxList<ExpenseViewModel> expenseList = <ExpenseViewModel>[].obs;
  DateTime dateToday =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  Rx<ExpenseSearch> expenseSearch = ExpenseSearch().obs;

  RxList<IDValuePair> categoryList = <IDValuePair>[].obs;
  RxList<IDValuePair> employeeList = <IDValuePair>[].obs;
  RxList<StatusTypeModel> statusTypeModel = <StatusTypeModel>[].obs;
  List<StatusTypeModel> paymentStatusModel = <StatusTypeModel>[
    StatusTypeModel()
      ..Name = 'Paid'
      ..ID = 'true',
    StatusTypeModel()
      ..Name = 'Unpaid'
      ..ID = 'false'
  ];

  // var statusName = StatusTypeModel().obs;
  int currnetTabIndex = 0;
  @override
  void onInit() {
    localStorage = Storage();
    super.onInit();
  }

  void onDispose() async {
    Get.delete<ExpenseController>();
    super.onDelete();
  }

  @override
  void onReady() async {
    try {
      KIsLoading.value = true;
      await setBaseCurrency();
      await getExpenseList();
      await getExpenseCategory();
      await getEmployeeUserList();
      await getStatusTypes();
      KIsLoading.value = false;
    } catch (ex) {
      InsertLog(ex);
    }
    super.onReady();
  }

  clearbannerValues() {
    expenseTotal.value = 0.00;
    totalApprovedAmount.value = 0.00;
    totalPaidAmount.value = 0.00;
    totaSendBackAmount.value = 0.00;
    totalRejectedAmount.value = 0.00;
    totalPendingAmount.value = 0.00;
    totalAdvanceAmount.value = 0.00;
    totalNetPayable.value = 0.00;
  }

  search() async {
    start = 0;
    totalRecords = 0;
    expenseList.clear();
    await getExpenseList();
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getExpenseList();
    }
  }

  onTabChange(int index) async {
    currnetTabIndex = index;
    KIsLoading.value = true;
    expenseList.clear();
    start = 0;
    expenseSearch.value.ExpenseCategory = null;
    expenseSearch.value.ExpenseFor = null;
    expenseSearch.value.Status = null;
    switch (index) {
      case 0:
        //All's List
        expenseSearch.value.StartDate = null;
        expenseSearch.value.EndDate = null;
        showtabs.value = true;
        showStartDate.value = true;
        showEndDate.value = true;
        break;

      case 1:
        //Today's List
        expenseSearch.value.StartDate = dateToday;
        expenseSearch.value.EndDate = dateToday;
        showtabs.value = false;
        showStartDate.value = false;
        showEndDate.value = false;
        break;
    }
    await getExpenseList();
    KIsLoading.value = false;
    update();
  }

  getExpenseCategory() async {
    try {
      categoryList.clear();
      var response = await APIRepository().GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=ExpenseCategory');
      if (response != null) {
        var tempCategoryList = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        for (IDValuePair item in tempCategoryList) {
          if ((item.ParentId ?? '') != '') {
            categoryList.add(item);
          }
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  getEmployeeUserList() async {
    try {
      var response = await APIRepository().GetDetailsWithoutId(
          'AssetUsage', 'GetEmployeeUserList?BranchId=$KBranchId');
      if (response != null) {
        employeeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (ex) {
      rethrow;
    }
  }

  getExpenseList() async {
    try {
      KIsLoading.value = true;
      expenseSearch.value.BranchId = KBranchId;
      expenseSearch.value.IsFromMobileAPP = true;
      expenseSearch.value.draw = draw.toString();
      expenseSearch.value.start = start;
      expenseSearch.value.length = kLength;
      clearbannerValues();
      var response = await APIRepository().SaveData(
          'Expense',
          'GetExpenseList?userrole=$KUserRole&type=2',
          expenseSearch.value.toJson());
      if (response != null) {
        draw++;
        start += kLength;
        totalRecords = response['recordsFiltered'];
        var addToList = List<ExpenseViewModel>.from(
            response['data'].map((x) => ExpenseViewModel.fromJson(x)));
        if (addToList.isNotEmpty) {
          var item = addToList.first;
          expenseTotal.value = checkMinus(item.ExpenseTotal);
          totalApprovedAmount.value = checkMinus(item.TotalApprovedAmount);
          totalPaidAmount.value = checkMinus(item.TotalPaidAmount);
          totaSendBackAmount.value = checkMinus(item.TotaSendBackAmount);
          totalRejectedAmount.value = checkMinus(item.TotalRejectedAmount);
          totalPendingAmount.value = checkMinus(item.TotalPendingAmount);
          totalAdvanceAmount.value = checkMinus(item.TotalBalanceAmount);
          if (totalApprovedAmount.value > totalAdvanceAmount.value) {
            var netPayable = (totalApprovedAmount.value -
                totalPaidAmount.value -
                totalAdvanceAmount.value);
            if (netPayable >= 0) {
              totalNetPayable.value = checkMinus(netPayable);
            } else if (netPayable <= 0) {
              totalNetPayable.value = 0.00;
            }
          } else if (totalApprovedAmount.value < totalAdvanceAmount.value) {
            var netPayable = (totalApprovedAmount.value -
                totalPaidAmount.value -
                totalAdvanceAmount.value);
            if (netPayable <= 0) {
              totalNetPayable.value = 0.00;
            }
          }
          // totalNetPayable.value = (totalApprovedAmount.value -
          //     totalPaidAmount.value -
          //     totalAdvanceAmount.value);
          for (var item in addToList) {
            if (item.StatusName.toString().toLowerCase().replaceAll(' ', '') !=
                'Sent Back'.toLowerCase().replaceAll(' ', '')) {
              List<String> splitstatus =
                  (item.ApprovalStatusHistory ?? '').split(',');
              if (splitstatus.last != '') {
                item.StatusName = splitstatus.last;
              }
            }
          }
          expenseList.addAll(addToList);
        }
        if (expenseList.isEmpty) {
          var response0 = await APIRepository().SaveData('Expense',
              'GetAdvancePaymentDetails/$KUserId?param_1=$KBranchId', null);
          if (response0 != null) {
            var item = AdvancePaymentAmount.fromJson(response0);
            expenseTotal.value = checkMinus(item.ExpenseTotal);
            totalApprovedAmount.value = checkMinus(item.TotalApprovedAmount);
            totalPaidAmount.value = checkMinus(item.TotalPaidAmount);
            totaSendBackAmount.value = checkMinus(0.00);
            totalRejectedAmount.value = checkMinus(item.TotalRejectedAmount);
            totalPendingAmount.value = checkMinus(item.TotalPendingAmount);
            totalAdvanceAmount.value = checkMinus(item.TotalBalanceAmount);
            if (totalApprovedAmount.value > totalAdvanceAmount.value) {
              var netPayable = (totalApprovedAmount.value -
                  totalPaidAmount.value -
                  totalAdvanceAmount.value);
              if (netPayable >= 0) {
                totalNetPayable.value = checkMinus(netPayable);
              } else if (netPayable <= 0) {
                totalNetPayable.value = 0.00;
              }
            } else if (totalApprovedAmount.value < totalAdvanceAmount.value) {
              var netPayable = (totalApprovedAmount.value -
                  totalPaidAmount.value -
                  totalAdvanceAmount.value);
              if (netPayable <= 0) {
                totalNetPayable.value = 0.00;
              }
            }
          }
        }

        isLoading.value = false;
        KIsLoading.value = false;
        expenseList.refresh();
        update();
      }
    } catch (ex) {
      KIsLoading.value = false;
      update();
      InsertLog(ex);
    }
  }

  getStatusTypes() async {
    try {
      KIsLoading.value = true;
      var response = await APIRepository()
          .GetDetailsWithoutId('Expense', 'GetStatusTypes');
      if (response != null) {
        for (var item in response) {
          StatusTypeModel additem = StatusTypeModel();
          additem.ID = item['ID'].toString();
          additem.Name = item['Name'].toString();
          statusTypeModel.add(additem);
        }
      }
      KIsLoading.value = false;
    } catch (ex) {
      KIsLoading.value = false;
      rethrow;
    }
  }

  openSearchBottomCard() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(5),
        child: Column(
          mainAxisSize: MainAxisSize.max,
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
                      // Navigator.pop(context);
                      var startDate = expenseSearch.value.StartDate;
                      var endDate = expenseSearch.value.EndDate;
                      expenseSearch.value = ExpenseSearch();
                      if (currnetTabIndex == 1) {
                        expenseSearch.value.StartDate = startDate;
                        expenseSearch.value.EndDate = endDate;
                      }
                      Get.back();
                      await search();
                      update();
                    },
                    child: Text(
                      'Clear'.tr,
                      style: const TextStyle(color: Colors.white),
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
                      expenseList.clear();
                      Get.back();
                      await getExpenseList();
                      KIsLoading.value = false;
                      update();
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //Search
              ],
            ),
            Obx(
              () => Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    children: [
                      CommonTextField(
                        label: 'Expense #:',
                        value: expenseSearch.value.ExpenseNo ?? '',
                        onChanged: (v) => expenseSearch.value.ExpenseNo = v,
                      ),
                      CommonDropDown(
                        value: expenseSearch.value.ExpenseCategory ?? '',
                        label: 'Expense Category',
                        dropDownElements: categoryList,
                        onChanged: (dynamic newSelectedValue) {
                          expenseSearch.value.ExpenseCategory =
                              newSelectedValue.Id;
                        },
                      ),
                      CommonDateTimePicker(
                        isEnable: showStartDate.value,
                        label: 'Expense From :',
                        time: false,
                        value: expenseSearch.value.StartDate,
                        onChanged: (DateTime? newDate) {
                          expenseSearch.value.StartDate = newDate;
                        },
                      ),
                      CommonDateTimePicker(
                        isEnable: showEndDate.value,
                        label: 'Expense To :',
                        time: false,
                        value: expenseSearch.value.EndDate,
                        onChanged: (DateTime? newDate) {
                          expenseSearch.value.EndDate = newDate;
                        },
                      ),
                      CommonDropDown(
                        label: 'Expense For',
                        value: expenseSearch.value.ExpenseFor,
                        dropDownElements: employeeList,
                        onChanged: (dynamic newSelectedValue) {
                          expenseSearch.value.ExpenseFor = newSelectedValue.Id;
                        },
                      ),
                      CommonDropDown(
                        label: 'Status',
                        dropDownElements: statusTypeModel,
                        value: expenseSearch.value.Status.toString(),
                        onChanged: (dynamic newSelectedValue) {
                          expenseSearch.value.Status =
                              int.parse(newSelectedValue.Id);
                        },
                      ),
                      CommonDropDown(
                        label: 'Payment Status',
                        dropDownElements: paymentStatusModel,
                        value: expenseSearch.value.PaymentStatus.toString(),
                        onChanged: (dynamic newSelectedValue) {
                          expenseSearch.value.PaymentStatus =
                              bool.parse(newSelectedValue.ID);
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

  setBaseCurrency() async {
    var currencyformat = await localStorage.getItem('CurrencyFormat');

    var currencyItem = kCurrencyList
        .firstWhereOrNull((element) => element.Name == currencyformat);
    if (currencyItem != null) {
      baseCurrency = currencyItem.SubValue.value;
    }
  }
}

double checkMinus(double? amount) {
  if ((amount ?? 0.00) <= 0.00) {
    return 0.00;
  } else {
    return amount ?? 0.00;
  }
}
