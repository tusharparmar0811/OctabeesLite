import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/all_models.dart';

class ScanProductController extends GetxController {
// #region  Variable Declaration
  late APIRepository appService;
  String kProjcetId = '', action = 'Remove';
  var deliveryChalanList = <InventoryHistory>[].obs;
  var productList = <InventoryHistory>[].obs;
  var selectedInventoryId = '', selectedProductId = '', selectedCategoryId = '';
  var productSerialList = <ProductInventoryListVM>[].obs;
  var editCaseEmptySerialList = <ProductInventoryListVM>[];
  var saveSerialList = <ProductSerial>[],
      editCaseFilledSerialList = <ProductSerial>[];
  RxBool isFromInventory = false.obs;
  final TextEditingController searchTextController = TextEditingController();
  var generateSerial = GenerateSerialNoModel().obs;
  RxBool loadingSerialNo = true.obs;
  String selectedProductUnitString = '';
  RxInt selectedPageNo = 0.obs;
  List<PalletWiseGroup> palletGroupList = [];
  PalletWiseGroup? selectedGroupToShow;
  List<String> allSerialNo = [];
  String routingLocation = '';
  // #endregion
// #region Controller Specific Methods
  @override
  void onInit() {
    appService = APIRepository();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      kProjcetId = arguments['ProjectId'] ?? '';
      routingLocation = arguments['RoutingLocation'] ?? '';
      selectedInventoryId = arguments['InventoryId'] ??
          ''; // this InventoryId only comes when navigate from Project >View > serial# from
      action = arguments['action'] ?? 'Remove';
      action = action.replaceAll(' ', '');
      selectedProductId = arguments['ProductId'] ?? '';
      selectedCategoryId = arguments['ProductGroupId'] ?? '';
      searchTextController.text = arguments['ProductName'] ?? '';
      selectedProductUnitString = arguments['ProductUOM'] ?? '';
      selectedPageNo.value = 0;
      if (selectedInventoryId.hasValue) {
        isFromInventory.value = true;
      }
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;
    try {
      if (selectedInventoryId.isEmpty) {
        await getInventoryHistoryList();
        isFromInventory.value = false;
      } else {
        isFromInventory.value = true;
        // await getInventoryById(selectedInventoryId);
        await getProductSerialNoById();
      }
      loadingSerialNo.value = false;
      super.onReady();
    } catch (e) {
      showToastMessage('Error while Fetching Data');
      Get.back();
    }
    KIsLoading.value = false;
  }

  @override
  void onClose() {
    Get.delete<ScanProductController>();
    selectedPageNo.value = 0;
    super.onClose();
  }
// #endregion

  getInventoryHistoryList() async {
    try {
      deliveryChalanList.value = [];
      var response = await appService.GetDetailsWithoutId(
          'Inventory', 'GetInventoryHistoryList?ID=${KBasicInfoId.value}');
      if (response != null && response['_InventoryHistory'] != null) {
        var tempList = List<InventoryHistory>.from(response['_InventoryHistory']
            .map((x) => InventoryHistory.fromJson(x)));
        deliveryChalanList.value =
            tempList.where((element) => element.Status == 'Dispatch').toList();
      }
    } catch (e) {
      InsertLog(e);
      rethrow;
    }
  }

