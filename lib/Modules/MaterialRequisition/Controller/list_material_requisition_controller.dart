import 'dart:convert';

import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

class MaterialRequisitionListController extends GetxController {
  late APIRepository appServices;
  late Storage localStorage;
  RxList<MaterialRequisitionList> listMR = <MaterialRequisitionList>[].obs;
  int start = 0;
  Rx<MaterialReqSearch> searchMR = MaterialReqSearch().obs;
  int totalRecords = 0;

  RxList<IDValuePair> productLineList = <IDValuePair>[].obs,
      subCategoryList = <IDValuePair>[].obs,
      categoryList = <IDValuePair>[].obs,
      statusList = <IDValuePair>[].obs;
  List<IDValuePair> allCategoryList = [];

  int draw = 0;
  RxBool isPLCCSCLoading = false.obs;
  // #region Controller specific methods
  @override
  void onInit() {
    appServices = APIRepository();
    localStorage = Storage();
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    try {
      await search();
      await getProductLineData();
      await getMrStatus(null, false);
    } catch (ex) {
      showToastMessage('Error while fetching data', Type: 2);
      Get.back();
    }
    super.onReady();
  }

  void onDispose() async {
    Get.delete<MaterialRequisitionListController>();
    super.onDelete();
  }

  // #endregion

// #region Listing Methods
  search() async {
    start = 0;
    totalRecords = 0;

    listMR.clear();
    await getMaterialRequisitionList(callback: (addToList) {
      listMR.clear();
      listMR.addAll(addToList);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getMaterialRequisitionList();
    }
  }

  getMaterialRequisitionList({Function? callback}) async {
    KIsLoading.value = true;
    try {
      draw++;
      searchMR.value.start = start;
      searchMR.value.length = kLength;
      searchMR.value.draw = draw.toString();
      searchMR.value.BranchId = KBranchId;

      var response = await appServices.SaveData('MaterialRequisition',
          'GetMaterialRequisitionList', searchMR.toJson());
      if (response != null) {
        totalRecords = response['recordsFiltered'];
        start += kLength;
        var addToList = List<MaterialRequisitionList>.from(
          response['data'].map((x) => MaterialRequisitionList.fromJson(x)),
        );

        for (var item in addToList) {
          if (item.OrderName.hasValue) {
            if (item.OrderName.value.contains('<b>')) {
              var list = item.OrderName.value.split('</b>');
              if (list.length > 1) {
                item.OrderName = list[1].trim();
                item.BoldOrderName = list[0].replaceAll('<b>', '').trim();
              }
              // item.OrderName!.replaceAll('<b>', '').replaceAll('</b>', '');
            }
          }
        }
        if (callback != null) {
          callback(addToList);
        } else {
          listMR.addAll(addToList);
        }
      }
    } catch (ex) {
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    } finally {
      KIsLoading.value = false;
    }
  }

  clearSearchData() async {
    searchMR.value = MaterialReqSearch();
    await search();
    update();
  }

  // #endregion
  getProductLineData() async {
    try {
      categoryList.clear();
      subCategoryList.clear();
      var productLines =
          json.decode(await localStorage.getItem('UserProductLines'));

      if (productLines != null && productLines.length > 0) {
        productLineList.value = List<IDValuePair>.from(
            productLines.map((x) => IDValuePair.fromJson(x)));
      }
      if (productLineList.length == 1) {
        searchMR.value.ProductLineId = productLineList.first.Id;
        await onChangeProductLine(searchMR.value.ProductLineId);
      }
    } catch (ex) {
      InsertLog(ex);
    } finally {
      productLineList.refresh();
      update();
    }
  }

  onChangeProductLine(String? id) async {
    KIsLoading.value = true;
    isPLCCSCLoading.value = true;
    try {
      var finaltempCategoryList = <IDValuePair>[];
      var response = await appServices.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Category');
      if (response != null) {
        allCategoryList = List<IDValuePair>.from(
            response.map((e) => IDValuePair.fromJson(e)));
        if (id.hasValue) {
          var response1 = await appServices.GetDetailsWithoutId(
              'CommonHR', 'GetUserWiseCategoryList');

          if (response1 != null) {
            var tempcategory = List<UserCategories>.from(
                response1.map((e) => UserCategories.fromJson(e)));

            for (var category in allCategoryList) {
              var temp = tempcategory
                  .where((element) => element.CategoryId == category.Id)
                  .toList();
              if (temp.isNotEmpty) {
                finaltempCategoryList.add(category);
              }
            }
          }
          categoryList.value = finaltempCategoryList
              .where((element) => element.ParentId == id)
              .toList();
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      categoryList.refresh();
      KIsLoading.value = false;
      isPLCCSCLoading.value = false;
    }
  }

  onCategoryChange(categoryId) async {
    isPLCCSCLoading.value = true;
    KIsLoading.value = true;
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      subCategoryList.value =
          allCategoryList.where((p0) => p0.ParentId == categoryId).toList();
    } catch (e) {
      InsertLog(e);
    } finally {
      subCategoryList.refresh();
      KIsLoading.value = false;
      isPLCCSCLoading.value = false;
    }
  }

  getMrStatus(defaultsetatus, checkApprovalWorkflow) async {
    KIsLoading.value = true;
    isPLCCSCLoading.value = true;
    /* CHECK APPROVAL IS EXIST OR NOT FOR MR
          EXIST APPROVAL WORKFLOW THAN CREATE MR WITH NEW STATUS
          APPROVAL WORKFLOW NOT EXIST THAN CREATE MR WITH APPROVED STATUS
          */

    try {
      var response = await appServices.GetDetailsById(
          'MaterialRequisition', 'GetStatus', KBranchId);

      if (response != null) {
        statusList.value = List<IDValuePair>.from(
            response['MrStatus'].map((e) => IDValuePair.fromJson(e)));
        for (var status in statusList) {
          status.Id = status.Name;
        }
        // var mrApprovalWorkflowCount = response['MrApprovalWorkflowCount'] ?? '';
        // if (defaultsetatus) {
        //   searchMR.value.Status = defaultsetatus;
        // } else {
        //   IDValuePair? statusName;
        //   if (checkApprovalWorkflow && mrApprovalWorkflowCount == 0) {
        //     statusName = statusList.firstWhereOrNull((element) =>
        //         element.Name.toLowerCase() == 'approved' ||
        //         element.Name.toLowerCase() == 'approve');
        //   } else {
        //     statusName = statusList.firstWhereOrNull(
        //         (element) => element.Name.toLowerCase() == 'new');
        //   }
        //   if (statusName != null) {
        //     searchMR.value.Status = statusName.Id;
        //   }
        // }
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      statusList.refresh();
      KIsLoading.value = false;
      isPLCCSCLoading.value = false;
    }
  }
}
