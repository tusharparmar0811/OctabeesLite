import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Authentication/View/login_view.dart';
import 'package:octabees/Modules/Materials/View/details_inventory_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

import '../../CommonModules/View/popup_project_view.dart';

class InventoryDetailsController extends GetxController {
  late APIRepository appService;
  String operation = '', orderId = '', receiveByType = '';
  Rx<InventoryEditDetail> inventoryDetails = InventoryEditDetail().obs;
  RxList<BillingProductListModel> productList = <BillingProductListModel>[].obs;

  /// used only for filter the products
  List<BillingProductListModel> fullPopupProductList = [];

  /// used for show,select products in poopup page
  RxList<BillingProductListModel> popupProductList =
      <BillingProductListModel>[].obs;

  RxList<WareHouseListVM> warehouseList = <WareHouseListVM>[].obs;
  RxList<IDValuePair> warehouseLocationList = <IDValuePair>[].obs;
  RxBool locationLoading = false.obs,
      showBatchPopupLoading = false.obs,
      isSiteWarehouseSelected = false.obs,
      showBatchType = false.obs,
      isSiteWarehouse = false.obs;
  RxString projectNo = ''.obs, poNumber = ''.obs, poName = ''.obs;
  InventoryViewModelVM challanData = InventoryViewModelVM();
  var consumeBatchNumberList = <ProductBatchNoBM>[].obs;
  RxList<WarehouseViewModel> toWarehouseList = <WarehouseViewModel>[].obs;
  int tempBOMApprovalCountValue = 0;
  String siteWareHouseId = '', isDefaultLocationId = '';
  String warehouseLabel = 'Warehouse'.tr;
  //used in MR screen
  RxList<Dropdown> openMRList = <Dropdown>[].obs;
  MaterialRequisitionBM materialRequisition = MaterialRequisitionBM();
  var modelMR = MaterialRequisitionModel().obs;
  OrderListModel order = OrderListModel();
  bool billingInventoryWiseApproval = false;
  RxList<GetEntityListVM> customerList = <GetEntityListVM>[].obs,
      vendorList = <GetEntityListVM>[].obs,
      contractorList = <GetEntityListVM>[].obs;
  List<ProductAttributeListModel> lastSearchedProductList = [];
  RxList<IDValuePair> listTransportationData = <IDValuePair>[].obs;
  bool isMandatoryStoreDriverNameVehicleNo = false;
  num positiveToleranceQty = 0.00;
  //
  @override
  void onInit() {
    try {
      appService = APIRepository();
      var arguments = Get.arguments;
      if (arguments != null && arguments is Map) {
        operation = arguments['Operation'] ?? '';
        orderId = arguments['Id'] ?? '';
        receiveByType = arguments['ReceiveByType'] ?? '';
        poNumber.value = arguments['PONumber'] ?? '';
        poName.value = arguments['POName'] ?? '';
        if ((arguments['OrderDetails'] ?? '') != '') {
          var jsonOrder = arguments['OrderDetails'];
          order = OrderListModel.fromJson(jsonOrder);
        }
        // warehouseId = arguments['WarehouseId'] ?? '';
        inventoryDetails.value.InventoryViewModel ??= InventoryViewModelVM();

        var inventory = InventoryViewModelVM();
        if (arguments['ChalanData'] != null && receiveByType == 'Challan') {
          challanData = arguments['ChalanData'] ?? InventoryHistory();
          inventory = arguments['ChalanData'] ?? InventoryHistory();
          List<String> driver = (challanData.DriverName ?? '').split('(');
          if (driver.isNotEmpty) {
            inventory.DriverName = driver[0];
          }
          inventory.WarehouseID = null;
        }

        inventoryDetails.value.InventoryViewModel = inventory;
        inventoryDetails.value.InventoryViewModel?.InventoryDate =
            DateTime.now();
        if (operation == 'Return' || operation == 'ReturnTransfer') {
          showBatchType.value = true;
        }
      }
    } catch (e) {
      showToastMessage('There is some error while fetching data');
      InsertLog(e);
      KIsLoading.value = false;
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;
    await setValuesFromStorage();
    try {
      warehouseLabel = 'From Warehouse';
      if (operation == 'Dispatch' && receiveByType == 'Inventory') {
        //Dispatch case from Inventory
        await getTransportationTerms();
        await getInventoryWarehouseData(false);
      } else if (operation == 'Receive' && receiveByType == 'Inventory') {
        // receive case from Inventory
        getEntityList();
        await getInventoryWarehouseData(false);
      } else if (operation == 'MaterialRequisition') {
        //Mr From Project
        getMrStatus();
        await getOpenMR();
        billingInventoryWiseApproval =
            (await localStorage.getItem('BillingInventoryWiseApproval')).isTrue;
      } else {
        // all the Other cases will be handle here like
        // Receive,Consume,Return,ReturnTransfer,DCN receive action from Project
        if (operation == 'Receive') {
          warehouseLabel = 'To Warehouse';
        }
        if (operation != 'Consume' &&
            operation != 'Return' &&
            operation != 'ReturnTransfer') {
          //for Return,returntransfer,consume product will load on tap of add item
          // insted of default load on pageload
          isSiteWarehouseSelected.value = true;
          await getProductData();
        } else if (operation == 'ReturnTransfer') {
          await getToWarehouseData(false);
        }
        await getWarehouseData();
      }
      await getBOMApprovalCount();
    } catch (exception) {
      showToastMessage('Error While Fetching Data');
    } finally {
      inventoryDetails.refresh();
      KIsLoading.value = false;
    }

    super.onReady();
  }

  Future<void> setValuesFromStorage() async {
    String cookiesStringValue = '';

    cookiesStringValue =
        await localStorage.getItem('IsMandatoryStoreDriverNameVehicleNo');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isMandatoryStoreDriverNameVehicleNo = true;
    }
  }

  String checkAndReturnId() {
    return KProjectId.hasValue ? KProjectId.string : KBasicInfoId.string;
  }

