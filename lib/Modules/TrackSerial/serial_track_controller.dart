import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/all_models.dart';

import '../Others/common.dart';

class SerialTrackingController extends GetxController {
  // #region Define varibales here
  final TextEditingController serialnoTextController = TextEditingController();
  RxBool clearQuickSearch = false.obs;
  late APIRepository appService;
  ProductSerialTrackSearch serialSearch = ProductSerialTrackSearch();
  RxList<ProductSerialTrackList> serialNoList = <ProductSerialTrackList>[].obs;

  int draw = 1, start = 0, totalRecords = 0;
  // #endregion
  // #region Controller specific Methods
  @override
  void onInit() {
    appService = APIRepository();
    super.onInit();
  }

  @override
  void onReady() {
    KIsLoading.value = false;
    super.onReady();
  }

  // #endregion
  Future<String> scanCode() async {
    String barcodeScanRes = '';
    try {
      barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
          '#ff6666', 'Cancel', false, ScanMode.BARCODE);
      if (barcodeScanRes == '-1') {
        barcodeScanRes = '';
      }
      print(barcodeScanRes);
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    return barcodeScanRes;
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getSerialList();
    }
  }

  search() async {
    start = 0;
    totalRecords = 0;
    serialNoList.clear();
    await getSerialList();
  }

  getSerialList({Function? callback}) async {
    KIsLoading.value = true;
    try {
      if (!IsNullOrEmpty(serialnoTextController.text)) {
        serialSearch.draw = draw.toString();
        serialSearch.length = kLength;
        serialSearch.start = start;
        serialSearch.IsSearch = true;
        serialSearch.SerialNo = serialnoTextController.text;
        var response = await appService.SaveData('ProductSerialTrack',
            'GetProductSerialTrackById', serialSearch.toJson());
        if (response != null) {
          totalRecords = response['recordsFiltered'];
          start += kLength;
          var addToList = List<ProductSerialTrackList>.from(
              response['data'].map((e) => ProductSerialTrackList.fromJson(e)));

          for (var data in addToList) {
            data.CustomerName = (data.CustomerName ?? '')
                .replaceAll('<b>', '')
                .replaceAll('</b>', '');

            if (data.InventoryStatus != null) {
              if (!IsNullOrEmpty(data.QcStatus) &&
                  !IsNullOrEmpty(data.PurchaseOrderID)) {
                if (data.QcStatus == 'Received Stock') {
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
                  (data.IsTransferStock ?? false)) {
                data.statusName = 'Transfer Received Stock';
                data.statusColor = '#6f8959';
              } else if (data.InventoryStatus == 2 &&
                  (data.IsTransferStock ?? false)) {
                data.statusName = 'Transfer Dispatch Stock';
                data.statusColor = '#e35959';
              }
              if (IsNullOrEmpty(data.statusName)) {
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
                      data.InventoryReferenceId == null &&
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
                if (data.InventoryStatus == 1 &&
                    data.InventoryReferenceId != null) {
                  data.statusName = 'DCN Received';
                  data.statusColor = '#f39c12';
                }
              }
            }
          }

          if (callback != null) {
            callback(addToList);
          } else {
            serialNoList.addAll(addToList);
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }
}