  getInventoryById(String id) async {
    KIsLoading.value = true;
    try {
      log(selectedInventoryId);
      selectedInventoryId = id;
      var response = await appService.GetDetailsWithoutId(
          'Inventory', 'GetInventoryById?ID=$selectedInventoryId');
      if (response != null) {
        productList.value = List<InventoryHistory>.from(
            response.map((x) => InventoryHistory.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Fetching data');
    }
    KIsLoading.value = false;
  }

  getProductSerialNoById() async {
    try {
      productSerialList.clear();
      var response0 = await appService.GetDetailsWithoutId('Inventory',
          'GetProductSerialNoById?InventoryId=$selectedInventoryId&ProductCategoryId=$selectedCategoryId&ProductVariantId=$selectedProductId&ProductBatchNoId=');
      if (response0 != null) {
        var response = ProductSerialListViewModal.fromJson(response0);

        if (response.ProductInventoryList != null &&
            response.ProductInventoryList!.isNotEmpty) {
          for (var index = 0;
              index < response.ProductInventoryList!.length;
              index++) {
            var item = response.ProductInventoryList![index];
            // obj.Id = item.Id;
            // obj.InventoryId = item.InventoryId;
            // obj.ProductVariantId = item.ProductVariantId;
            // obj.ProductCategoryId = item.ProductCategoryId;
            // obj.ProductId = item.ProductId;
            // obj.ProductName = item.ProductName;
            // obj.Adjustment = item.Adjustment;
            // obj.InventoryAdjustment = item.InventoryAdjustment;
            // obj.ProductSerialNo = item.ProductSerialNo;
            // obj.Pallet = item.Pallet;
            // obj.BatchNo = item.BatchNo;
            // obj.ProductCode = item.ProductCode;
            // obj.ProductCategory = item.ProductCategory;
            // obj.ExpiryDate = item.ExpiryDate;
            // obj.IsKitProduct = item.IsKitProduct;
            // obj.Order = item.Order;
            // if (item.ExpiryDate != null) {
            //     obj.ExpiryDate = item.ExpiryDate
            // }
            // else {

            // }
            productSerialList.add(item);
            if (item.ProductSerialNo.isEmpty) {
              editCaseEmptySerialList.add(item);
            } else {
              allSerialNo.add(item.ProductSerialNo.value);
              editCaseFilledSerialList
                  .add(ProductSerial.fromJson(item.toJson()));
            }
          }
        }
      }
      productSerialList.refresh();
    } catch (e) {
      InsertLog(e);
      showToastMessage('An error occurred while retrieving data!');
    }
  }

  Future<String?> scanBarcode() async {
    String? barcodeScanRes;
    try {
      barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
          'yellow', 'Cancel', false, ScanMode.DEFAULT);
      if (barcodeScanRes == '-1') {
        barcodeScanRes = null;
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    return barcodeScanRes;
  }

  checkDuplicateNSave({bool checkProductSerial = true}) async {
    KIsLoading.value = true;
    saveSerialList.clear();
    var object1 = {};
    var result1 = [];
    for (var item in productSerialList) {
      var temp = ProductSerial.fromJson(item.toJson());
      temp.InventoryId = selectedInventoryId;
      temp.ProductSerialCheck = checkProductSerial;

      if (temp.ProductSerialNo != '' && temp.ProductSerialNo != null) {
        if (object1[temp.ProductSerialNo] == null) {
          object1[temp.ProductSerialNo] = 0;
        }
        object1[temp.ProductSerialNo] += 1;
      }
      saveSerialList.add(temp);
    }

    object1.forEach((key, value) {
      if (key != null) {
        if (value >= 2) {
          result1.add(key);
        }
      }
    });

    if (result1.isNotEmpty) {
      var message =
          "Serial numbers '${result1.join(',')}' is duplicate in the list";

      showAlertDialog(
        'Alert!',
        message,
        cancelText: 'NO',
        cancelColor: Colors.red,
        confirmText: 'YES',
        onConfirm: () async {
          Get.back();
          await checkSerialNo();
          KIsLoading.value = false;
        },
      );
      KIsLoading.value = false;
      return false;
    }
    await checkSerialNo();
    KIsLoading.value = false;
  }

  checkSerialNo() async {
    KIsLoading.value = true;
    if (action == 'Remove' ||
        action == 'Book' ||
        action == 'Release' ||
        action == 'StockRemove' ||
        action == 'true') {
      List jsonList = saveSerialList.map((player) => player.toJson()).toList();
      final response = await appService.SaveData(
          'Inventory', 'CheckSerialNumbers', jsonList);
      if (response == 'OK') {
        await saveProductSerial();
      } else {
        showToastMessage(response);
        KIsLoading.value = false;
      }
    } else {
      await saveProductSerial();
    }
  }

  saveProductSerial({bool fromPalletInstallation = false}) async {
    try {
      List jsonList = saveSerialList.map((player) => player.toJson()).toList();
      var response =
          await appService.SaveData('Inventory', 'SaveProductSerial', jsonList);
      if (response != null) {
        if (response['Msg'] == 1) {
          Get.back();
          showToastMessage('Data Saved successfully.', Type: 1);
        } else {
          if (response['msgshow'] == 'NotExist') {
            var msg1 = response['Msg'].substring(0, response['Msg'].length - 1);
            var msg = "Serial No '$msg1' not Exist in the System!!";
            showToastMessage(msg);
          } else if (response['msgshow'] == 'Exist') {
            var msg1 = response['Msg'].substring(0, response['Msg'].length - 1);
            var msg = "Serial numbers '$msg1' already exist!";
            KIsLoading.value = false;
            showAlertDialog(
              'Alert!',
              '$msg \nAre you sure want to Save?',
              cancelText: 'NO',
              cancelColor: Colors.red,
              confirmText: 'YES',
              onConfirm: () async {
                Get.back();
                if (fromPalletInstallation) {
                  await savePalletWiseItems(checkProductSerial: false);
                } else {
                  await checkDuplicateNSave(checkProductSerial: false);
                }
              },
            );
          } else if (response['msgshow'] == 'Replacement') {
            var msg = response['Msg'].substring(0, response['Msg'].length - 1);
            showToastMessage(msg);
          } else {
            var msg1 = response['Msg'].substring(0, response['Msg'].length - 1);
            var msg = "Serial No '$msg1' Already dispatched in the Warehouse !";
            showToastMessage(msg);
          }
          KIsLoading.value = false;
          return false;
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }

  generateSerials() {
    KIsLoading.value = true;
    loadingSerialNo.value = true;
    try {
      if (generateSerial.value.Start != null &&
          generateSerial.value.End != null) {
        var start = generateSerial.value.Start.value;
        var end = generateSerial.value.End.value;
        for (var serial in productSerialList) {
          if (start <= end) {
            serial.ProductSerialNo =
                generateSerial.value.Prefix.value + start.toString();
            if (generateSerial.value.Padding.hasValue) {
              serial.ProductSerialNo = generateSerial.value.Prefix.value +
                  start
                      .toString()
                      .padLeft(generateSerial.value.Padding.value, '0');
            }
            start = start + 1;
          }
          //  serial.BatchNo = generateSerial.value.BatchNo;
          serial.Pallet = generateSerial.value.Pallet.value;
        }
      } else if (generateSerial.value.Start != null &&
          generateSerial.value.End == null) {
        var start = generateSerial.value.Start.value;

        for (var serial in productSerialList) {
          if (generateSerial.value.Prefix.hasValue) {
            serial.ProductSerialNo =
                generateSerial.value.Prefix.value + start.toString();
            if (generateSerial.value.Padding.hasValue) {
              serial.ProductSerialNo = generateSerial.value.Prefix.value +
                  start
                      .toString()
                      .padLeft(generateSerial.value.Padding.value, '0');
            }
          } else {
            serial.ProductSerialNo = start.toString();
            if (generateSerial.value.Padding.hasValue) {
              serial.ProductSerialNo = start
                  .toString()
                  .padLeft(generateSerial.value.Padding.value, '0');
            }
          }
          // serial.BatchNo = generateSerial.value.BatchNo;
          serial.Pallet = generateSerial.value.Pallet;
          start = start + 1;
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
    KIsLoading.value = false;
    loadingSerialNo.value = false;
  }

  clearSerial() {
    generateSerial.value = GenerateSerialNoModel();
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
  }

  savePalletWiseItems({bool checkProductSerial = true}) async {
    KIsLoading.value = true;
    try {
      if (palletGroupList.isEmpty) {
        showToastMessage('Kindly add Pallet and serial # to Save');
        KIsLoading.value = false;
        return;
      } else if (palletGroupList
              .map((e) => e.SerialNoList.length)
              .reduce((a, b) => a + b) ==
          0) {
        showToastMessage('Kindly add serial # to Save');
        KIsLoading.value = false;
        return;
      }
      List<ProductSerial> listToMatch = [];
      saveSerialList.clear();
      for (PalletWiseGroup group in palletGroupList) {
        for (String serialNo in group.SerialNoList) {
          ProductSerial item = ProductSerial();
          item.Pallet = group.GroupName.value;
          item.ProductSerialNo = serialNo;
          listToMatch.add(item);
        }
      }
      for (var filled in editCaseFilledSerialList) {
        filled.ProductSerialCheck = checkProductSerial;
        saveSerialList.add(filled);
      }
      if (listToMatch.length <= editCaseEmptySerialList.length) {
        for (int i = 0; i < editCaseEmptySerialList.length; i++) {
          var temp =
              ProductSerial.fromJson(editCaseEmptySerialList[i].toJson());
          temp.InventoryId = selectedInventoryId;
          temp.ProductSerialCheck = checkProductSerial;
          if (i < listToMatch.length) {
            var palletSerialNo = listToMatch[i];
            temp.Pallet = palletSerialNo.Pallet;
            temp.ProductSerialNo = palletSerialNo.ProductSerialNo;
          }
          saveSerialList.add(temp);
        }
      }

      await saveProductSerial(fromPalletInstallation: true);
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }
}
