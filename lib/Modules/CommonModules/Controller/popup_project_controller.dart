import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/all_models.dart';

var searchText = ''.obs;

class ProjectPopUpController extends GetxController {
  RxList<OrderNoList> orderNoList = <OrderNoList>[].obs;
  RxList<OrderNoList> allOrderList = <OrderNoList>[].obs;

  String UserId = '';
  String orderNo = 'CustomerOrder';
  // CustomerOrder,Project,CustomerOrderNew,Lead,SubOrder,Invoice,Quotation,
  RxBool showLoading = false.obs;
  int start = 0;
  int totalRecords = 0;
  // String strSearch = '';
  RxBool clearQuickSearch = false.obs;
  String title = 'Project';
  String? SearchCompanyName;
  RxBool isSaveFromCheckInOut = false.obs;

  @override
  void onInit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    List arguments = Get.arguments;
    if (arguments.isNotEmpty) UserId = arguments[0] ?? '';
    if (arguments.length > 1) {
      orderNo = arguments[1] ?? '';
      if (kOrderType == 'Expense') {
        title = 'Search';
      } else {
        title = getOrderNameToShow(orderNo);
      }
    }

    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;
    // search(strSearch);
    await clearSearch();
    KIsLoading.value = false;
    super.onReady();
  }

  clearSearch() async {
    clearQuickSearch.value = false;
    start = 0;
    totalRecords = 0;
    allOrderList.clear();
    SearchCompanyName="";
    await getOrderNoList(callback: () {
      orderNoList.clear();
      totalRecords = allOrderList.length;
      orderNoList.addAll(allOrderList
          .getRange(0, totalRecords > 15 ? 15 : totalRecords)
          .toList());
      KIsLoading.value = false;
      showLoading.value = false;
    });

    update();
  }

  search(quickSearch) async {
    try {
      KIsLoading.value = true;
      showLoading.value = true;
      clearQuickSearch.value = true;
      start = 0;
      totalRecords = 0;
      allOrderList.clear();
      SearchCompanyName=quickSearch;
      await getOrderNoList(callback: () {
        orderNoList.clear();
        allOrderList.value = allOrderList.toList();
        totalRecords = allOrderList.length;
        orderNoList.addAll(allOrderList
            .getRange(0, totalRecords > 10 ? 10 : totalRecords)
            .toList());
        KIsLoading.value = false;
        showLoading.value = false;
        update();
      });
    } catch (ex) {
      KIsLoading.value = false;
      showLoading.value = false;
      update();
      InsertLog(ex);
    }
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      KIsLoading.value = true;
      var end = kLength + start;
      if (end > totalRecords) {
        end = totalRecords;
      }
      orderNoList.addAll(allOrderList.getRange(start, end).toList());
      start += 10;
      KIsLoading.value = false;
    }
    update();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<ProjectPopUpController>();
    super.onDelete();
  }

  getOrderNoList({Function? callback}) async {
    KIsLoading.value = true;
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('Order',
          'GetOrderNoListForSearch?Id=$UserId&param_1=$KBranchId&param_2=$orderNo&param_3=$SearchCompanyName');
      var result =
          List<OrderNoList>.from(response.map((x) => OrderNoList.fromJson(x)));
      // for (var element in result) {
      //   if (element.OrderNo != null) {
      //     if ((element.OrderNo ?? '')[0] == '(') {
      //       var listofName = (element.OrderNo ?? '').split(')');
      //
      //       if (listofName.isNotEmpty) {
      //         var temp = listofName[0].split('(');
      //         element.OrderNo = temp[1];
      //         listofName = listofName[1].split('(');
      //       }
      //
      //       if (listofName.isNotEmpty) {
      //         element.Name = listofName[0].trim();
      //         if (listofName.length > 1) {
      //           element.EntityName = listofName[1].trim();
      //         }
      //       }
      //     } else {
      //       var listofName = (element.OrderNo ?? '').split('(');
      //       if (listofName.isNotEmpty) {
      //         element.Name = listofName[0].trim();
      //         if (listofName.length > 1) {
      //           var removeLastBraket = listofName[1].split(')');
      //           element.EntityName = removeLastBraket[0].trim();
      //         }
      //       }
      //       element.OrderNo = null;
      //     }
      //   }
      // }
      allOrderList.value = result;
      start = 10;
      totalRecords = allOrderList.length;
      if (callback != null) {
        callback();
      }
      KIsLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      KIsLoading.value = false;
      showToastMessage('Error While Fetching Data');
      rethrow;
    }
  }
}