  getWarehouseData() async {
    try {
      var warehousedata = await appService.GetDetailsWithoutId('BillingProduct',
          'GetWarehouseData?BranchId=$KBranchId&OrderId=${checkAndReturnId()}');

      warehouseList.value = List<WareHouseListVM>.from(
        warehousedata.map((x) => WareHouseListVM.fromJson(x)),
      );
      warehouseList.sort((a, b) =>
          (a.Name ?? '').toLowerCase().compareTo((b.Name ?? '').toLowerCase()));
      List<int> listToRemove = [];
      int currentIndex = 0;
      for (var value in warehouseList) {
        if (value.IsSiteWarehouse == true) {
          if (value.IsDisable == true) {
            listToRemove.add(currentIndex);
          }
          siteWareHouseId = value.Id ?? '';
        }
        currentIndex++;
      }
      for (int index in listToRemove) {
        warehouseList.removeAt(index);
      }
      if (warehouseList.length == 1 &&
          operation != 'Consume' &&
          operation != 'Receive') {
        inventoryDetails.value.InventoryViewModel?.WarehouseID =
            warehouseList.first.Id;
        getWarehouseLocation(warehouseList.first.Id, productList.toList())
            .then((value) {
          productList.value = value;
          productList.refresh();
        });
      }
      if (operation != 'Return') {
        if ((operation == 'Receive' && receiveByType == 'Challan') ||
            operation == 'ReturnTransfer') {
          warehouseList.value =
              warehouseList.where((p0) => p0.IsSiteWarehouse == true).toList();
        }
        var warehouse = warehouseList.firstWhereOrNull((element) =>
            element.IsSiteWarehouse == true &&
            element.ReferenceId == checkAndReturnId());
        if (warehouse != null) {
          isSiteWarehouseSelected.value = true;
          inventoryDetails.value.InventoryViewModel?.WarehouseID = warehouse.Id;

          getWarehouseLocation(warehouse.Id, productList.toList())
              .then((value) {
            productList.value = value;
            productList.refresh();
          });
        }
      }
      warehouseList.refresh();

      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  getProductData() async {
    try {
      if (receiveByType == 'Challan') {
        var response = await appService.GetDetailsWithoutId(
            'Inventory', 'GetInventoryById?ID=${challanData.Id ?? ''}');

        for (var element in response) {
          element['AdjustmentQty'] = element['Adjustment'];
          element['Name'] = element['Label'];
          element['UnitOfMeasurementstring'] = element['UnitConversionUOM'];
          element['TotalReceivedQty'] = element['ReceivedQuantity'];
          element['Qty'] = (element['AdjustmentQty'] ?? 0) -
              (element['ReceivedQuantity'] ?? 0);
          element['ReceiveQuantity'] = (element['AdjustmentQty'] ?? 0) -
              (element['ReceivedQuantity'] ?? 0);
          element['Qty'] = (element['AdjustmentQty'] ?? 0) -
              (element['ReceivedQuantity'] ?? 0);
        }

        productList.value = List<BillingProductListModel>.from(
            response.map((x) => BillingProductListModel.fromJson(x)));

        var inventoryDataToUpdateInventory = List<InventoryHistory>.from(
            response.map((x) => InventoryHistory.fromJson(x)));
        if (inventoryDataToUpdateInventory.isNotEmpty) {
          inventoryDetails.value.InventoryViewModel ??= InventoryViewModelVM();
          var updateitem = inventoryDetails.value.InventoryViewModel!;
          var item = inventoryDataToUpdateInventory.first;
          updateitem.LRNumber = item.LRNumber;
          updateitem.VehicalNumber = item.VehicalNumber;
          updateitem.DriverName = item.DriverName;
          updateitem.InsuranceCompany = item.InsuranceCompany;
          updateitem.InsuranceNo = item.InsuranceNo;
          updateitem.EwayBill = item.EwayBill;
          updateitem.ReferenceNumber = item.ReferenceNumber;
        }

        productList.refresh();
        inventoryDetails.refresh();
      } else if (receiveByType != 'Inventory') {
        if (operation == 'Receive') {
          var response = await appService.GetDetailsWithoutId(
              'Order', 'GetPurchaseBillingInventory?Id=$orderId');

          productList.value = List<BillingProductListModel>.from(
              response.map((x) => BillingProductListModel.fromJson(x)));

          for (var element in productList) {
            if (element.NoOfUnit != null) {
              double data = element.NoOfUnit ?? 0;
              if (element.ReceivedQty != null) {
                data = (data - (element.ReceivedQty ?? 0));
              }
              if (element.ReturnedQty != null) {
                data = (data + (element.ReturnedQty ?? 0));
              }
              element.PendingQty = data;
              element.POTotalReceivedQty = element.ReceivedQty;
              element.Quantity = element.NoOfUnit;
              element.OrderQty = element.Quantity;
            }

            num pendingQty = ((element.Quantity ?? 0) -
                    (element.ReceivedQty ?? 0) -
                    (element.PendingInwardQty ?? 0)) +
                (element.ReturnedQty ?? 0);

            if (pendingQty < 0 || (element.IsProductService ?? false)) {
              pendingQty = 0;
            }
            element.PendingQty = pendingQty.toDouble();
            element.Qty = element.PendingQty;
            element.ReceiveQuantity = element.PendingQty;
            element.BatchType = 'Select';
          }
        } else {
          /* consume and Return and Material Requisition managed in this */
          var response = await appService.GetDetailsWithoutId('BillingProduct',
              'GetBillingInventoryById?ReferenceId=$orderId&ProductId=null');

          for (var element in response) {
            double tempQty = 0;
            var data;
            element['BatchType'] = 'FIFO';
            element['Name'] = element['ProductName'];
            element['NameWithoutCode'] = element['ProductsName'];
            element['ProjectQty'] = element['Quantity'];
            element['IsForBatchNo'] = false;
            if (element['TotalSalesReceivedQty'] != null &&
                operation == 'Consume') {
              data = element['Quantity'] ?? 0;
              if (element['ConsumedQty'] != null) {
                double chkreturnqty = 0;
                if (element['ConsumedQty'] > 0) {
                  chkreturnqty = element['ReturnedQty'] ?? 0;
                }

                data = ((((element['DispatchedQty'] ?? 0) + chkreturnqty)) -
                    (element['ConsumedQty'] ?? 0));
              }
              element['PendingQty'] = data;
              element['TotalUsed'] = ((element['DispatchedQty'] ?? 0) -
                  (element['ReturnedQty'] ?? 0));
            } else if (element['Quantity'] != null &&
                (operation == 'Return' || operation == 'ReturnTransfer')) {
              data = element['Quantity'] ?? 0;
              if (element['Quantity'] != null) {
                data = (data -
                    ((element['DispatchedQty'] ?? 0) -
                        (element['ReturnedQty'] ?? 0)));
              }
              element['PendingQty'] = data;
              element['TotalUsed'] = ((element['DispatchedQty'] ?? 0) -
                  (element['ReturnedQty'] ?? 0));
              element['TotalUsed'] = ((element['DispatchedQty'] ?? 0) -
                  (element['ConsumedQty'] ?? 0));
            } else {
              element['PendingQty'] = 0;
              element['TotalUsed'] = 0;
            }
            num pendingConsumeQty = 0.0;
            if (operation == 'Consume') {
              pendingConsumeQty = element['ProjectQty'] -
                  element['ConsumedQty'] -
                  element['ReturnedQty'];

              if (element['ConsumedQty'] <= element['ReturnedQty']) {
                pendingConsumeQty = parseFloat(element['ProjectQty']);
              }
            }
            element['PendingConsumeQty'] = pendingConsumeQty;
          }
          fullPopupProductList = List<BillingProductListModel>.from(
              response.map((x) => BillingProductListModel.fromJson(x)));
        }
        popupProductList.value = fullPopupProductList.toList();
        productList.refresh();
        popupProductList.refresh();
        update();
        // GetLocation(_inventory.WareHousesel);
        // PopupProductList.value = productList.toList();
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  Future<List<BillingProductListModel>> getWarehouseLocation(
      String? warehouseId, List<BillingProductListModel> productList) async {
    try {
      if (warehouseId.isNotEmpty) {
        var search = ProductWarehouseLocationSearch();
        search.ProductVariants = [];
        search.Products = [];
        warehouseLocationList.clear();
        for (var item in productList) {
          item.WarehouseId = null;
          if (item.ProductVariantId.hasValue) {
            var productVariant = ProductVariantsModel();
            productVariant.ProductVariantId = item.ProductVariantId ?? '';
            search.ProductVariants!.add(productVariant);
          }

          if (item.ProductId.hasValue) {
            var product = ProductsModel();
            product.ProductId = item.ProductId ?? '';
            search.Products!.add(product);
          }
        }
        search.WarehouseID = warehouseId;
        search.OrderId = checkAndReturnId();
        var response = await appService.SaveData('WarehouseLocation',
            'GetLocationbyProductWarehouseId', search.toJson());
        var tempModel = WarehouseLocationListModel.fromJson(response);
        warehouseLocationList.value = tempModel.LocationList ?? [];
        if (warehouseLocationList.length == 1) {
          var warehouseId = warehouseLocationList.first.Id;
          for (var element in productList) {
            element.WarehouseId = warehouseId;
          }
        } else {
          var defaultWarehouse = warehouseLocationList
              .firstWhereOrNull((p0) => p0.IsDefaultLocation == true);
          if (defaultWarehouse != null) {
            isDefaultLocationId = defaultWarehouse.Id.value;
          }
          for (var value in productList) {
            value.ReceivedQty = 0;
            if (value.WarehouseId == null) {
              var productVariantLocation = tempModel.ProductWarehouse.value
                  .where((s) => s.ProductVariantId == value.ProductVariantId)
                  .toList();

              if (productVariantLocation.isNotEmpty) {
                if (productVariantLocation[0].LocationId != null) {
                  value.WarehouseId = productVariantLocation[0].LocationId;
                }
              }

              if (value.WarehouseId == null) {
                var productLocation = tempModel.ProductWarehouse.value
                    .where((a) => a.ProductId == value.ProductId)
                    .toList();

                if (productLocation.isNotEmpty) {
                  if (productLocation[0].LocationId != null) {
                    value.WarehouseId = productLocation[0].LocationId;
                  }
                }
              }
            }
          }
        }

        if (operation == 'Return' || operation == 'ReturnTransfer') {
          if (tempModel.POOrderWarehouseWiseReceiveStock != null) {
            for (var value in productList) {
              value.ReturnedQty = (0.00);
              value.ReceivedQty = (0.00);

              var stockData = tempModel.POOrderWarehouseWiseReceiveStock!
                  .where((element) =>
                      element.ProductVariantId == value.ProductVariantId &&
                      element.ReceivedPrice == value.Rate)
                  .toList();

              if (stockData.isNotEmpty) {
                value.ReceivedQty = (stockData[0].TotalReceiveStock);
                value.ReceiveQuantity = (stockData[0].TotalReceiveStock);
                value.Qty = (stockData[0].TotalReceiveStock);
              }
            }
          }
        }
      }
      warehouseLocationList.refresh();
      // productList.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
    return productList;
  }

  saveInventoryData() async {
    KIsLoading.value = true;
    try {
      int flag = 0;
      var inevntoryDetail1 = inventoryDetails.value.InventoryViewModel!;
      var inventory = InventoryModel.fromJson(inevntoryDetail1.toJson());
      inventory.BranchId = KBranchId;
      inventory.InventoryDate ??= DateTime.now();
      inventory.InventoryAdjustment = [];
      if (receiveByType != 'Challan') {
        if (receiveByType != 'Inventory') {
          if (kOrderType == 'CustomerOrder' && operation != 'Receive') {
            inventory.SalesOrderID = orderId;
          } else {
            inventory.PurchaseOrderID = orderId;
          }
        } else {
          inventory.ImmediateTransfer = false;
          inventory.IsDistributedWarehouse = false;
          inventory.BatchNoEnable = false;
          inventory.InventoryStatus = (operation == 'Receive' ? 1 : null);
        }
        for (var element in productList) {
          var obj = InventoryAdjustmentModel();
          obj.UnitConversionId = element.UnitConversionId;
          obj.UnitConversionQty = element.UnitConversionQty;
          obj.ReceivedPrice = element.ReceivedPrice ?? element.PurchRate;
          obj.ItemDescription = element.ItemDescription;
          obj.ProductVariantId = element.ProductVariantId;
          obj.WarehouseLocationId = element.WarehouseId;
          obj.ReferenceId = element.Id;
          obj.BatchType = element.BatchType;

          if (receiveByType == 'Inventory' && operation == 'Receive') {
            obj.ReferenceId = null;
            obj.Adjustment = element.Adjustment;
            obj.InventoryStatus = 1;
            obj.BatchType = 'Select';
            obj.CustomerWarranty =
                '${element.CustomerWarranty},${element.CustomerWarrantyType}';
            obj.CompanyWarranty =
                '${element.CompanyWarranty},${element.CompanyWarrantyType}';
          } else if (receiveByType == 'Inventory' && operation == 'Dispatch') {
            obj.ReferenceId = null;
            obj.Adjustment = element.Adjustment;
            obj.InventoryStatus = 2;
          } else {
            obj.Adjustment = element.ReceiveQuantity;

            if (kOrderType == 'CustomerOrder' && operation != 'Receive') {
              double chkreturnqty = 0;
              if ((element.ConsumedQty ?? 0) > 0) {
                chkreturnqty = element.ReturnedQty ?? 0;
              }
              if (operation == 'Consume') {
                obj.InventoryStatus = 8;
                obj.BatchType = 'FIFO';
                inventory.CustomerId = order.EntityId;
                inventory.BookDispatchDate = DateTime.now();
              } else if (operation == 'Return') {
                inventory.IsReturn = true;
                obj.InventoryStatus = 1;
              } else if (operation == 'ReturnTransfer') {
                inventory.IsTransferStock = true;
                obj.InventoryStatus = 2;
              }
            } else {
              // receive by PO flow may be
              if (((element.ReceiveQuantity ?? 0) <=
                      (element.PendingQty ?? 0))
                      || ((element.ReceiveQuantity ?? 0) <=
                      ((element.PendingQty ?? 0) + positiveToleranceQty))
                       ||
                  element.ReceiveQuantity == null) {
                obj.InventoryStatus = 1;
                obj.BatchType = 'Select';
                obj.QcRequired = element.QcRequired;
              } else {
                flag = 2;
              }
            }
          }
          if (element.ProductBatchNoList != null) {
            //set params if batch is available
            for (ProductBatchNoBM batch in element.ProductBatchNoList!) {
              batch.ProductVariantId = element.ProductVariantId;
              batch.WarehouseId = inventory.WarehouseID;
              batch.WarehouseLocationId =
                  element.WarehouseId; // this is a location
              batch.InventoryStatus = obj.InventoryStatus;
              batch.UnitConversionId = obj.UnitConversionId;
              batch.UnitConversionQty = obj.UnitConversionQty;
            }
          }
          obj.ProductBatchNoList = element.ProductBatchNoList;
          inventory.InventoryAdjustment!.add(obj);
        }
        if (inventory.InventoryAdjustment != null) {
          for (var x in inventory.InventoryAdjustment!) {
            if (x.WarehouseLocationId.isEmpty) {
              showToastMessage('Please select Location');
              KIsLoading.value = false;
              return;
            }
          }
        }

        if (kOrderType == 'CustomerOrder') {
          if ((operation == 'Return' || operation == 'ReturnTransfer') &&
              inventory.InventoryAdjustment != null &&
              inventory.InventoryAdjustment!.isNotEmpty) {
            for (var x in inventory.InventoryAdjustment!) {
              if (x.Adjustment == null) {
                showToastMessage('Please Enter Return Quantity in any Product');
              }
            }
          }

          if (flag == 2 && operation == 'Consume') {
            showToastMessage('please Enter Quantity less than Dispatched Qty');
            KIsLoading.value = false;
            return;
          } else if (flag == 2 &&
              (operation == 'Return' || operation == 'ReturnTransfer')) {
            showToastMessage('please Enter Quantity less than Pending Qty');
            KIsLoading.value = false;
            return;
          }
        }
        inventory.TenantId = KTenantId;
        // KIsLoading.value = false;
        // return;
        var response = await appService.SaveData(
            'Inventory', 'SaveInventoryData', inventory.toJson());

        showToastMessage('Inventory data saved Succesfully', Type: 1);
      } else {
        inventory.ReceivedDate = inventory.InventoryDate;
        inventory.ReceivedDate = inventory.InventoryDate;
        inventory.IsFromMobileAPP = true;
        inventory.InventoryStatus = 2;
        inventory.SalesOrderID = checkAndReturnId();
        inventory.TenantId = KTenantId;
        for (var element in productList) {
          var obj = InventoryAdjustmentModel();
          obj.WarehouseLocationId = element.WarehouseId;
          obj.UnitConversionId = element.UnitConversionId;
          obj.UnitConversionQty = element.UnitConversionQty;
          obj.ProductVariantId = element.ProductVariantId;
          obj.ReceivedPrice = element.ReceivedPrice;

          if ((element.ReceiveQuantity ?? 0) <= (element.AdjustmentQty ?? 0)) {
            inventory.InventoryAdjustment ??= [];
            obj.Id = element.InventoryAdjustementId;
            obj.ReceivedQuantity = element.ReceiveQuantity;
            inventory.InventoryAdjustment!.add(obj);
          } else {
            flag = 2;
            KIsLoading.value = false;
            return;
          }
        }
        var data = inventory.InventoryAdjustment!
            .firstWhereOrNull((a) => a.ReceivedQuantity != null);
        if (data == null) {
          showToastMessage('Please Enter Received Quantity in any Product');
          KIsLoading.value = false;
          return;
        }

        var resonse = await appService.SaveData(
            'Inventory', 'SaveDispatchReceivedData', inventory.toJson());
        resonse = resonse;
        showToastMessage('Inventory data saved Succesfully', Type: 1);
      }
      KIsLoading.value = false;
      if (operation == 'Receive' && receiveByType != 'Inventory') {
        Get.back();
        Get.back();
      }
      Get.back();
    } catch (e) {
      showToastMessage('Error While Saving Data', Type: 2);
      InsertLog(e);
      KIsLoading.value = false;
    }
  }

  removeProductFromList(int index) {
    KIsLoading.value = true;
    try {
      if (productList.isNotEmpty) {
        productList.removeAt(index);
      }

      update();
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
    productList.refresh();
  }

  showProjectPopup() async {
    KIsLoading.value = true;
    try {
      var jsonValue = await Get.to(() => ProjectPopUpView(),
          arguments: ['', 'CustomerOrder']);
      if (jsonValue != null) {
        var returnedValues = OrderNoList.fromJson(jsonValue);
        // userActivityData.value.ReferenceId = returnedValues.Id;
        projectNo.value = returnedValues.SearchCompanyName.toString();
        projectNo.refresh();
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  Future<List<BillingProductListModel>> getWarehouseStock(
      String? warehouseId, List<BillingProductListModel> productList) async {
    try {
      if (operation == 'Consume' ||
          operation == 'Return' ||
          operation == 'ReturnTransfer') {
        isSiteWarehouseSelected.value = false;
        var selectedWarehouse = warehouseList
            .firstWhereOrNull((element) => element.Id == warehouseId);
        if (selectedWarehouse != null) {
          if (selectedWarehouse.IsSiteWarehouse ?? false) {
            isSiteWarehouseSelected.value = true;
          }
        }
        var productVariantList = [];
        for (var item in productList) {
          productVariantList.add(item.ProductVariantId);

          item.BookQty = 0.00;
          item.AdjustmentQty = 0.00;
          // if (operation == 'Consume' ||
          //     operation == 'Return' ||
          //     operation == 'ReturnTransfer') {
          //   item.DispatchedQty = 0.00;
          //   // item.Qty = 0.00;
          //   item.ConsumedQty = 0.00;
          // }
        }
        InventoryStcokSearch search = InventoryStcokSearch();
        search.WarehouseID = warehouseId;
        search.ProductVariantId = productVariantList.join(',');
        search.OrderId = checkAndReturnId();
        var response = await appService.SaveData(
            'Inventory', 'GetProductAttributeStockList', search.toJson());

        List<ProductAttributeListModel> apiResponse =
            List<ProductAttributeListModel>.from(
                response.map((x) => ProductAttributeListModel.fromJson(x)));

        int checkTableData = 0;
        for (var single in apiResponse) {
          checkTableData = checkTableData + 1;
          if (productList.isNotEmpty) {
            for (var selectedData in productList) {
              if (selectedData.ProductVariantId == single.ProductVariantId &&
                  selectedData.ItemDescription == single.ItemDescription &&
                  selectedData.ItemDescription.hasValue) {
                if (operation == 'Consume' ||
                    operation == 'Return' ||
                    operation == 'ReturnTransfer') {
                  selectedData.DispatchedQty = single.DispatchStock;
                  selectedData.ConsumedQty = single.ConsumedStock;
                  if (siteWareHouseId.isEmpty) {
                    selectedData.ReceiveQuantity =
                        ((selectedData.DispatchedQty ?? 0) -
                            (selectedData.ConsumedQty ?? 0));
                    selectedData.Qty = selectedData.ReceiveQuantity;
                  }
                }
                selectedData.WarehouseId = single.WarehouseLocationId;
                selectedData.BookQty = single.BookedStock;
              } else if (selectedData.ProductVariantId ==
                      single.ProductVariantId &&
                  selectedData.ItemDescription.isEmpty) {
                if (operation == 'Consume' ||
                    operation == 'Return' ||
                    operation == 'ReturnTransfer') {
                  selectedData.DispatchedQty = single.DispatchStock;
                  selectedData.ConsumedQty = single.ConsumedStock;
                  if (siteWareHouseId.isEmpty) {
                    selectedData.ReceiveQuantity =
                        ((selectedData.DispatchedQty ?? 0) -
                            (selectedData.ConsumedQty ?? 0));
                    selectedData.Qty = selectedData.ReceiveQuantity;
                  }
                }
                selectedData.WarehouseId = single.WarehouseLocationId;
                selectedData.BookQty = single.BookedStock;
              }
            }
          }
          if (checkTableData == apiResponse.length) {
            productList = await getLoadLocationWiseStock(productList);
          }
        }

        // productList.refresh();
        inventoryDetails.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
    return productList;
  }

  getLoadLocationWiseStock(List<BillingProductListModel> productList) async {
    try {
      var lstProductWarehouseLocationData = [];
      for (var value in productList) {
        lstProductWarehouseLocationData.add({
          'ProductVariantId': value.ProductVariantId,
          'LocationId': value.WarehouseId,
          'WarehouseId':
              inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '',
          'OrderId': checkAndReturnId(),
        });
      }
      var response = await appService.SaveData(
          'Inventory',
          'GetProductLocationStock',
          jsonEncode(lstProductWarehouseLocationData));
      List<ProductLocationStock> tempList = List<ProductLocationStock>.from(
          response.map((x) => ProductLocationStock.fromJson(x)));

      for (var value in productList) {
        var stockData = tempList
            .where(
                (element) => element.ProductVariantId == value.ProductVariantId)
            .toList();

        if (stockData.isNotEmpty) {
          var tempUOMDecimalPoint = stockData[0].UOMDecimalPoint;
          tempUOMDecimalPoint ??= 2;

          value.CurrentStock = stockData[0].CurrentStock;
          value.BookedQty = stockData[0].TotalBookStock;
          value.AvailableQty =
              (value.CurrentStock ?? 0) - (value.BookedQty ?? 0);
          value.TotalOrderBookStock = stockData[0].TotalOrderBookStock;
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    return productList;
  }

  getLocationStock(BillingProductListModel objProduct) async {
    try {
      objProduct.AvailableQty = 0;
      if (objProduct.ProductVariantId != null &&
          objProduct.WarehouseId != null) {
        var response = await appService.GetDetailsByFourParam(
          'WarehouseLocation',
          'GETStockTransferById',
          inventoryDetails.value.InventoryViewModel?.WarehouseID,
          objProduct.WarehouseId,
          objProduct.ProductVariantId,
          checkAndReturnId(),
        );

        List<StockTransferData> tempList = List<StockTransferData>.from(
            response.map((x) => StockTransferData.fromJson(x)));
        var tempUOMDecimalPoint = tempList.first.UOMDecimalPoint;
        tempUOMDecimalPoint ??= 2;
        if (tempList.first.TotalBookStock.value > 0) {
          objProduct.UOMDecimalPoint = tempList.first.UOMDecimalPoint;
          objProduct.CurrentStock = (tempList.first.CurrentStock.value -
                  tempList.first.TotalBookStock.value)
              .toFixed(objProduct.UOMDecimalPoint);

          objProduct.BookedStock =
              tempList.first.TotalBookStock.toFixed(objProduct.UOMDecimalPoint);
        } else {
          objProduct.AvailableQty =
              tempList.first.CurrentStock.toFixed(objProduct.UOMDecimalPoint);
          objProduct.BookedStock = tempList.first.TotalBookStock;
          objProduct.TotalOrderBookStock = tempList.first.TotalOrderBookStock;
          objProduct.BookedStock ??= 0;
        }
      }
      productList.refresh();
      inventoryDetails.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getBOMApprovalCount() async {
    if (receiveByType != 'Inventory') {
      var refid = checkAndReturnId();
      if (refid.isNotEmpty) {
        var response = await appService.GetDetailsById(
            'Order', 'GetBOMApprovalCount', refid);
        if (response != null) {
          tempBOMApprovalCountValue = response['BOMApprovalCountValue'];
        }
      }
    }
  }

  searchBatchNumber(BillingProductListModel item) async {
    try {
      var response = await appService.GetDetailsByFiveParam(
          'Inventory',
          'GetProductBatchNoByProductVariantId',
          item.ProductVariantId,
          inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '',
          operation,
          KProjectId.string,
          item.WarehouseId);

      consumeBatchNumberList.value = List<ProductBatchNoBM>.from(
          response.map((x) => ProductBatchNoBM.fromJson(x)));
      for (var item in consumeBatchNumberList) {
        item.Quantity = item.AvailableQty;
        item.IssueProductBatchNo = item.ProductBatchNoId;
        item.Id = null;
      }
      var result = await openConsumeBatchSelectionSheet();
      if (result == true) {
        return consumeBatchNumberList
            .where((p0) => p0.selected ?? false)
            .toList();
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  openConsumeBatchSelectionSheet() {
    final scrollController = ScrollController();
    return Get.bottomSheet(
      SizedBox(
        height: Get.height * 0.9,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () async {
                      Get.back(result: false);
                    },
                    child: const Text(
                      'Close',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //d
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () async {
                      int count = consumeBatchNumberList
                          .where((element) => element.selected == true)
                          .toList()
                          .length;
                      if (count != 0) {
                        Get.back(result: true);
                      } else {
                        showToastMessage('Please Select Batch No');
                      }
                    },
                    child: const Text(
                      'Add',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //done
              ],
            ),
            Obx(
              () => Expanded(
                child: consumeBatchNumberList.isEmpty
                    ? const Center(
                        child: Text('No Records Found'),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        controller: scrollController,
                        physics: const BouncingScrollPhysics(),
                        itemCount: consumeBatchNumberList.length,
                        itemBuilder: (BuildContext context, int index) {
                          var item = consumeBatchNumberList[index];
                          return GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              item.selected = !(item.selected ?? false);
                              consumeBatchNumberList.refresh();
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: OverflowBar(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      OverflowBar(
                                        alignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CheckboxListTile(
                                              value: item.selected ?? false,
                                              onChanged: (bool? checked) {
                                                item.selected =
                                                    checked ?? false;
                                                consumeBatchNumberList
                                                    .refresh();
                                              }),
                                          IconWithText(
                                            item.BatchNo ?? '',
                                            boldText: 'Batch No : ',
                                          ),
                                        ],
                                      ),
                                      OverflowBar(
                                        alignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          IconWithText(
                                            '${item.ReceivedQty ?? ''}',
                                            boldText: 'Received Qty : ',
                                          ),
                                          IconWithText(
                                            '${item.AvailableQty ?? ''}',
                                            boldText: 'Available Qty : ',
                                          ),
                                        ],
                                      ),
                                      OverflowBar(
                                        alignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          IconWithText(
                                            '${item.Price ?? ''}',
                                            boldText: 'Price : ',
                                          ),
                                          IconWithText(
                                            item.CreatedDate1 ?? '',
                                            boldText: 'Created Date : ',
                                          ),
                                        ],
                                      ),
                                      OverflowBar(
                                        alignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          IconWithText(
                                            GetDateInFormat(
                                              item.ManufacturingDate,
                                              showDateTime: false,
                                              showNA: true,
                                            ),
                                            boldText: 'Mfg date : ',
                                          ),
                                          IconWithText(
                                            GetDateInFormat(
                                              item.ExpiringDate,
                                              showDateTime: false,
                                              showNA: true,
                                            ),
                                            boldText: 'Exp date : ',
                                          ),
                                        ],
                                      ),
                                      const Divider(
                                        color: Colors.blueGrey,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
      ignoreSafeArea: false,
      backgroundColor: Colors.white,
      isDismissible: false,
      isScrollControlled: false,
      shape: stCardShape,
      enableDrag: false,
      elevation: 5,
    );
  }

  searchinConsumeProductPopup(String? query) {
    popupProductList.clear();
    if (query.isEmpty) {
      popupProductList.value = fullPopupProductList.toList();
    } else {
      popupProductList.value = fullPopupProductList
          .where((element) => ((element.Name ?? '')
                  .toLowerCase()
                  .contains(query!.toLowerCase()) ||
              (element.NameWithoutCode ?? '').contains(query.toLowerCase())))
          .toList();
    }
    popupProductList.refresh();
  }

  String? validateQuantity(BillingProductListModel item, String? value) {
    try {
      if ((double.tryParse(value ?? '') ?? 0) <= 0) {
        return 'Please Enter Quantity more than Zero \nor Remove Product !!';
      }
      num totalPOReceivedQty =
          (item.POTotalReceivedQty ?? 0) - (item.ReturnedQty ?? 0);
      if (totalPOReceivedQty < 0) {
        totalPOReceivedQty = 0;
      }
      num pendingQty = (item.OrderQty ?? 0) - totalPOReceivedQty;
      num conversionQtyIndex = item.ReceiveQuantity ?? 0.00;
      num inputPurchaseQtyQty = item.ReceiveQuantity ?? 0;
      num conversionQty = (inputPurchaseQtyQty / 1);
      positiveToleranceQty = 0.00;
      num totalAvailableQty = 0.0;
      if (item.UnitConversionQty == 0) {
        item.UnitConversionQty = 1;
      }

      if (operation == 'Book') {
        totalAvailableQty = item.AvailableQty ?? 0.00;
      } else if (operation == 'ReturnTransfer') {
        if (inventoryDetails.value.InventoryViewModel?.IsInstallMaterial ??
            false) {
          totalAvailableQty = item.ConsumedQty ?? 0.00;
        } else {
          totalAvailableQty =
              (item.AvailableQty ?? 0.00) / (item.UnitConversionQty ?? 1);
        }
      } else {
        totalAvailableQty = (parseFloat(item.AvailableQty)) +
            (parseFloat(item.TotalOrderBookStock));
      }

      if (receiveByType == 'Challan') {
        if ((item.ReceiveQuantity ?? 0) >
            (item.AdjustmentQty ?? 0) - (item.TotalReceivedQty ?? 0)) {
          return 'Please Enter Qty Less Than Dispatch Qty';
        }
      } else {
        if (operation != 'Consume' && operation != 'ReturnTransfer') {
          if (operation == 'Return') {
            num conversionQtyIndex =
                (item.ReceiveQuantity ?? 0) / (item.UnitConversionQty ?? 0);
            num totalDispatchedQty =
                (item.DispatchedQty ?? 0) / (item.UnitConversionQty ?? 0);
            bool check = conversionQtyIndex >
                totalDispatchedQty -
                    (item.ConsumedQty ?? 0) -
                    (item.ReturnedQty ?? 0);
            if (check) {
              return 'Entered Qty Is Greater Than Pending Qty';
            }
          }

          if (item.Tolerance != null) {
            positiveToleranceQty =
                (item.OrderQty ?? 0) * (item.Tolerance ?? 0) / 100;

            if (pendingQty < 0) {
              positiveToleranceQty = positiveToleranceQty + pendingQty;
              if (positiveToleranceQty < 0) {
                positiveToleranceQty = 0;
              }
            }
          }
          if (conversionQty > ((item.PendingQty ?? 0) + positiveToleranceQty) &&
              operation == 'Receive' &&
              receiveByType == 'PurchaseOrder') {
            return 'Entered Qty is greater than Pending Qty!';
          }

          if ((item.ReceiveQuantity ?? 0) >
              ((item.PendingQty ?? 0) + positiveToleranceQty)) {
            // if ((item.ReceiveQuantity ?? 0) > (item.PendingQty ?? 0)) {
            return 'Please Enter Qty Less Than ${isSiteWarehouseSelected.value ? 'Received Qty'.tr : 'Dispatched Qty'.tr}';
          }
        } else {
          num totalPendingConsumedQty =
              parseFloat(item.ProjectQty) - parseFloat(item.ConsumedQty);
          if (operation == 'Consume') {
            totalPendingConsumedQty = item.PendingConsumeQty ?? 0.00;
            if (conversionQtyIndex > (totalAvailableQty)) {
              return 'Entered Qty is greater than Pending Qty!';
            }
          } else if (operation == 'ReturnTransfer') {
            if (inventoryDetails.value.InventoryViewModel?.IsInstallMaterial ??
                false) {
              if (conversionQtyIndex > (totalAvailableQty)) {
                return 'Entered Qty is greater than Consumed Qty!';
              }
            } else {
              if (conversionQtyIndex > (totalAvailableQty)) {
                return 'Entered Qty is greater than Available Qty!';
              }
            }
          }
        }
        num totalQty = 0.00;
        if (item.IsForBatchNo == true) {
          if (item.ProductBatchNoList == null ||
              item.ProductBatchNoList!.isEmpty) {
            return 'Please Enter Batch!';
          }
          for (var x in item.ProductBatchNoList ?? []) {
            totalQty = totalQty + (x.Quantity ?? 0);
          }

          if ((item.ReceiveQuantity ?? 0) != totalQty) {
            return 'Batch Qty should be equal to ${isSiteWarehouseSelected.value ? 'Received Qty'.tr : 'Dispatched Qty'.tr}!';
          }
        }
      }
    } catch (ex) {
      InsertLog(ex);
      return 'Error Occured While Validating Field';
    }
    return null;
  }

  checkWarehouseAndLocation(String? warehouseId) {
    if ((inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '') == '') {
      showToastMessage('Please Select Warehouse First');
      return true;
    }
    if (warehouseId.isEmpty) {
      showToastMessage('Please Select Location First');
      return true;
    }
    return false;
  }

  onAddItem() async {
    KIsLoading.value = true;
    try {
      var inventorySiteWarehouse =
          inventoryDetails.value.InventoryViewModel?.WarehouseID;

      if (inventorySiteWarehouse.hasValue) {
        if (warehouseLocationList.isNotEmpty) {
          await getProductData();
          if (operation == 'Consume') {
            for (var item in fullPopupProductList) {
              item.WarehouseId = warehouseLocationList.first.Id.value;
            }
            fullPopupProductList = await getWarehouseStock(
                inventorySiteWarehouse, fullPopupProductList);
            fullPopupProductList = await getWarehouseLocation(
                inventorySiteWarehouse, fullPopupProductList);

            fullPopupProductList = fullPopupProductList
                .where((element) =>
                    (siteWareHouseId.hasValue
                            ? element.AvailableQty
                            : element.DispatchedQty)
                        .value >
                    0)
                .toList();
            popupProductList.value = fullPopupProductList;
          }

          KIsLoading.value = false;

          List<BillingProductListModel>? itemList =
              await Get.to(() => InventoryProductSearchPopup());

          KIsLoading.value = true;
          for (var item in itemList ?? []) {
            if (item != null) {
              if (productList
                  .where((p0) => p0.ProductVariantId == item.ProductVariantId)
                  .toList()
                  .isEmpty) {
                var warehouseLocationId = warehouseLocationList.first.Id ?? '';
                item.WarehouseId = warehouseLocationId;
                productList.add(item);
              }
            }
          }
          if (productList.isNotEmpty && operation != 'Consume') {
            productList.value = await getWarehouseStock(
                inventorySiteWarehouse, productList.toList());
            productList.value = await getWarehouseLocation(
                inventorySiteWarehouse, productList.toList());
            await getLocationStock(productList.first);
          }
        } else {
          showToastMessage('Warehouse Location not found');
        }
      } else {
        if (operation == 'Consume') {
          showToastMessage('Please Create Site Warehouse To Consume Product!');
        } else {
          showToastMessage('Please Select Warehouse!');
        }
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error while fetching data', Type: 2);
    }
    KIsLoading.value = false;
    productList.refresh();
  }

  String nameToShow(String name) {
    if (name == 'ReturnTransfer') {
      name = 'Return/Transfer';
    } else if (name == 'Receive' && receiveByType == 'Challan') {
      name = 'Receive DCN';
    } else if (name == 'MaterialRequisition') {
      name = 'Material Requisition';
    }
    return name;
  }

  getToWarehouseData(bool isSiteWarehouse) {
    try {
      var warehousedata = appService.GetDetailsWithoutId(
          'PurchaseOrder', 'GetWarehouseData?IsSiteWarehouse=$isSiteWarehouse');
      if (warehousedata != null) {
        toWarehouseList.value = List<WarehouseViewModel>.from(
            warehousedata.map((x) => WarehouseViewModel.fromJson(x)));
        //   if (toWarehouseList.value.length == 1) {
        //   warehousedata.valueToWarehouseID = toWarehouseList.value[0].Id;
        // }
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error while fetching to Warehouse');
    } finally {
      toWarehouseList.refresh();
    }
  }

  String? validateMRQuantity(BillingProductListModel item, String? value) {
    try {
      if ((item.ReceiveQuantity ?? 0) == 0) {
        return 'Enter Qty greater than zero!';
      }
      if ((item.ProjectQty.value - item.RequestedQty.value) <
          item.ReceiveQuantity.value) {
        return 'Entered Qty is greater than Required Qty!';
      }
    } catch (ex) {
      InsertLog(ex);
      return 'Error Occured While Validating Field';
    }
    return null;
  }

  getOpenMR() async {
    try {
      var response = await appService.GetDetailsById(
          'Order', 'GetOpenMR', checkAndReturnId());
      if (response != null) {
        openMRList.value = List<Dropdown>.from(
          response.map((x) => Dropdown.fromJson(x)),
        );
      }
    } on Exception catch (e) {
      InsertLog(e);
      showToastMessage('Error while fetching Open MR', Type: 2);
    }
    openMRList.refresh();
  }

  Future<void> onAddMRItem() async {
    try {
      KIsLoading.value = true;
      await getProductData();
      KIsLoading.value = false;
      List<BillingProductListModel>? itemList =
          await Get.to(() => InventoryProductSearchPopup());

      KIsLoading.value = true;
      for (BillingProductListModel item in itemList ?? []) {
        if (productList
            .where((p0) => p0.ProductVariantId == item.ProductVariantId)
            .toList()
            .isEmpty) {
          double tempQty = 0.00;
          if (item.ApprovedQty.value >
              (item.Quantity.value - item.TotalUse.value)) {
            tempQty = (item.ApprovedQty.value -
                (item.Quantity.value - item.TotalUse.value) -
                item.RequestedQty.value);
          } else {
            if (item.TotalApprovedQty.value < 0) {
              item.TotalApprovedQty = 0;
            }
            tempQty = ((item.Quantity.value - item.TotalUse.value) -
                item.TotalApprovedQty.value -
                item.RequestedQty.value);
          }
          item.Quantity = tempQty;
          item.ReceiveQuantity = tempQty;
          productList.add(item);
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
      showToastMessage('Error while processing data');
    } finally {
      KIsLoading.value = false;
    }
  }

  saveMaterialRequestedProducts() async {
    KIsLoading.value = true;
    try {
      materialRequisition.BranchId = KBranchId;
      materialRequisition.ProductLineId = order.ProductLineId;
      materialRequisition.CategoryId = order.CategoryId;
      materialRequisition.SubCategoryId = order.SubCategoryId;
      materialRequisition.RequiredOn ??= DateTime.now();
      // materialRequisition.DispatchDate = null;
      // materialRequisition.MRType = null;
      materialRequisition.ReferenceId = checkAndReturnId();
      if (materialRequisition.Status == null) {
        showToastMessage('MR Status Not Found');
        return;
      }
      modelMR.value.MaterialRequisition = materialRequisition;
      for (var item in productList) {
        RequestedProductBM newItem = RequestedProductBM();
        newItem.Quantity = item.ReceiveQuantity;
        newItem.ProductVariantId = item.ProductVariantId;
        newItem.ProductName = item.Name;
        newItem.ApprovedQuantity = item.ReceiveQuantity;
        newItem.UnitConversionId = item.UnitConversionId;
        modelMR.value.RequestedProduct ??= [];
        modelMR.value.RequestedProduct!.add(newItem);
      }

      var response = await appService.SaveData('MaterialRequisition',
          'SaveMaterialRequestedProducts', modelMR.toJson());
      if (response != null) {
        Get.back();
        showToastMessage('Data Saved Successfully', Type: 1);
      }
    } on Exception catch (e) {
      InsertLog(e);
      showToastMessage('Error while saving Data');
    } finally {
      KIsLoading.value = false;
    }
  }

  getMrStatus() async {
    /* CHECK APPROVAL IS EXIST OR NOT FOR MR
           EXIST APPROVAL WORKFLOW THAN CREATE MR WITH NEW STATUS
           APPROVAL WORKFLOW NOT EXIST THAN CREATE MR WITH APPROVED STATUS
           */
    try {
      int mrApprovalWorkflowCount = 0;
      var response = await appService.GetDetailsById(
          'MaterialRequisition', 'GetStatus', KBranchId);

      if (response != null) {
        var mrStatusData = List<LeadStatusViewModel>.from(
            response['MrStatus'].map((x) => LeadStatusViewModel.fromJson(x)));

        mrApprovalWorkflowCount = response['MrApprovalWorkflowCount'];
        List<LeadStatusViewModel> statusNameList = [];
        if (mrApprovalWorkflowCount == 0) {
          statusNameList = mrStatusData
              .where((element) => element.Name == 'Approved')
              .toList();
        } else {
          statusNameList =
              mrStatusData.where((element) => element.Name == 'New').toList();
        }

        if (statusNameList.isNotEmpty) {
          materialRequisition.Status = statusNameList[0].Id;
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
  }

  getEntityList() async {
    try {
      var entityList =
          await appService.GetDetailsWithoutId('Inventory', 'GetEntityList');
      if (entityList != null) {
        var allEntityList = List<GetEntityListVM>.from(
            entityList.map((x) => GetEntityListVM.fromJson(x)));

        contractorList.value = allEntityList
            .where((element) => element.EntityType == 'Contractor')
            .toList();
        vendorList.value = allEntityList
            .where((element) => element.EntityType == 'Vendor')
            .toList();
        customerList.value = allEntityList
            .where((element) => element.EntityType == 'Customer')
            .toList();
      }
    } catch (ex) {
      InsertLog(ex);
    } finally {
      contractorList.refresh();
      vendorList.refresh();
      customerList.refresh();
    }
  }

  onInventoryAddItem() async {
    try {
      if ((inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '') ==
          '') {
        showToastMessage('Please Select Warehouse First!');
        return;
      }
      lastSearchedProductList.clear();
      if (warehouseList.length == 1 && warehouseLocationList.isEmpty) {
        await getInventoryWarehouseData(false);
      }
      var item = BillingProductListModel();
      productList.add(item);
      var check = await openInventoryBottomSheet(item);
      if (check == false) {
        productList.remove(item);
      }
    } finally {
      productList.refresh();
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  Future<List<String>> getAutoSearchInventoryProduct(String name) async {
    List<String> returnList = [];
    try {
      if (name.length > 2 && name.length < 15) {
        var response = await appService.GetDetailsByThreeParam(
          'Inventory',
          'GetAutoSearchInventoryProduct',
          inventoryDetails.value.InventoryViewModel?.WarehouseID,
          receiveByType == 'open' ? true : false,
          name,
        );
        if (response != null) {
          lastSearchedProductList = List<ProductAttributeListModel>.from(
            response['items'].map((x) => ProductAttributeListModel.fromJson(x)),
          );
        }
      } else {
        await Future.delayed(Durations.medium1);
      }
      returnList = lastSearchedProductList.map((e) => e.Name.value).toList();
    } on Exception catch (e) {
      InsertLog(e);
    }
    return returnList;
  }

  getTransportationTerms() async {
    try {
      listTransportationData.clear();
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=' 'Transportation Terms');
      if (response != null) {
        listTransportationData.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      listTransportationData.refresh();
    }
  }

  getInventoryWarehouseData(bool isSiteWarehouse) async {
    try {
      var warehousedata = await appService.GetDetailsWithoutId(
          'PurchaseOrder', 'GetWarehouseData?IsSiteWarehouse=$isSiteWarehouse');
      warehouseList.clear();
      if (warehousedata != null) {
        for (var response in warehousedata) {
          var insert = WareHouseListVM();
          insert.Id = response['WarehouseId'];
          insert.WarehouseName = response['WarehouseName'];
          warehouseList.add(insert);
        }
        if (warehouseList.length == 1) {
          inventoryDetails.value.InventoryViewModel?.WarehouseID =
              warehouseList.first.Id;
          await onInventoryWarehouseChange(warehouseList.first.Id);
        } else {
          warehouseList.sort((a, b) => (a.Name ?? '')
              .toLowerCase()
              .compareTo((b.Name ?? '').toLowerCase()));
        }
      }
    } catch (e) {
      InsertLog(e);
    } finally {
      warehouseList.refresh();
    }
  }

  onInventoryWarehouseChange(String? warehouseId) async {
    try {
      if (receiveByType != 'Inventory') {
        productList.value =
            await getWarehouseLocation(warehouseId, productList.toList());
        productList.value =
            await getWarehouseStock(warehouseId, productList.toList());
      } else {
        await loadProductAttribute();
        await getLocationbyWarehouseId(warehouseId);
      }
      if (productList.isNotEmpty) {
        await getLocationStock(productList.first);
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      productList.refresh();
    }
  }

  getLocationbyWarehouseId(String? warehouseId) async {
    try {
      var response = await appService.GetDetailsById(
          'WarehouseLocation', 'GetLocationbyWarehouseId', warehouseId);
      if (response != null) {
        warehouseLocationList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        if (warehouseLocationList.length == 1) {
          var locationId = warehouseLocationList.first.Id;
          for (var item in productList) {
            item.WarehouseId = locationId;
          }
        } else {
          var location = warehouseLocationList
              .firstWhereOrNull((element) => element.IsDefaultLocation == true);
          if (location != null) {
            isDefaultLocationId = location.Id.value;
            for (var item in productList) {
              if (item.WarehouseId.isEmpty) {
                item.WarehouseId = isDefaultLocationId;
              }
            }
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  loadProductAttribute() {
    // maybe this method redefines all the values to selected products
    if (productList.isEmpty) {
      return;
    } else {}
  }

  String? checkDispatchValidation(String? val, BillingProductListModel item) {
    if (item.CurrentStock != null && item.Adjustment != null) {
      var currentStock = parseFloat(item.CurrentStock);
      var totalOrderBookStock = (item.TotalOrderBookStock);

      if (totalOrderBookStock != null) {
        totalOrderBookStock = parseFloat(item.TotalOrderBookStock);
        currentStock = currentStock + totalOrderBookStock;
      }

      var sameProductLocationData = productList
          .where((p0) =>
              p0.ProductVariantId == item.ProductVariantId &&
              p0.WarehouseId == item.WarehouseId)
          .toList();
      if (sameProductLocationData.isNotEmpty) {
        var enterQty = 0.00;
        for (var data in sameProductLocationData) {
          enterQty =
              enterQty + (data.Adjustment.value / data.UnitConversionQty.value);
        }

        if (enterQty != 0) {
          if (currentStock < enterQty) {
            return "Can't Dispatch more than current stock !!";
          }
        }
      }
    }
    return null;
  }

  onInventoryProductTap(BillingProductListModel item) async {
    try {
      if ((inventoryDetails.value.InventoryViewModel?.WarehouseID ?? '') ==
          '') {
        showToastMessage('Please Select Warehouse First!');
        return;
      }
      lastSearchedProductList.clear();
      if (warehouseList.length == 1 && warehouseLocationList.isEmpty) {
        await getInventoryWarehouseData(false);
      }
      var duplicateTheItem = item.toJson();
      var check = await openInventoryBottomSheet(item);
      if (check == false) {
        item = BillingProductListModel.fromJson(duplicateTheItem);
      }
    } finally {
      productList.refresh();
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
