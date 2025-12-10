import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../all_models.dart';
import '../../Others/common.dart';

class OrderListController extends GetxController {
// #region Define all the Variables here

  final TextEditingController quickSearch = TextEditingController();
  var draw = 0;
  int start = 0;
  int totalRecords = 0;
  var orderLists = OrderListModel().obs;
  RxBool advanceSearchLoading = false.obs;
  RxBool showCategoryDropDown = false.obs;
  RxBool showSubCategoryDropDown = false.obs;
  RxBool clearQuickSearch = false.obs;
  RxList<OrderListModel> orderList = <OrderListModel>[].obs;
  RxList<IDValuePair> productLine = <IDValuePair>[].obs;

  RxList<DropdownList> categoryList = <DropdownList>[].obs,
      allCategoryList = <DropdownList>[].obs,
      subCategoryList = <DropdownList>[].obs,
      allSubcategoryList = <DropdownList>[].obs,
      processStatus = <DropdownList>[].obs,
      processList = <DropdownList>[].obs,
      billingCompanyList = <DropdownList>[].obs,
      poType = <DropdownList>[].obs;
  RxList<LeadStatusViewModel> processStatusView = <LeadStatusViewModel>[].obs;
  RxList<String> statusList = <String>[].obs;
  RxList<OrderNoList> projectList = <OrderNoList>[].obs;
  RxList<WorkOrderNumber> workOrderList = <WorkOrderNumber>[].obs;
  var orderSearch = OrderSearch().obs;
  RxString orderTypeHeader = ''.obs;
  Storage localStorage = Storage();
  String screenCode = 'CustomerOrder';
  late APIRepository appService;
  bool openCallLog = false;
  bool isStatusChanging = false, enableReadonlyScreens = false;
  bool sendLetterRight = false;
// #endregion

// #region Controller Specific Methods
  @override
  void onInit() {
    localStorage = Storage();
    appService = APIRepository();
    var arguments = Get.arguments;
    if (arguments != null && arguments.isNotEmpty && arguments is Map) {
      kOrderType = arguments['OrderType'] ?? '';
    }
    setRights();
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    try {
      orderTypeHeader.value = getOrderNameToShow(kOrderType);

      if (!IsNullOrEmpty(kOrderType)) {
        orderList.clear();
        getAllDropDownList();
        getProductLineByUser();
        getOrderStatusById();
        await getValuesFromLocalStorage();

        if (kOrderType == 'SubOrder') {
          getProjectList();
          getWorkOrderList();
        }
        await getOrderList();
      } else {
        showToastMessage('Error in Fetching Data'.tr);
      }
    } finally {
      super.onReady();
      KIsLoading.value = false;
      KIsLoading.refresh();
    }
  }

  void onDispose() async {
    // update();
    kOrderType = '';
    KIsLoading.value = false;
    advanceSearchLoading.value = false;
    Get.delete<OrderListController>();
    super.onDelete();
  }

// #endregion

  onLazyLoad() async {
    if (start < totalRecords) {
      await getOrderList();
    }
  }

