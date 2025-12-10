import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

class CustomerListController extends GetxController {
  // #region Define all the Variables here
  final TextEditingController quickSearch = TextEditingController();
  RxList<EntityList> entityList = <EntityList>[].obs;
  RxList<DropdownList> productLineList = <DropdownList>[].obs;

  List<IDValuePair> allCategoryList = [],
      customerTypeList = [],
      keyCustomerList = [],
      sortBylist = [],
      sortOrderList = [],
      accountManagerList = [];
  RxList<IDValuePair> subCategoryList = <IDValuePair>[].obs,
      categoryList = <IDValuePair>[].obs;

  var entitySearch = EntitySearch().obs;
  RxBool clearQuickSearch = false.obs, isPLCCSCLoading = false.obs;
  late Storage localStorage;
  late APIRepository appService;
  var isLoading = false.obs;
  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  // #endregion

  // #region Controller realted Methods
  @override
  void onInit() async {
    localStorage = Storage();
    appService = APIRepository();
    super.onInit();
  }

  @override
  void onReady() async {
    isLoading.value = true;
    entitySearch.value.QuickSearch = null;
    clearQuickSearch.value = false;
    getAllSearchDropdown();
    await search();
    isLoading.value = false;
    _const.KIsLoading.value = false;

    super.onReady();
  }

  void onDispose() async {
    Get.delete<CustomerListController>();
    super.onDelete();
  }
  // #endregion

