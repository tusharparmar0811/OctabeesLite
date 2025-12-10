import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

import '../../Others/common_widgets.dart';

class InventoryController extends GetxController {
  late APIRepository appServices;
  late Storage localStorage;
  String projectOwner = '', projectNo = '';
  Rx<InventorySearch> inventorySearch = InventorySearch().obs;

  RxString operation = ''.obs; // this var used for edit screen
  RxString parentModuleName = 'Inventory'.obs;
  String receiveMaterialBy = '';
  Rx<InventoryEditDetail> invDetails = InventoryEditDetail().obs;
  RxList<InventoryViewModelVM> challanAndPOList = <InventoryViewModelVM>[].obs;
  RxBool isSiteWHAvailable = false.obs;
  var order = OrderListModel();

  var inventoryDetails = <BillingInventoryViewModel>[].obs,
      groupWiseProductList = <BillingInventoryViewModel>[].obs;
  var orderProductList =
      <BillingInventoryProductListModel>[]; // this is used for searching ProductVarianet in Inventory tab
  RxBool isGroupWiseProduct = false.obs;
  RxList<OrderNoList> invProjectList = <OrderNoList>[].obs;
  @override
  void onInit() {
    KProjectId.value = '';
    appServices = APIRepository();
    localStorage = Storage();

    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      String? temp = arguments['ParentModuleName'] as String?;
      if (temp != null) parentModuleName.value = temp;
      // KProjectId.value = arguments['ProjectId'] ?? '';
      if ((arguments['OrderDetails'] ?? '') != '') {
        var jsonOrder = arguments['OrderDetails'];
        order = OrderListModel.fromJson(jsonOrder);
        projectNo = order.OrderPrefixNo.value;
        projectOwner = order.CompanyName.value;
      }
    }

    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = false;
    await checkSiteWarehouse();
    await getOrderNoList();
    super.onReady();
  }

  @override
  void onClose() {
    KProjectId.value = '';
    super.onClose();
  }

  /// this method returns the KBasicInfoId as of now <br/> because KProjectId will be used when user select Project while navigating from Layout>materials <br/> --implementation pending
  String checkAndReturnId() {
    return KProjectId.isEmpty ? KBasicInfoId.string : KProjectId.string;
  }

  searchReceiveMaterial({String? number}) async {
    KIsLoading.value = true;
    try {
      challanAndPOList.clear();
      challanAndPOList.refresh();
      var search = VerifyNumberForReceiveMaterials();
      search.Number = number.isEmpty ? null : number;
      search.ReferenceId = checkAndReturnId();
      search.Type = receiveMaterialBy;
      search.InventoryStatus = 2;
      search.BranchId = KBranchId;
      search.LooseCheck = true;

      var response = await appServices.SaveData(
          'Order', 'GetReceivceInventoryDetailsbyNumbers', search.toJson());
      if (response != null) {
        challanAndPOList.value = List<InventoryViewModelVM>.from(
            response.map((x) => InventoryViewModelVM.fromJson(x)));
      }
    } catch (e) {
      showToastMessage('There is some error while fetching Data');
      InsertLog(e);
    }
    challanAndPOList.refresh();
    KIsLoading.value = false;
  }

  goToConsumeDetails() {
    var map = {
      'Operation': 'Consume',
      'Id': checkAndReturnId(),
      'ReceiveByType': 'Consume',
      'OrderDetails': order.toJson(),
    };
    Get.toNamed(Routes.InventoryDetails, arguments: map);
  }

  goToReturnDetails() {
    var map = {
      'Operation': 'Return',
      'Id': checkAndReturnId(),
      'ReceiveByType': 'Return',
      // 'WarehouseId':
      //     inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '',
    };
    Get.toNamed(Routes.InventoryDetails, arguments: map);
  }

  goToReturnNTransfterDetails() {
    var map = {
      'Operation': 'ReturnTransfer',
      'Id': checkAndReturnId(),
      'ReceiveByType': 'ReturnTransfer',
      // 'WarehouseId':
      //     inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '',
    };
    Get.toNamed(Routes.InventoryDetails, arguments: map);
  }

  mapPurchaseOrderWithPO(String poId, Map map) async {
    var response = await appServices.GetDetailsByTwoParam(
        'Order', 'MapPurchaseOrderWithPO', poId, checkAndReturnId());
    if (response == 'Success') {
      Get.back();
      showToastMessage('Purchase Order With Project Successfully', Type: 1);
      await Get.toNamed(Routes.InventoryDetails, arguments: map);
    } else {
      showToastMessage('Error While Mapping Purchase Order With Project');
    }
  }

  checkSiteWarehouse() async {
    try {
      String id = checkAndReturnId();
      if (id.isNotEmpty) {
        var response = await appServices.GetDetailsById(
            'Order', 'CheckSiteWarehouseAvailability', id);

        if (response != null) {
          if (response == true) {
            isSiteWHAvailable.value = true;
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getBillingInventoryById({VoidCallback? callback}) async {
    try {
      KIsLoading.value = true;
      var response = await appServices.GetDetailsWithoutId('BillingProduct',
          'GetBillingInventoryById?ReferenceId=${KBasicInfoId.value}&ProductId=${order.ProductId}&CostingsGroupsId=${order.CostingsGroupsId}&Status=${order.SearchInventoryStatus ?? ""}');
      if (response != null) {
        var productLists = List<BillingInventoryViewModel>.from(
            response.map((x) => BillingInventoryViewModel.fromJson(x)));
        await setBillingInventory(productLists);
        var emptylist = groupWiseProductList
            .where((element) =>
                element.CostingsGroupsId ==
                '00000000-0000-0000-0000-000000000000')
            .toList();

        // for (var emptyitems in emptylist) {
        //   groupWiseProductList.remove(emptyitems);
        // }
// this code merge the Group name and lists
        List<BillingInventoryViewModel> tempList = [];
        for (var item in groupWiseProductList) {
          item.IsaGroup = true;
          tempList.add(item);
          for (var item1 in item.GroupWiseProductdatas ?? []) {
            tempList.add(item1);
          }
        }
        if (isGroupWiseProduct.isTrue) {
          inventoryDetails.clear();
          inventoryDetails.addAllIf(inventoryDetails.isEmpty, tempList);
        }
        // if (invlengData == 0) {
        //   if (ProjectLoadBOM.toLowerCase() == 'true') {
        //     GETLoadProductBOM(ReferenceId, Order.ProductLineId);
        //   }
        // }
        inventoryDetails.refresh();
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }

  setBillingInventory(List<BillingInventoryViewModel> data) async {
    try {
      var billingInventoryWiseApproval =
          await localStorage.getItem('BillingInventoryWiseApproval');
      if (order.ProductId.hasValue) {
        orderProductList.clear();
      }

      if (data.isNotEmpty) {
        inventoryDetails.value = data;

        // #region check `isBOMSubmitted` or not to show approve and reject Button in web
        bool isBOMSubmitted =
            false; // Ik this is a dead code but it is used in show approve and reject Button in HTML Web so i kept it as it is

        if (billingInventoryWiseApproval == 'true') {
          var dataSubmitted = inventoryDetails
              .where((element) => element.IsSubmitted == true)
              .toList();
          var dataApproved = inventoryDetails
              .where((element) => element.StatusName == 'Approved')
              .toList();
          var dataRejected = inventoryDetails
              .where((element) => element.StatusName == 'Rejected')
              .toList();

          if (dataSubmitted.isNotEmpty) {
            isBOMSubmitted = true;
          } else {
            isBOMSubmitted = false;
          }

          var aprRejCount = dataApproved.length + dataRejected.length;
          if (aprRejCount == dataSubmitted.length) {
            isBOMSubmitted = false;
          }
        } else {
          //BOMSubmitted = InventoryDetails[0].IsSubmitted;
          var data = inventoryDetails
              .where((element) => element.IsSubmitted == true)
              .toList();
          if (data.isNotEmpty) {
            isBOMSubmitted = true;
          } else {
            isBOMSubmitted = false;
          }
        }

        // #endregion

        if (order.ProductId == null) {
          orderProductList =
              inventoryDetails[0].BillingInventoryProductList ?? [];
        }
        // if (order.CostingsGroupsId != '00000000-0000-0000-0000-000000000000' ||
        //     order.CostingsGroupsId == '00000000-0000-0000-0000-000000000000') {
        groupWiseProductList.clear();
        if (groupWiseProductList.isEmpty) {
          var data = BillingInventoryViewModel();
          data.GroupSrNo = 500;
          data.GroupName = 'Other';
          data.CostingsGroupsId = '00000000-0000-0000-0000-000000000000';
          groupWiseProductList.add(data);
        }
        // }

        isGroupWiseProduct.value = false;
        var groupWiseProductdatas =
            inventoryDetails.where((x) => x.CostingsGroupsId != null).toList();

        if (groupWiseProductdatas.isNotEmpty) {
          isGroupWiseProduct.value = true;
        }
        if (order.CostingsGroupsId == '00000000-0000-0000-0000-000000000000') {
          isGroupWiseProduct.value = true;
        }
        for (var index = 0; index < inventoryDetails.length; index++) {
          var currentObj = inventoryDetails[index];
          currentObj.Quantity = ((parseFloat(currentObj.Quantity))
              .toFixed(currentObj.UOMDecimalPoint));
          // currentObj.tempQuantity = currentObj.Quantity;

          if (currentObj.UnitConversionUOM.hasValue &&
              currentObj.UnitOfMeasurementstring.hasValue &&
              currentObj.UnitConversionUOM.toLowerCase() !=
                  currentObj.UnitOfMeasurementstring.toLowerCase() &&
              order.OrderType == 'CustomerOrder') {
            currentObj.Quantity = (parseFloat(currentObj.Quantity) /
                    parseFloat(currentObj.UnitConversionQty))
                .toFixed(currentObj.UOMDecimalPoint);
            var copyUnitConversionUOM = currentObj.UnitConversionUOM;
            currentObj.UnitConversionUOM = currentObj.UnitOfMeasurementstring;
            currentObj.UnitOfMeasurementstring = copyUnitConversionUOM;

            var copyUnitConversionId = currentObj.UnitConversionId;
            currentObj.UnitConversionId = currentObj.ProductUOMId;
            currentObj.ProductUOMId = copyUnitConversionId;
          }
          // if (currentObj.Rate != 0 && currentObj.Id != null) {
          //     invTotalAmount = invTotalAmount + (parseFloat(currentObj.Quantity) * parseFloat(currentObj.Rate));
          // }

          if (currentObj.Rate != null) {
            currentObj.Rate = currentObj.Rate.toFixed(2);
          }

          // currentObj.searchStr = currentObj.ProductName;
          currentObj.ProductAttributeVariantId = currentObj.ProductVariantId;

          // #region not required as the it do not affect the out functionality
          // try {
          //     if (currentObj.ProductVariantId.hasValue) {
          //         var MoProduceData = $filter('filter')(MoProduceData, { ProductVariantId: currentObj.ProductVariantId }, true);
          //         if (MoProduceData) {
          //             angular.forEach(MoProduceData, function (value, key) {
          //                 value.BookQty = currentObj.BookQty;
          //                 value.MOQty = currentObj.MOQty;
          //             })
          //             if (!$$phase) {
          //                 $apply();
          //             }
          //         }
          //     }
          // }
          // catch (e) {
          //     InsertLog(e);
          // }
          // #endregion

          currentObj.BookedQty = ((parseFloat(currentObj.BookQty))
              .toFixed(currentObj.UOMDecimalPoint));
          if (currentObj.DispatchedQty.value > 0) {
            currentObj.TotalUse =
                (currentObj.DispatchedQty.value - currentObj.ReturnedQty.value);
          } else if (currentObj.ConsumedQty.value > 0 &&
              currentObj.DispatchedQty == 0) {
            currentObj.TotalUse = (currentObj.ConsumedQty);
          } else {
            currentObj.TotalUse = 0;
          }
          currentObj.UnitOfMeasurementstring =
              currentObj.UnitOfMeasurementstring;
          currentObj.UnitConversionUOM = currentObj.UnitConversionUOM;
          currentObj.PendingPurchasedQty = currentObj.RequestedQty.value -
              currentObj.TotalPurchaseQuantity.value;
          if (currentObj.PendingPurchasedQty.value < 0) {
            currentObj.PendingPurchasedQty = 0;
          }

          currentObj.PendingConsumeQty = currentObj.TotalPoReceivedQty.value -
              currentObj.ConsumedQty.value;
          if (currentObj.PendingConsumeQty.value < 0) {
            currentObj.PendingConsumeQty = 0;
          }

          if (order.OrderType == 'CustomerOrder' && isGroupWiseProduct.isTrue) {
            currentObj.Index = index;
            if (groupWiseProductList.isNotEmpty &&
                currentObj.CostingsGroupsId != null) {
              var checkdata = groupWiseProductList
                  .where((element) =>
                      element.CostingsGroupsId == currentObj.CostingsGroupsId)
                  .toList();
              if (checkdata.isEmpty) {
                var data = BillingInventoryViewModel();
                data.GroupSrNo = currentObj.GroupSrNo;
                data.GroupName = currentObj.GroupName;
                data.CostingsGroupsId = currentObj.CostingsGroupsId;
                groupWiseProductList.add(data);
              }
            }
          }
        }
        // InventoryChange(IsInventorySave); //this method is only used in web to calculate inventory total

        if (groupWiseProductList.isNotEmpty) {
          for (var index = 0; index < groupWiseProductList.length; index++) {
            var currentObj = groupWiseProductList[index];
            if (currentObj.CostingsGroupsId ==
                '00000000-0000-0000-0000-000000000000') {
              currentObj.GroupWiseProductdatas = inventoryDetails
                  .where((element) => element.CostingsGroupsId == null || element.CostingsGroupsId == '00000000-0000-0000-0000-000000000000')
                  .toList();

              for (var value in currentObj.GroupWiseProductdatas ??
                  <BillingInventoryViewModel>[]) {
                value.CostingsGroupsId = '00000000-0000-0000-0000-000000000000';
              }
            } else {
              currentObj.GroupWiseProductdatas = inventoryDetails
                  .where((element) =>
                      element.CostingsGroupsId == currentObj.CostingsGroupsId)
                  .toList();
            }
          }
        }
      } else {
        if (inventoryDetails.isEmpty) {
          /* AddNewInventory();*/
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
  }

  goToMRDetails() {
    var map = {
      'Operation': 'MaterialRequisition',
      'Id': checkAndReturnId(),
      'ReceiveByType': 'MaterialRequisition',
      'OrderDetails': order.toJson(),
      // 'WarehouseId':
      //     inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '',
    };
    Get.toNamed(Routes.InventoryDetails, arguments: map);
  }

  getOrderNoList() async {
    var response = await appServices.GetDetailsWithoutId('Order',
        'GetOrderNoList?Id=$KUserId&param_1=$KBranchId&param_2=CustomerOrder');
    invProjectList.value =
        List<OrderNoList>.from(response.map((x) => OrderNoList.fromJson(x)));

    for (var element in invProjectList) {
      element.Name = element.OrderNo;
    }
  }
}