  getOrderList({Function? callback}) async {
    try {
      KIsLoading.value = true;
      orderSearch.value.draw = draw.toString();
      orderSearch.value.length = kLength;
      orderSearch.value.start = start;
      orderSearch.value.IsFromMobileAPP = true;
      orderSearch.value.BranchId = KBranchId;
      orderSearch.value.OrderType = kOrderType;

      var role = jsonEncode(KUserRole.split(',')).toString();
      orderSearch.value.UserRole = role;
      var response;
      if (kOrderType != 'SubOrder') {
        response = await appService.SaveData('Order',
            'GetOrderList?userrole=$KUserRole', orderSearch.value.toJson());
      } else {
        orderSearch.value.CommonSearch = orderSearch.value.QuickSearch;
        var jsonValue = orderSearch.value.toJson();
        response = await appService.SaveData(
            'Order', 'GetSubOrderList?userrole=$KUserRole', jsonValue);
      }
      if (response != null) {
        start += kLength;
        draw += 1;
        totalRecords = response['recordsFiltered'];
        var addToList = List<OrderListModel>.from(
            response['data'].map((x) => OrderListModel.fromJson(x)));
        String? amt = '0.00';
        for (var item in addToList) {
          if (!IsNullOrEmpty(item.QuotationNo)) {
            List<String> splitPoName = (item.QuotationNo ?? '').split('||NR');
            if (splitPoName.isNotEmpty) {
              item.QuotationNo = splitPoName[0];
            }
            if (splitPoName.length > 1) {
              amt = double.tryParse(splitPoName[1])?.toPrecision(2).toString();
            }
          }
          if ((item.TotalAmount ?? 0.00) == 0.00) {
            item.TotalAmount = double.tryParse(amt ?? '0.00');
          }

          item.OrderAssignees = item.OrderAssignees.value.toLowerCase();
          var readOnlyflg = false;
          var tempAssigntoList = [];
          for (var asignee in item.OrderAssignees.value.split(',')) {
            var temp = asignee.split('//');
            if (temp.length > 1) {
              tempAssigntoList.add(temp[1]);
            }
          }
          if ((tempAssigntoList.contains(KUserId.toLowerCase())) ||
              (item.CreatedBy.hasValue &&
                  item.CreatedBy.value.toLowerCase() ==
                      KUserId.toLowerCase()) ||
              hasRole('Administrator')) {
            readOnlyflg = true;
          }
          if (item.IsDisableFields != true &&
              !readOnlyflg == true &&
              enableReadonlyScreens == true) {
            item.IsDisableFields = true;
          }
        }

        if (callback != null) {
          callback(addToList);
        } else {
          orderList.addAll(addToList);
          orderList.refresh();
        }
        KIsLoading.value = false;
      }
    } catch (ex) {
      KIsLoading.value = false;
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
  }

  onListItemTap(id) async {
    var map = {'Id': id};
    await Get.toNamed(Routes.VIEW_ORDER, arguments: map);
    await search();
  }

  getProductLineByUser() async {
    try {
      advanceSearchLoading.value = true;

      var response =
          await appService.GetDetailsWithoutId('Order', 'GetProductLineByUser');
      if (response != null) {
        productLine.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        if (productLine.length == 1) {
          orderSearch.value.ProductCategory = productLine.first.Id;
        }
        advanceSearchLoading.value = false;
        update();
      }
    } catch (ex) {
      advanceSearchLoading.value = false;

      rethrow;
    }
  }

  getOrderStatusById() async {
    advanceSearchLoading.value = true;
    try {
      var response = await appService.GetDetailsWithoutId(
          'Lead',
          'GetLeadStatusById'
              '?ProcessLineId=${orderSearch.value.ProductCategory ?? ''}'
              '&ProcessFor=$kOrderType'
              '&OrderId=null'
              '&ProcessStatusType=Status'
              '&CategoryId=${orderSearch.value.CategoryId ?? ''}'
              '&SubCategoryId=${orderSearch.value.SubCategoryId ?? ''}'
              '&IsFromList=${true}');

      if (response != null) {
        statusList.clear();
        processStatusView.value = List<LeadStatusViewModel>.from(
            response.map((x) => LeadStatusViewModel.fromJson(x)));
        for (var item in processStatusView) {
          statusList.add(item.Name.toString());
        }
      }
    } catch (ex) {
      advanceSearchLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
    statusList.refresh();
    update();
    advanceSearchLoading.value = false;
  }

  getCategorybyProductLineUser(id) async {
    try {
      advanceSearchLoading.value = true;

      if (kOrderType != 'SubOrder') {
        categoryList.clear();
        categoryList.value =
            allCategoryList.where((p0) => p0.ParentId == id).toList();
      } else {
        var response = await appService.GetDetailsById(
            'Lead', 'GetCategorybyProductLineId', id);
        if (response != null) {
          categoryList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
      }
      if (!IsNullOrEmpty(orderSearch.value.CategoryId)) {
        await getLookupDataByParentId();
      }
      showCategoryDropDown.value = true;
      showSubCategoryDropDown.value = false;
      advanceSearchLoading.value = false;
      KIsLoading.value = false;
      categoryList.refresh();
    } catch (ex) {
      advanceSearchLoading.value = false;
      KIsLoading.value = false;
      rethrow;
    }
  }

  getLookupDataByParentId() async {
    try {
      advanceSearchLoading.value = true;
      KIsLoading.value = true;
      if (kOrderType != 'SubOrder') {
        subCategoryList.clear();
        subCategoryList.value = allSubcategoryList
            .where((p0) => p0.ParentId == orderSearch.value.CategoryId)
            .toList();
        subCategoryList.refresh();
      } else {
        var response = await appService.GetDetailsWithoutId('LookUp',
            'GetLookupDataByParentId?Id=${orderSearch.value.CategoryId}');
        if (response != null) {
          subCategoryList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
      }
      showCategoryDropDown.value = true;
      showSubCategoryDropDown.value = true;
      advanceSearchLoading.value = false;
      KIsLoading.value = false;
      update();
    } catch (ex) {
      advanceSearchLoading.value = false;
      KIsLoading.value = false;
      rethrow;
    }
  }

  clearSearch() async {
    totalRecords = 0;
    start = 0;
    orderSearch.value = OrderSearch();
    categoryList.clear();
    subCategoryList.clear();
    processList.clear();
    getOrderStatusById();
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
    await getOrderList(callback: (addToList) {
      orderList.clear();
      orderList.addAll(addToList);
    });
    update();
  }

  editOrder(id) async {
    Map? arguments = {
      'OrderId': id.toString(),
      'FromListing': 'true',
    };
    if (IsNullOrEmpty(id)) {
      arguments = null;
    }
    await Get.toNamed(Routes.EditOrder, arguments: arguments);
    KProjectId.value = '';
    KBasicInfoId.value = '';
    await search();
  }

  search() async {
    // await Future.delayed(const Duration(milliseconds: 500), () async {
    totalRecords = 0;
    start = 0;
    orderList.clear();
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
    await getOrderList(callback: (addToList) {
      orderList.clear();
      orderList.addAll(addToList);
      orderList.refresh();
    });
    // });
  }

  setRights() {
    //TODO: add Rights here
    String lettersSC = '';
    if (kOrderType == 'Quotation') {
      screenCode = 'QUO_BASIC_INFO';
      lettersSC = 'QUO_LETTERS';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_BASIC_INFO';
      lettersSC = 'CUST_ORDER_LETTER';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_BASIC_INFO';
      lettersSC = 'CUST_ORDER_LETTER';
    } else if (kOrderType == 'SubOrder') {
      // screenCode = 'BENEFICIARY_BASIC'; // this will be enable Edit case for beneficiary
      lettersSC = 'BENEFICIARY_LETTER';
    } else if (kOrderType == 'PURC_BASIC') {
      // screenCode = 'BENEFICIARY_BASIC';// this will be enable Edit case for PurchaseOrder
      lettersSC = 'PURC_LETTERS';
    }
    sendLetterRight = checkRightWithVisibility(kOrderType, lettersSC, 'VIEW');
  }

  getWorkOrderList() async {
    try {
      var response = await appService.GetDetailsById(
          'Order', 'GetWorkOrderNumber', KBranchId);
      if (response != null) {
        workOrderList.value = List<WorkOrderNumber>.from(
            response.map((e) => WorkOrderNumber.fromJson(e)));
      }
      workOrderList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getProjectList() async {
    try {
      var response = await appService.GetDetailsByFourParam(
          'Order', 'GetOrderNoList', null, KBranchId, 'CustomerOrder', null);
      if (response != null) {
        projectList.value = List<OrderNoList>.from(
            response.map((e) => OrderNoList.fromJson(e)));
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getAllDropDownList() async {
    try {
      DropdownSearch search = DropdownSearch();
      search.BranchId = KBranchId;
      search.Type = kOrderType;
      search.UserRole = jsonEncode(KUserRole.split(','));
      var response = await appService.SaveData(
          'Lead', 'GetLeadDropDownList', search.toJson());
      if (response != null) {
        var allDropdownList = DropDownDataList.fromJson(response);
        allCategoryList.value = (allDropdownList.CategoryList ?? []);
        allSubcategoryList.value = (allDropdownList.SubCategoryList ?? []);
        advanceSearchLoading.value = true;
        billingCompanyList.value = (allDropdownList.BillingCompanyList ?? []);
        billingCompanyList.refresh();
        advanceSearchLoading.value = false;
      } else {
        throw Exception('Response is null');
      }
      var item = DropdownList();
      item.Id = '3';
      item.Name = 'Completed';
      processStatus.add(item);
      item = DropdownList();
      item.Id = '2';
      item.Name = 'Inprogress';
      processStatus.add(item);
      item = DropdownList();
      item.Id = '1';
      item.Name = 'Pending';
      processStatus.add(item);
      processStatus.refresh();

      item = DropdownList();
      item.Id = '1';
      item.Name = 'PurchaseOrder';
      poType.add(item);
      item = DropdownList();
      item.Id = '2';
      item.Name = 'Work Order';
      poType.add(item);
      poType.refresh();

      // $scope.LeadQualityData = $scope.LeadDropDownList.LeadQualityList;
      // $scope.LeadSourceData = $scope.LeadDropDownList.LeadSourceList;
      // $scope.ContractorUsers = $scope.LeadDropDownList.ContractorList;
      // $scope.SearchAssignUserList = $scope.LeadDropDownList.OwnerList;
      // $scope.SearchBillingCompany = $scope.LeadDropDownList.BillingCompanyList;
      // $scope.ProgressStatus = $scope.LeadDropDownList.ProgressStatus;
    } catch (e) {
      rethrow;
    }
  }

  getProcessList() async {
    try {
      orderSearch.value.ProcessIds = [];
      processList.clear();
      var response = await appService.GetDetailsWithoutId('Order',
          'CheckProcessTabByProductLine/?ProcessLineId=${orderSearch.value.ProductCategory ?? ''}&ProcessFor=$kOrderType&OrderId=&ProcessStatusType=Stage&Role=${jsonEncode(KUserRole.split(','))}&CategoryId=${orderSearch.value.CategoryId ?? ''}&SubCategoryId=${orderSearch.value.SubCategoryId ?? ''}');
      if (response != null) {
        for (var item in response as List) {
          var itemAdd = DropdownList();
          itemAdd.Id = item['ProcessStatusId'];
          itemAdd.Name = item['Name'];
          processList.add(itemAdd);
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    processList.refresh();
    update();
  }

  getValuesFromLocalStorage() async {
    try {
      var cookiesStringValue =
          await localStorage.getItem('EnableReadonlyScreens');
      if (cookiesStringValue.hasValue &&
          cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
        enableReadonlyScreens = true;
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
  }
}