  // #region Listing Methods
  search() async {
    start = 0;
    totalRecords = 0;
    draw = 0;
    entityList.clear();
    await getEntityList(callback: (addToList) {
      entityList.clear();
      entityList.addAll(addToList);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getEntityList();
    }
  }

  getEntityList({Function? callback}) async {
    _const.KIsLoading.value = true;
    try {
      draw++;
      entitySearch.value.BranchId = _const.KBranchId;
      entitySearch.value.draw = draw.toString();
      entitySearch.value.start = start;
      entitySearch.value.length = _const.kLength;
      entitySearch.value.Role = _const.KUserRole;
      entitySearch.value.ISKEYCustomer = null;
      if (entitySearch.value.ISKEYCustomerString == 'Yes') {
        entitySearch.value.ISKEYCustomer = true;
      } else if (entitySearch.value.ISKEYCustomerString == 'No') {
        entitySearch.value.ISKEYCustomer = false;
      }
      var jsonvalue = entitySearch.value.toJson();
      if (entitySearch.value.CustomerType == 'ALL') {
        jsonvalue['CustomerType'] = null;
      }
      var response =
          await appService.SaveData('Entity', 'GetEntityList', jsonvalue);
      if (response != null) {
        totalRecords = response['recordsFiltered'];
        start += _const.kLength;
        var addToList = List<EntityList>.from(
          response['data'].map((x) => EntityList.fromJson(x)),
        );
        for (var element in addToList) {
          element.CustomerName = (element.CustomerName ?? '')
              .replaceAll('<b>', '')
              .replaceAll('</b>', '');
        }
        if (callback != null) {
          callback(addToList);
        } else {
          entityList.addAll(addToList);
        }
      }
    } catch (ex) {
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
    _const.KIsLoading.value = false;
  }

  onListItemTap(id) async {
    _const.KBasicInfoId.value = '';
    EntityList item = entityList.firstWhere((p0) => p0.Id == id);
    await Get.toNamed(Routes.ViewEntity, arguments: {
      'Id': id,
      'EntityType': 'Customer',
      'EntityList': item.toJson(),
    });
    // _const.KBasicInfoId.value = '';
    // await search();
  }
  // #endregion

  // #region Search related Methods
  clearSearchData() async {
    entitySearch.value = EntitySearch();
    entitySearch.value.CustomerType = 'Customer';
    entitySearch.value.EntityType = 'Customer';
    clearQuickSearch.value = false;
    quickSearch.clear();
    await search();
    update();
  }

  getAllSearchDropdown() async {
    // #region Customer Type manual fill
    var temp = IDValuePair();
    temp.Id = 'ALL';
    temp.Name = 'ALL';
    customerTypeList.add(temp);
    temp = IDValuePair();
    temp.Id = 'Customer';
    temp.Name = 'Customer';
    customerTypeList.add(temp);
    temp = IDValuePair();
    temp.Id = 'Prospect';
    temp.Name = 'Prospect';
    customerTypeList.add(temp);
    entitySearch.value.CustomerType = 'Customer';
    entitySearch.value.EntityType = 'Customer';
    // #endregion
    // #region Key Customer manual fill
    temp = IDValuePair();
    temp.Id = null;
    temp.Name = 'Select Key Customer';
    keyCustomerList.add(temp);
    temp = IDValuePair();
    temp.Id = 'Yes';
    temp.Name = 'Yes';
    keyCustomerList.add(temp);
    temp = IDValuePair();
    temp.Id = 'No';
    temp.Name = 'No';
    keyCustomerList.add(temp);
    // #endregion
    // #region Sort By List mannual List
    temp = IDValuePair();
    temp.Id = null;
    temp.Name = 'Select Sort by';
    sortBylist.add(temp);
    temp = IDValuePair();
    temp.Id = 'EntityCode';
    temp.Name = 'EntityCode #';
    sortBylist.add(temp);
    temp = IDValuePair();
    temp.Id = 'CreatedDate';
    temp.Name = 'Created Date';
    sortBylist.add(temp);
    temp.Id = 'UpdatedDate';
    temp.Name = 'Last Updated';
    sortBylist.add(temp);
// #endregion
    // #region sortBylist manual fill
    temp = IDValuePair();
    temp.Id = null;
    temp.Name = 'Select Sort Order';
    sortOrderList.add(temp);
    temp = IDValuePair();
    temp.Id = 'asc';
    temp.Name = 'Ascending';
    sortOrderList.add(temp);
    temp = IDValuePair();
    temp.Id = 'desc';
    temp.Name = 'Descending';
    sortOrderList.add(temp);
    // #endregion
    await getProductLine();
    await getAllCategoryList();
    await getAccountManagerList();
  }

  getProductLine() async {
    try {
      var productLines =
          json.decode(await localStorage.getItem('UserProductLines'));
      if (productLines != null && productLines.length > 0) {
        productLineList.value = List<DropdownList>.from(
            productLines.map((x) => DropdownList.fromJson(x)));
      }
      productLineList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getAllCategoryList() async {
    try {
      var _response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Category');
      if (_response != null) {
        allCategoryList = List<IDValuePair>.from(
            _response.map((e) => IDValuePair.fromJson(e)));
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  onChangeProductLine(String productLineId) {
    _const.KIsLoading.value = true;
    isPLCCSCLoading.value = true;
    entitySearch.value.ProductLineId = productLineId;

    try {
      entitySearch.value.CustomerCategoryId = null;
      categoryList.clear();
      entitySearch.value.CustomerSubCategoryId = null;
      subCategoryList.clear();
      categoryList.addAll(allCategoryList
          .where((element) => element.ParentId == productLineId)
          .toList());
    } catch (e) {
      InsertLog(e);
    }
    isPLCCSCLoading.value = false;
    _const.KIsLoading.value = false;
    categoryList.refresh();
    update();
  }

  onCategoryChange(IDValuePair val) {
    subCategoryList.clear();
    _const.KIsLoading.value = true;
    isPLCCSCLoading.value = true;
    try {
      entitySearch.value.CustomerCategoryId = val.Id;
      entitySearch.value.CustomerSubCategoryId = null;
      entitySearch.value.CustomerCategoryId = val.Id;
      subCategoryList.addAll(allCategoryList
          .where((element) => element.ParentId == val.Id)
          .toList());
    } catch (e) {
      InsertLog(e);
    }
    isPLCCSCLoading.value = false;
    _const.KIsLoading.value = false;
    subCategoryList.refresh();
    update();
    return null;
  }

  getAccountManagerList() async {
    try {
      var _response = await appService.GetDetailsById(
          'User', 'GetCustomerTaskUserList', null);
      accountManagerList =
          List<IDValuePair>.from(_response.map((e) => IDValuePair.fromJson(e)));
    } catch (e) {
      InsertLog(e);
    }
  }
// #endregion

}
