import 'dart:developer';

import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/ProductSerial/scan_product_view.dart';
import 'package:octabees/all_models.dart';

class InventoryTransactionController extends GetxController {
  // #region define variables here;
  late APIRepository appServices;
  Rx<InventorySearch> inventorySearch = InventorySearch().obs;
  RxList<InventoryHistory> projectInventoryHistoryList =
      <InventoryHistory>[].obs;
  OrderListModel order = OrderListModel();
  RxList<IDValuePair> filterStatusList = <IDValuePair>[].obs,
      serialList = <IDValuePair>[].obs;
  RxString action = ''.obs,
      inventoryHeader =
          ''.obs; // this variable userd for StaticInventoryDetails
  String receiveMaterialBy =
      ''; // this variable userd for StaticInventoryDetails
  Rx<InventoryEditDetail> invDetails = InventoryEditDetail().obs;
  RxList<ProductCategoryList> categoryList = <ProductCategoryList>[].obs;
  RxList<WarehouseViewModel> warehouseList = <WarehouseViewModel>[].obs;
  RxList<InventoryList> inventoryList = <InventoryList>[].obs;
  RxList<ProductAttributeListModel> productList =
      <ProductAttributeListModel>[].obs;
  RxList<MRTransactionList> mRTransactionList = <MRTransactionList>[].obs;
  int inventoryStart = 0, draw = 0, inventoryTotalRecords = 0;
  String inventoryHistoryType = 'Inventory';
  RxList<Product_Variant_Data_MP> productVariantList =
      <Product_Variant_Data_MP>[].obs;
  var mapStatusList = [
    {'Id': '-1', 'Name': 'All'},
    {'Id': '1', 'Name': 'RECEIVED STOCK'},
    {'Id': '2', 'Name': 'DISPATCH STOCK'},
    {'Id': '3', 'Name': 'TRANSFER STOCK'},
    {'Id': '4', 'Name': 'BOOK STOCK'},
    {'Id': '5', 'Name': 'SCRAP STOCK'},
    {'Id': '6', 'Name': 'RELEASE BOOKED STOCK'},
    {'Id': '7', 'Name': 'REMOVE STOCK'},
    {'Id': '8', 'Name': 'CONSUME'},
    {'Id': '9', 'Name': 'OPEN STOCK'},
    {'Id': '10', 'Name': 'RETURN STOCK'},
    {'Id': '11', 'Name': 'MO TRANSFER STOCK'},
    {'Id': '12', 'Name': 'ASSEMBLING PRODUCT'},
    {'Id': '13', 'Name': 'ISSUE MATERIAL'},
    {'Id': '14', 'Name': 'CUSTOMER RETURN'},
    {'Id': '15', 'Name': 'CUSTOMER REPLACEMENT'},
    {'Id': '16', 'Name': 'VENDOR REPLACEMENT'},
    {'Id': '17', 'Name': 'VENDOR RETURN'},
    {'Id': '18', 'Name': 'DCN RECEIVED'},
  ];
  var mapSerialList = [
    {'Id': '-1', 'Name': 'All'},
    {'Id': '0', 'Name': 'Completed'},
    {'Id': '1', 'Name': 'Pending'},
    {'Id': '2', 'Name': 'InProgress'}
  ];
  // #endregion
  // #region controller specific methods
  @override
  void onInit() {
    appServices = APIRepository();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      inventoryHistoryType = arguments['InventoryHistoryType'] ?? '';
      if ((arguments['OrderDetails'] ?? '') != '') {
        var jsonOrder = arguments['OrderDetails'];
        order = OrderListModel.fromJson(jsonOrder);
      }
    }
    super.onInit();
  }

  @override
  onReady() async {
    try {
      if (inventoryHistoryType == 'ProjectInventory') {
        log('ProjectInventoryHistory');
        await getInventoryHistoryList();
      } else if (inventoryHistoryType == 'MaterialRequisition') {
        log('MaterialRequisitionHistory');
        await getMRHistoryList();
      } else {
        log('InventoryTransaction');
        await setInventoryTransactionVariable();
      }
    } catch (ex) {
      showToastMessage('Error while fetching data', Type: 2);
      Get.back();
    }

    super.onReady();
  }

  void onDispose() async {
    Get.delete<InventoryTransactionController>();
    super.onDelete();
  }
  // #endregion

  /// this method returns the KBasicInfoId as of now <br/> because KProjectId will be used when user select Project while navigating from Layout>materials <br/> --implementation pending
  String checkAndReturnId() {
    return KProjectId.hasValue ? KProjectId.string : KBasicInfoId.string;
  }

  setInventoryTransactionVariable() async {
    KIsLoading.value = true;
    try {
      filterStatusList.value = List<IDValuePair>.from(
          mapStatusList.map((x) => IDValuePair.fromJson(x)));
      serialList.value = List<IDValuePair>.from(
          mapSerialList.map((x) => IDValuePair.fromJson(x)));
      await getWarehouseData();
      await getProductCategory();
      await clearSearch();
    } on Exception catch (e) {
      rethrow;
    } finally {
      filterStatusList.refresh();
      serialList.refresh();
      KIsLoading.value = false;
    }
  }

  getInventoryHistoryList() async {
    KIsLoading.value = true;
    try {
      var response = await appServices.GetDetailsWithoutId(
          'Inventory', 'GetInventoryHistoryList?ID=${checkAndReturnId()}');

      if (response != null) {
        projectInventoryHistoryList.value = List<InventoryHistory>.from(
            response['_InventoryHistory']
                .map((e) => InventoryHistory.fromJson(e))).toList();
        for (var value in projectInventoryHistoryList) {
          value.Replacementflg = false;

          if (value.InventoryStatus == 1 && value.ReplacementType == 1) {
            value.Status = 'Customer Return';
            value.StatusColor = '#755200';
            value.Replacementflg = true;
          } else if (value.InventoryStatus == 2 && value.ReplacementType == 1) {
            value.Status = 'Customer Replacement';
            value.StatusColor = '#ff8000';
            value.Replacementflg = true;
          } else {
            if (value.InventoryStatus == 1 && value.Status == 'Return') {
              value.StatusColor = 'red';
            } else if (value.InventoryStatus == 1 &&
                value.Status == 'DCN Received') {
              value.StatusColor = '#f39c12';
            } else if (value.InventoryStatus == 2 &&
                !(value.IsTransferStock ?? false)) {
              value.StatusColor = '#3c8dbc';
            } else if (value.InventoryStatus == 2 &&
                (value.IsTransferStock ?? false)) {
              value.Status = 'Transfer Dispatch Stock';
              value.StatusColor = '#e35959';
            } else if (value.InventoryStatus == 4) {
              value.StatusColor = 'saddlebrown';
            } else if (value.InventoryStatus == 6 ||
                value.InventoryStatus == 6) {
              value.StatusColor = '#607d8b';
            } else if (value.InventoryStatus == 8) {
              value.StatusColor = '#ffbc00';
            }
          }
        }
      }
      projectInventoryHistoryList.refresh();
    } catch (e) {
      InsertLog(e);
      rethrow;
    }
    KIsLoading.value = false;
  }

  openTranscationDetails(InventoryList item) async {
    try {
      KIsLoading.value = true;
      // await getWarehouseData(false);
      if (item.InventoryStatus == 1 &&
          item.IsReturn == null &&
          item.IsOpenStock == null) {
        action.value = 'Add';
        inventoryHeader.value = 'Receive Stock';
      } else if (item.InventoryStatus == 2 && item.IsReturn == null) {
        action.value = 'Remove';
        inventoryHeader.value = 'Dispatch Stock';
        // GetTransportationTerms("Transportation Terms");
      } else if (item.InventoryStatus == 4) {
        action.value = 'Book';
        inventoryHeader.value = 'Booked Stock';
      } else if (item.InventoryStatus == 6) {
        action.value = 'Release';
        inventoryHeader.value = 'Release Booked Stock';
      } else if (item.InventoryStatus == 7) {
        action.value = 'StockRemove';
        inventoryHeader.value = 'Remove Stock';
        //GetProductReason("Reason");
      } else if (item.InventoryStatus == 8) {
        action.value = 'Consume';
        inventoryHeader.value = 'Consume Stock';
      } else if (item.InventoryStatus == 1 &&
          (item.IsReturn ?? false) &&
          item.IsOpenStock == null) {
        action.value = 'Return';
        inventoryHeader.value = 'Return Stock';
      } else if (item.InventoryStatus == 2 && (item.IsReturn ?? false)) {
        action.value = 'Return';
        inventoryHeader.value = 'Return Stock';
        //GetProductReason("Reason");
      } else if (item.InventoryStatus == 1 &&
          (item.IsOpenStock ?? false) &&
          item.IsReturn == null) {
        action.value = 'Open';
        inventoryHeader.value = 'Open Stock';
      }

      // if (item.InventoryStatus == 4 || item.InventoryStatus == 6) {
      //   ShowRelease = false;
      // } else {
      //   ShowRelease = true;
      // }
      await getInventoryById(item.Id ?? '');
      await getLoadLocationWiseStock();
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error while Fetching Data', Type: 2);
    }
    KIsLoading.value = false;
  }

  inventoriesSearch() async {
    inventoryStart = 0;
    inventoryTotalRecords = 0;
    inventoryList.clear();
    await getInventoryList(callback: (addToList) {
      inventoryList.clear();
      inventoryList.addAll(addToList);
      inventoryList.refresh();
    });
  }

  clearSearch() async {
    inventorySearch.value = InventorySearch();
    await inventoriesSearch();
  }

  getInventoryById(String inventoryId) async {
    try {
      invDetails.value = InventoryEditDetail();
      productList.clear();
      var response = await appServices.GetDetailsById(
          'Inventory', 'GetInventoryDatabyId', inventoryId);
      invDetails.value = InventoryEditDetail.fromJson(response);
      productList.value = invDetails.value.ProductAttributeList ?? [];
      for (var element in productList) {
        element.Name = element.Variants ?? '';
        element.CustomerWarranty =
            element.CustomerWarranty.value.contains('NaN')
                ? ''
                : element.CustomerWarranty;
        element.CompanyWarranty = element.CompanyWarranty.value.contains('NaN')
            ? ''
            : element.CompanyWarranty;
      }
    } catch (e) {
      InsertLog(e);
      rethrow;
    }
  }

  getLoadLocationWiseStock() async {
    try {
      var lstProductWarehouseLocationData = [];
      for (var value in productList) {
        lstProductWarehouseLocationData.add({
          'ProductVariantId': value.ProductVariantId,
          'LocationId': value.WarehouseLocationId,
          'WarehouseId': invDetails.value.InventoryViewModel?.WarehouseID ?? '',
          'OrderId': invDetails.value.InventoryViewModel?.SalesOrderID ?? '',
        });

        value.CurrentStock = 0;
        value.TotalOrderBookStock = 0;
      }
      if (lstProductWarehouseLocationData.isNotEmpty &&
          (invDetails.value.InventoryViewModel?.WarehouseID ?? '') != '') {
        var response = await appServices.SaveData('Inventory',
            'GetProductLocationStock', lstProductWarehouseLocationData);

        var tempList = List<ProductLocationStock>.from(
            response.map((x) => ProductLocationStock.fromJson(x)));

        for (var value in productList) {
          var stockData = tempList
              .where((element) =>
                  element.ProductVariantId == value.ProductVariantId)
              .toList();

          if (stockData.isNotEmpty) {
            value.TotalOrderBookStock = stockData[0].TotalOrderBookStock;
            if ((stockData[0].TotalBookStock ?? 0) > 0) {
              value.CurrentStock = ((stockData[0].CurrentStock ?? 0) -
                  (stockData[0].TotalBookStock ?? 0));
              value.BookedStock = stockData[0].TotalBookStock;
            } else {
              value.CurrentStock = stockData[0].CurrentStock;
              value.BookedStock = 0;
            }

            // value.CurrentStock = (value.CurrentStock)
            //     .toFixed(_stockData[0].UOMDecimalPoint);
            // value.TotalOrderBookStock = (parseFloat(value.TotalOrderBookStock))
            //     .toFixed(_stockData[0].UOMDecimalPoint);
            // value.BookedStock = (parseFloat(value.BookedStock))
            //     .toFixed(_stockData[0].UOMDecimalPoint);
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    } finally {
      productList.refresh();
    }
  }

  getProductCategory() async {
    try {
      var response = await appServices.GetDetailsWithoutId(
          'Product', 'GetProductCategories');
      if (response != null) {
        categoryList.value = List<ProductCategoryList>.from(
            response.map((x) => ProductCategoryList.fromJson(x)));
        categoryList.refresh();
      }
    } on Exception catch (e) {
      InsertLog(e);
      rethrow;
    }
  }

  onLazyLoad() async {
    if (inventoryStart < inventoryTotalRecords) {
      await getInventoryList();
    }
  }

  getInventoryList({Function? callback}) async {
    KIsLoading.value = true;
    try {
      inventorySearch.value.start = inventoryStart;
      inventorySearch.value.length = kLength;
      inventorySearch.value.draw = draw.toString();
      inventorySearch.value.UserRole = KUserRole;
      // inventorySearch.value.ProjectId = checkAndReturnId();
      var response = await appServices.SaveData(
          'Inventory', 'GetInventoryList', inventorySearch.toJson());

      if (response != null) {
        inventoryStart += kLength;
        draw++;
        inventoryTotalRecords = response['recordsFiltered'];
        var addToList = List<InventoryList>.from(
          response['data'].map((x) => InventoryList.fromJson(x)),
        );

        for (var data in addToList) {
          if (data.InventoryStatus != null) {
            if (data.InventoryStatus == 1 &&
                data.Status == false &&
                data.IsApproval == true) {
              data.statusName = 'Rejected Stock';
              data.statusColor = '#dd4b39';
            } else if (data.QcStatus.hasValue &&
                data.PurchaseOrderID.hasValue) {
              if (data.QcStatus == 'Received Stock' &&
                  data.IsApproval == true &&
                  data.Status != true) {
                data.statusName = 'Pending Stock';
                data.statusColor = '#ee7921';
              } else if (data.QcStatus == 'Received Stock') {
                data.statusName = data.QcStatus;
                data.statusColor = '#00a65a';
              } else if (data.QcStatus == 'In progress QC') {
                data.statusName = data.QcStatus;
                data.statusColor = 'SANDYBROWN';
              } else if (data.QcStatus == 'Pending QC') {
                data.statusName = data.QcStatus;
                data.statusColor = '#d2d6de';
              } else if (data.QcStatus == 'QC Failed') {
                data.statusName = data.QcStatus;
                data.statusColor = '#dd4b39';
              }
            }
            if (data.InventoryStatus == 1 &&
                data.Status != true &&
                data.IsApproval == true &&
                data.statusName != 'Rejected Stock') {
              data.statusName = 'Pending Stock';
              data.statusColor = '#ee7921';
            }
            if (data.InventoryStatus == 1 && (data.IsTransferStock ?? false)) {
              data.statusName = 'Transfer Received Stock';
              data.statusColor = '#6f8959';
            } else if (data.InventoryStatus == 2 &&
                (data.IsTransferStock ?? false)) {
              data.statusName = 'Transfer Dispatch Stock';
              data.statusColor = '#e35959';
            }
            if (data.statusName.isEmpty) {
              if (data.InventoryStatus == 1 &&
                  data.SalesOrderID == null &&
                  data.PurchaseOrderID == null &&
                  data.IsReturn == null &&
                  (data.IsOpenStock ?? false)) {
                data.statusName = 'Opening Stock';
                data.statusColor = '#f39c12';
              } else {
                if (data.InventoryStatus == 1 &&
                    data.SalesOrderID == null &&
                    data.PurchaseOrderID == null &&
                    data.IsReturn == null &&
                    data.IsOpenStock == null) {
                  data.statusName = 'Received Stock';
                  data.statusColor = '#00a65a';
                } else if (data.InventoryStatus == 2 &&
                    data.SalesOrderID == null &&
                    data.PurchaseOrderID == null &&
                    data.IsReturn == null) {
                  data.statusName = 'Dispatch Stock';
                  data.statusColor = '#3c8dbc';
                } else if (data.InventoryStatus == 3 &&
                    data.SalesOrderID == null &&
                    data.PurchaseOrderID == null &&
                    data.IsReturn == null) {
                  data.statusName = 'Move Stock';
                  data.statusColor = '#00a65a';
                } else if (data.InventoryStatus == 1 &&
                    data.SalesOrderID != null &&
                    data.ManufacturingOrder == null &&
                    data.IsReturn == null &&
                    data.IsOpenStock == null) {
                  data.statusName = 'Return Stock';
                  data.statusColor = '#dd4b39';
                } else if (data.InventoryStatus == 1 &&
                    data.ManufacturingOrder == null &&
                    (data.IsReturn ?? false) &&
                    data.IsOpenStock == null) {
                  data.statusName = 'Return Stock';
                  data.statusColor = '#dd4b39';
                } else if (data.InventoryStatus == 1 &&
                    data.SalesOrderID != null &&
                    (data.IsReturn ?? false) &&
                    data.IsOpenStock == null) {
                  data.statusName = 'Return Stock';
                  data.statusColor = '#dd4b39';
                } else if (data.InventoryStatus == 2 &&
                    data.SalesOrderID != null &&
                    data.ManufacturingOrder == null &&
                    data.IsReturn == null) {
                  data.statusName = 'Dispatch Stock';
                  data.statusColor = '#3c8dbc';
                } else if (data.InventoryStatus == 1 &&
                    data.SalesOrderID != null &&
                    data.ManufacturingOrder != null &&
                    data.IsReturn == null &&
                    data.IsOpenStock == null) {
                  data.statusName = 'Transfer Stock';
                  data.statusColor = '#ff8181';
                } else if (data.InventoryStatus == 2 &&
                    data.SalesOrderID != null &&
                    data.ManufacturingOrder != null &&
                    data.IsReturn == null) {
                  data.statusName = 'Issue Material';
                  data.statusColor = '#00c0ef';
                } else if (data.InventoryStatus == 2 &&
                    data.AssemblingDisassemblingId != null) {
                  data.statusName = 'Issue Material';
                  data.statusColor = '#00c0ef';
                } else if (data.InventoryStatus == 1 &&
                    data.PurchaseOrderID != null &&
                    data.IsReturn == null &&
                    data.IsOpenStock == null) {
                  data.statusName = 'Received Stock';
                  data.statusColor = '#00a65a';
                } else if (data.InventoryStatus == 2 &&
                    data.PurchaseOrderID != null &&
                    data.IsReturn == null) {
                  data.statusName = 'Return Stock';
                  data.statusColor = '#dd4b39';
                } else if (data.InventoryStatus == 2 &&
                    (data.IsReturn ?? false)) {
                  data.statusName = 'Return Stock';
                  data.statusColor = '#dd4b39';
                } else if (data.InventoryStatus == 5) {
                  data.statusName = 'Scrap Stock';
                  data.statusColor = '#EF9A9A';
                } else if (data.InventoryStatus == 4) {
                  data.statusName = 'Book';
                  data.statusColor = 'saddlebrown';
                } else if (data.InventoryStatus == 6) {
                  data.statusName = 'Release';
                  data.statusColor = '#607d8b';
                } else if (data.InventoryStatus == 7) {
                  data.statusName = 'Removed';
                  data.statusColor = '#ff5722';
                } else if (data.InventoryStatus == 8) {
                  data.statusName = 'Consume';
                  data.statusColor = '#ffbc00';
                }
              }
              if (data.InventoryStatus == 1 && data.ReplacementType == 1) {
                data.statusName = 'Customer Return';
                data.statusColor = '#755200';
              }
              if (data.InventoryStatus == 2 && data.ReplacementType == 1) {
                data.statusName = 'Customer Replacement';
                data.statusColor = '#ff8000';
              }
              if (data.InventoryStatus == 1 && data.ReplacementType == 2) {
                data.statusName = 'Vendor Replacement';
                data.statusColor = '#eed106';
              }
              if (data.InventoryStatus == 2 && data.ReplacementType == 2) {
                data.statusName = 'Vendor Return';
                data.statusColor = '#f105f5';
              }
              if (data.InventoryStatus == 2 &&
                  data.AssemblingDisassemblingId != null) {
                data.statusName = 'Issue Material';
                data.statusColor = '#00c0ef';
              }
              if (data.InventoryStatus == 1 &&
                  data.AssemblingDisassemblingId != null) {
                data.statusName = 'Assembling Product';
                data.statusColor = '#80cbc4';
              }
              if (data.InventoryStatus == 1 && data.DCNReceiveId != null) {
                data.statusName = 'DCN Received';
                data.statusColor = '#f39c12';
              }
            }
          }
        }

        if (callback != null) {
          callback(addToList);
        } else {
          inventoryList.addAll(addToList);
        }
      }

      inventoryList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  getWarehouseData() async {
    try {
      var warehousedata = await appServices.GetDetailsWithoutId(
          'PurchaseOrder', 'GetWarehouseData?IsSiteWarehouse=true');
      warehouseList.value = List<WarehouseViewModel>.from(
        warehousedata.map((x) => WarehouseViewModel.fromJson(x)),
      );

      if (warehouseList.length == 1) {
        inventorySearch.value.WarehouseID = warehouseList.first.Id;
      }
      warehouseList.refresh();
    } catch (e) {
      InsertLog(e);
      rethrow;
    }
  }

  onBarcodeTap(ProductAttributeListModel item) async {
    var map = {
      'ProjectId': item.PurchaseOrderID,
      'InventoryId': item.InventoryId,
      'action': action.string,
      'ProductId': item.ProductVariantId,
      'ProductName': item.Name,
      'ProductGroupId': item.ProductCategory,
      'ProductUOM': item.UnitConversionUOM
    };
    await Get.to(() => const ProductSerialList(), arguments: map);
    KIsLoading.value = true;
    await getInventoryById(item.InventoryId ?? '');
    await getLoadLocationWiseStock();
    KIsLoading.value = false;
  }

  getMRHistoryList() async {
    KIsLoading.value = true;
    try {
      var response = await appServices.GetDetailsWithoutId(
          'Inventory', 'GetInventoryHistoryList?ID=${checkAndReturnId()}');

      if (response != null) {
        mRTransactionList.value = List<MRTransactionList>.from(
            response['_MRCreatedList']
                .map((e) => MRTransactionList.fromJson(e))).toList();
      }
      mRTransactionList.refresh();
    } catch (e) {
      InsertLog(e);
      rethrow;
    } finally {
      KIsLoading.value = false;
    }
  }

  searchProductVariant(String search) async {
    try {
      var response = await appServices.GetDetailsWithoutId('Common',
          'GetProductVariantDatabyProductId?Id=null&param_1=null&ProductId=null&Searchcharacter=$search');
      if (response != null) {
        productVariantList.value = List<Product_Variant_Data_MP>.from(
          response['items'].map((x) => Product_Variant_Data_MP.fromJson(x)),
        );
      }
      productVariantList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }
}
