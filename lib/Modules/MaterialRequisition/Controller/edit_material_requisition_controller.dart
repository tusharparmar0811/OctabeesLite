import 'dart:convert';

import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

class EditMaterialRequisitionController extends GetxController {
  late APIRepository appServices;
  late Storage localStorage;
  Rx<MaterialRequisitionList> materialrequisition =
      MaterialRequisitionList().obs;
  RxList<RequestedProductList> productList = <RequestedProductList>[].obs;
  LastApprovalDetailsModel approvalDetails = LastApprovalDetailsModel();
  String? showCheckMark = '';
  RxList<IDValuePair> productLineList = <IDValuePair>[].obs,
      subCategoryList = <IDValuePair>[].obs,
      categoryList = <IDValuePair>[].obs,
      statusList = <IDValuePair>[].obs,
      locationList = <IDValuePair>[].obs;
  List<IDValuePair> allCategoryList = [];
  RxBool initLoading = true.obs,
      isPLCCSCLoading = false.obs,
      updateLocation = false.obs;
  RxList<WareHouseList> warehouseList = <WareHouseList>[].obs;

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
      // This code is for main MR To Edit/new which is incomplete and Dharmesh did not Require this functionality in mobile
      Get.back();
      var arguments = Get.arguments;
      if (arguments != null && arguments is Map) {
        KBasicInfoId.value = arguments['Id'];
      }

      if (KBasicInfoId.isEmpty) {
        await getMrStatus(null, true);
      } else {
        await onEditCall();
      }
      await getProductLineData();
    } catch (ex) {
      showToastMessage('Error while fetching data', Type: 2);
      Get.back();
    } finally {
      initLoading.value = false;
      KIsLoading.value = false;
    }
    super.onReady();
  }

  void onDispose() async {
    Get.delete<EditMaterialRequisitionController>();
    super.onDelete();
  }
  // #endregion

  onEditCall() async {
    await getRequestedProducts();
  }

  getRequestedProducts() async {
    KIsLoading.value = true;

    try {
      var response = await appServices.GetDetailsByTwoParam(
          'MaterialRequisition',
          'GetRequestedProducts',
          KBasicInfoId.toString(),
          'MaterialRequisition');
      if (response != null) {
        var decodedJson = GetRequestedProducts.fromJson(response);
        materialrequisition.value = decodedJson.MaterialRequest!;
        productList.value = decodedJson.RequestedProduct ?? [];
        approvalDetails = decodedJson.LastApprovalDetails!;
        showCheckMark = decodedJson.SelectedCheckBox;

        await getMrStatus(materialrequisition.value.Status, false);
        await getWarehouseList();
      }
    } on Exception catch (e) {
      InsertLog(e);
      rethrow;
    } finally {
      materialrequisition.refresh();
      productList.refresh();
      KIsLoading.value = false;
    }
  }

  getMrStatus(String? defaultsetatus, bool checkApprovalWorkflow) async {
    KIsLoading.value = true;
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

        var mrApprovalWorkflowCount = response['MrApprovalWorkflowCount'] ?? '';
        if (defaultsetatus != null) {
          materialrequisition.value.Status = defaultsetatus;
        } else {
          IDValuePair? statusName;
          if (checkApprovalWorkflow && mrApprovalWorkflowCount == 0) {
            statusName = statusList.firstWhereOrNull((element) =>
                element.Name.toLowerCase() == 'approved' ||
                element.Name.toLowerCase() == 'approve');
          } else {
            statusName = statusList.firstWhereOrNull(
                (element) => element.Name.toLowerCase() == 'new');
          }
          if (statusName != null) {
            materialrequisition.value.Status = statusName.Id;
          }
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      statusList.refresh();
      KIsLoading.value = false;
    }
  }

  getProductLineData() async {
    //made same changed to listing MR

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
        materialrequisition.value.ProductLineId = productLineList.first.Id;
      }
      if (materialrequisition.value.ProductLineId.hasValue) {
        await onChangeProductLine(materialrequisition.value.ProductLineId);
      }
    } catch (ex) {
      InsertLog(ex);
    } finally {
      productLineList.refresh();
      update();
    }
  }

  onChangeProductLine(String? id) async {
    //made same changed to listing MR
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
      if (materialrequisition.value.CategoryId.hasValue) {
        await onCategoryChange(materialrequisition.value.CategoryId);
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      categoryList.refresh();
      KIsLoading.value = false;
      isPLCCSCLoading.value = false;
    }
  }

  onCategoryChange(String? categoryId) async {
    //made same changed to listing MR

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

  getWarehouseList() async {
    try {
      var response = await appServices.GetDetailsWithoutId('BillingProduct',
          'GetWarehouseData?BranchId=$KBranchId&OrderId=$KBasicInfoId&Module=MaterialRequisition&IsShowAllSiteWH=');
      if (response != null) {
        warehouseList.value = List<WareHouseList>.from(
            response.map((e) => WareHouseList.fromJson(e)));
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
  }

  getLocation(bool checkStock) async {
    KIsLoading.value = true;
    updateLocation.value = true;
    try {
      if (materialrequisition.value.WarehouseId.hasValue) {
        var p1 = await appServices.GetDetailsById('WarehouseLocation',
            'GetLocationbyWarehouseId', materialrequisition.value.WarehouseId);

        if (p1 != null) {
          locationList.value =
              List<IDValuePair>.from(p1.map((e) => IDValuePair.fromJson(e)));
          if (locationList.isNotEmpty) {
            if (locationList.length == 1) {
              materialrequisition.value.WarehouseLocationId =
                  locationList[0].Id;
            } else {
              for (var value1 in locationList) {
                if (value1.IsDefaultLocation.value) {
                  materialrequisition.value.WarehouseLocationId = value1.Id;
                }
              }
            }
            if (materialrequisition.value.WarehouseLocationId.hasValue &&
                checkStock) {
              // TODO: need to generate this

              // checkAvailabilityOfProduct();
            }
          }
        } else {
          locationList.clear();
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      locationList.refresh();
      KIsLoading.value = false;
      updateLocation.value = false;
    }
  }
}
