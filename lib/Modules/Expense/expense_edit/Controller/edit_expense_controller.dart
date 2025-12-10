import 'dart:convert';
import 'dart:io';

import 'package:async/async.dart';
import 'package:dio/dio.dart' as dio;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as newhttp;
import 'package:image_picker/image_picker.dart';
import 'package:octabees/Modules/CommonModules/View/popup_project_view.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/all_models.dart';
import 'package:path/path.dart';

import '../../../../Services/storage_service.dart';

class EditExpenseController extends GetxController {
  final GlobalKey<FormBuilderState> expenseFormKey =
      GlobalKey<FormBuilderState>();

  final GlobalKey<ScaffoldState> scaffoldFormKey = GlobalKey<ScaffoldState>();
  late Storage localStorage;
  RxBool isLoading = false.obs;
  RxBool initloading = false.obs;
  RxList<IDValuePair> categoryList = <IDValuePair>[].obs;
  List<PlatformFile> expenseDoc = <PlatformFile>[];
  List<File> cameraImages = <File>[];
  List<PlatformFile>? list_result;
  RxList<IDValuePair> paymentTypeList = <IDValuePair>[].obs;
  RxList<LookupViewModel> parentCategoryList = <LookupViewModel>[].obs;
  dynamic expenseCategory;
  RxList<IDValuePair> employeeList = <IDValuePair>[].obs;
  RxList<IDValuePair> tripList = <IDValuePair>[].obs;
  Rx<ExpenseDetailsModel> objExpense = ExpenseDetailsModel().obs;
  RxList<DocumentDetailsModal> expenseDocumentList =
      <DocumentDetailsModal>[].obs;
  RxList<ExpenseViewModel> expenseList = <ExpenseViewModel>[].obs;
  IDValuePair loggedInUserDetail = IDValuePair();
  RxBool isAmountDisable = false.obs;
  RxBool isDisableRate = false.obs;
  RxBool enableSubField = false.obs;
  RxBool docLoading = false.obs;
  RxString subvalue = ''.obs;
  RxString mappedUserId = ''.obs;
  RxBool kmparRateValdation = false.obs;
  RxBool hideButton = false.obs;
  RxBool showSubmit = false.obs;
  RxBool showApprovalDetails = false.obs;
  RxBool isOneLevelApproved = false.obs;
  String statusNameFromList = '';
  RxString orderId = ''.obs;
  RxBool deleteRight = false.obs;
  RxBool editRight = false.obs;
  RxList<HistoryDetails> expenseHistoryList = <HistoryDetails>[].obs;
  bool isDocMendatory = false, validateDescription = false;
  String baseCurrency = '₹';
  // RxString amount = ''.obs;
  var employeeId;
  double? expenseCappingAmount;
  double? amount;
  RxBool capping = false.obs;
  RxDouble difference = 0.00.obs;
  String? duration;
  String? expenseCategoryId;

  dio.FormData? formData;

  @override
  void onInit() {
    // called immediately after the widget is allocated memory
    kOrderType = 'Expense';
    localStorage = Storage();
    List arguments = Get.arguments ?? [];
    super.onInit();
    KBasicInfoId.value = '';
    if (arguments.isNotEmpty) KBasicInfoId.value = arguments[0] ?? '';
    if (arguments.length > 1) statusNameFromList = arguments[1] ?? '';
    if (arguments.length > 2) kOrderType = arguments[2] ?? '';
    if (kOrderType == 'CustomerOrder') {
      KBasicInfoId.value = arguments[0] ?? '';
      statusNameFromList = arguments[1] ?? '';
      orderId.value = arguments[3] ?? '';
    }
  }

//   @override
//   void onInit() {
//   // called immediately after the widget is allocated memory
//   kOrderType = 'Expense';
//   localStorage = Storage();

//   var arguments = Get.arguments;

//   super.onInit();

//   if (arguments is List && arguments.isNotEmpty) {
//     KBasicInfoId.value = arguments[0] ?? '';
//     if (arguments.length > 1) statusNameFromList = arguments[1] ?? '';
//     if (arguments.length > 2) kOrderType = arguments[2] ?? '';
//     if (kOrderType == 'CustomerOrder') {
//       orderId.value = arguments.length > 3 ? arguments[3] ?? '' : '';
//     }
//   } else if (arguments is Map) {
//     KBasicInfoId.value = arguments['basicInfoId'] ?? '';
//     statusNameFromList = arguments['statusName'] ?? '';
//     kOrderType = arguments['orderType'] ?? 'Expense';
//     if (kOrderType == 'CustomerOrder') {
//       orderId.value = arguments['orderId'] ?? '';
//     }
//   } else {
//     showToastMessage('Erros while fetching data', Type: 4);
//   }
// }

  void onDispose() async {
    kOrderType = '';
    expenseFormKey.currentState?.dispose();
    kmparRateValdation.value = false;
    Get.delete<EditExpenseController>();
    KIsLoading.value = false;
    KBasicInfoId.value = '';
    orderId.value = '';
    super.onDelete();
  }

  @override
  Future<void> onReady() async {
    await onInitCall();
    super.onReady();
  }

  onInitCall() async {
    try {
      KIsLoading.value = true;
      initloading.value = true;
      await setValuesFromStorage();
      objExpense.value.ExpenseDate = DateTime.now();

      await getEmployeUserNameByUserId();
      if (!IsNullOrEmpty(KBasicInfoId.value)) {
        await getExpenseById();
      } else {
        checkEditRights();
        objExpense.value.BranchId = KBranchId;
        // objExpense.value.Amount = 0.00;
        objExpense.value.ExpenseDate = DateTime.now();
      }
      await getExpenseCategory();

      await getEmployeeUserList();

      await getPaymentType();
      await getTripData();
      initloading.value = false;
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      update();
      InsertLog(ex);
    }
  }

  Future<void> setValuesFromStorage() async {
    String cookiesValue =
        await localStorage.getItem('ExpenseUploadBillMandatory');
    if (cookiesValue != '' && cookiesValue.replaceAll(' ', '') == 'true') {
      isDocMendatory = true;
    }
    cookiesValue = await localStorage.getItem('ValidateExpenseDescription');
    if (cookiesValue != '' && cookiesValue.replaceAll(' ', '') == 'true') {
      validateDescription = true;
    }
    String currencyformat = await localStorage.getItem('CurrencyFormat');
    DropdownList? currencyItem = kCurrencyList
        .firstWhereOrNull((element) => element.Name == currencyformat);
    if (currencyItem != null) {
      baseCurrency = currencyItem.SubValue.value;
    }
  }

  getEmployeUserNameByUserId() async {
    List response = await APIRepository()
        .GetDetailsWithoutId('Leaves', 'GetEmployeUserNameByUserId');
    if (response.isNotEmpty) {
      loggedInUserDetail = IDValuePair.fromJson(response[0]);
      mappedUserId.value = response[0]['Id'];
      // objExpense.value.EmployeeId = response[0]['Id'];
      if (IsNullOrEmpty(mappedUserId.value)) {
        objExpense.value.EmployeeId = KUserId.toLowerCase();
      } else {
        objExpense.value.EmployeeId = mappedUserId.value;
      }
      update();
    }
  }

  getExpenseById() async {
    try {
      var response = await APIRepository().GetDetailsWithoutId(
          'Expense', 'GetExpenseById?Id=$KBasicInfoId&param_1=$KUserRole');
      if (response != null) {
        objExpense.value = ExpenseDetailsModel.fromJson(response);
        objExpense.value.IsSubmitted ??= false;
        // objExpense.value.StatusName = statusNameFromList;
        if ((objExpense.value.StatusName == 'Approved' ||
            objExpense.value.StatusName == 'Rejected')) {
          hideButton.value = true;
        }
        if (objExpense.value.LastApprovedAmount != null) {
          isOneLevelApproved.value = true;
        } else {
          isOneLevelApproved.value = false;
        }
        if (!IsNullOrEmpty(objExpense.value.ApprovedByName)) {
          var appovedbyName =
              (objExpense.value.ApprovedByName ?? '').split('@');
          if (appovedbyName.isNotEmpty) {
            objExpense.value.ApprovedByName = appovedbyName[0];
          }
        }
        checkEditRights();
        if (!IsNullOrEmpty(objExpense.value.ExpenseCategoryId)) {
          await getParentExpenseCategory(
              objExpense.value.ExpenseCategoryId ?? '');

          if (!IsNullOrEmpty(objExpense.value.ParentCategoryId)) {
            var parent = parentCategoryList.firstWhereOrNull(
                (p0) => p0.Id == objExpense.value.ParentCategoryId);
            if (parent != null && !IsNullOrEmpty(parent.SubValue)) {
              isDisableRate.value = true;
              kmparRateValdation.value = true;
            }
          }
        }
      }
      objExpense.refresh();
      update();
    } catch (ex) {
      rethrow;
    }
  }

  getExpenseCategory() async {
    try {
      categoryList.clear();
      var response = await APIRepository().GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=ExpenseCategory');
      if (response != null) {
        var tempCategoryList = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        for (IDValuePair item in tempCategoryList) {
          if ((item.ParentId ?? '') != '') {
            categoryList.add(item);
          }
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  getParentExpenseCategory(String id) async {
    try {
      parentCategoryList.clear();
      update();
      var response = await APIRepository()
          .GetDetailsById('Expense', 'ParentExpenseCategory', id);
      if (response != null) {
        parentCategoryList.value = List<LookupViewModel>.from(
            response.map((x) => LookupViewModel.fromJson(x)));
      }
      if (parentCategoryList.length == 1) {
        objExpense.value.ParentCategoryId = parentCategoryList.first.Id ?? '';

        showTravellingField(objExpense.value.ParentCategoryId);
      }
      update();
    } catch (ex) {
      KIsLoading.value = false;
      rethrow;
    }
  }

  showTravellingField(parentId) {
    if (parentId != null) {
      for (var item in parentCategoryList) {
        if (item.Id == parentId) {
          subvalue.value = (item.SubValue ?? '');
          enableSubField.value = false;
          isDisableRate.value = false;

          if (!IsNullOrEmpty(subvalue.value)) {
            enableSubField.value = true;
            List<IDValuePair> expCateGory = categoryList
                .where((e) => e.Id == objExpense.value.ExpenseCategoryId)
                .toList();
            if (expCateGory.isNotEmpty) {
              if (!IsNullOrEmpty(expCateGory[0].SubValue)) {
                isDisableRate.value = true;
                objExpense.value.RatePerKm =
                    double.tryParse(expCateGory[0].SubValue ?? '');
              } else {
                if (IsNullOrEmpty(objExpense.value.Id)) {
                  objExpense.value.RatePerKm = 0;
                  isDisableRate.value = false;
                }
              }
            }
          }
        } else {
          enableSubField.value = false;
          objExpense.value.RatePerKm = 0;
        }
        if (objExpense.value.Km == null) {
          kmparRateValdation.value = false;
        }
      }
      update();
    }
  }

  onExpenseCategoryChange(newValue) {
    KIsLoading.value = true;
    objExpense.value.ExpenseCategoryId = newValue.Id;
    objExpense.value.ParentCategoryId = null;
    expenseCategory = newValue;
    enableSubField.value = false;
    kmparRateValdation.value = false;
    objExpense.value.Km = 0.00;
    objExpense.value.RatePerKm = 0.00;
    objExpense.value.Amount = 0.00;
    if (!IsNullOrEmpty(newValue.Id)) {
      getParentExpenseCategory(newValue.Id);
    }
    KIsLoading.value = false;
    objExpense.refresh();
    update();
  }

  calculateKmRate() {
    if (enableSubField.value == true && (objExpense.value.Amount ?? 0) <= 0) {
      objExpense.value.Amount =
          (objExpense.value.Km ?? 0) * (objExpense.value.RatePerKm ?? 0);
      objExpense.value.Amount = objExpense.value.Amount;
      if (objExpense.value.Km == null) {
        kmparRateValdation.value = false;
        return;
      }
      if ((objExpense.value.Km ?? 0) > 0) {
        kmparRateValdation.value = true;
      } else if ((objExpense.value.RatePerKm ?? 0) > 0) {
        kmparRateValdation.value = true;
      } else {
        kmparRateValdation.value = false;
      }
      objExpense.refresh();
      update();
    }
    // KIsLoading.value = false;
  }

  getEmployeeUserList() async {
    try {
      var response = await APIRepository().GetDetailsWithoutId(
          'AssetUsage', 'GetEmployeeUserList?BranchId=$KBranchId');
      if (response != null) {
        employeeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        bool checkEmpExists = employeeList
            .where((p0) => p0.Id == objExpense.value.EmployeeId)
            .isNotEmpty;
        if (!checkEmpExists) {
          employeeList.insert(0, loggedInUserDetail);
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  getPaymentType() async {
    paymentTypeList.clear();
    try {
      var response = await APIRepository()
          .SaveData('Expense', 'GetPaymentType?Id=PaymentType', null);
      if (response != null) {
        paymentTypeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
        if (IsNullOrEmpty(objExpense.value.Id, checkGuidEmpty: true)) {
          if (paymentTypeList.isNotEmpty) {
            var cash = paymentTypeList.firstWhereOrNull(
                (p0) => (p0.Name ?? '').toLowerCase() == 'Cash'.toLowerCase());
            if (cash != null) {
              objExpense.value.PaymentTypeID = cash.Id;
            }
          }
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  getTripData() async {
    tripList.clear();
    try {
      var response = await APIRepository()
          .GetDetailsById('Expense', 'GetTripData', KBranchId);
      if (response != null) {
        tripList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (ex) {
      rethrow;
    }
  }

  showProjectPopup(id) async {
    isLoading.value = true;
    FocusManager.instance.primaryFocus?.unfocus();
    var result = await Get.to(() => ProjectPopUpView(),
        arguments: ['', 'CustomerOrder,SubOrder,CustomerOrderNew,Lead']);
    isLoading.value = false;
    update();
    isLoading.value = true;
    if (result != null) {
      OrderNoList response = OrderNoList.fromJson(result);
      objExpense.value.OrderId = response.Id;
      objExpense.value.OrderName = response.SearchCompanyName;
    }
    // else {
    //   objExpense.value.OrderId = null;
    //   objExpense.value.OrderId = null;
    //   objExpense.value.OrderName = null;
    // }
    // else {
    //   objExpense.value.OrderId = null;
    //   objExpense.value.OrderId = null;
    //   objExpense.value.OrderName = null;
    // }
    isLoading.value = true;
    update();
    isLoading.value = false;
    update();
  }

  getDocumentByReferenceId() async {
    // KIsLoading.value = true;
    expenseDoc.clear();
    cameraImages.clear();
    docLoading.value = true;
    var response = await APIRepository()
        .GetDetailsById('Expense', 'GetDocumentByReferenceId', KBasicInfoId);
    if (response != null) {
      expenseDocumentList.value = List<DocumentDetailsModal>.from(
          response.map((x) => DocumentDetailsModal.fromJson(x)));
    }
    expenseDocumentList.refresh();
    docLoading.value = false;
    docLoading.refresh();
    // KIsLoading.value = false;
  }

  uploadFile() async {
    try {
      KIsLoading.value = true;
      cameraImages.clear();
      expenseDoc.clear();
      String allowedext =
          await localStorage.getItem('DocumetApplicableExtensions');
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: allowedext.split(','),
        allowCompression: true,
      );
      if (result == null) {
        KIsLoading.value = false;
        return;
      }

      bool preventDocToSave = false;
      List<String> existedDocList = [];
      if (result.isSinglePick) {
        for (var item in result.files) {
          var name = item.name.replaceAll('.${item.extension}', '');
          for (var existedDoc in expenseDocumentList) {
            var checkname = (existedDoc.DocumentName ?? '')
                .replaceAll((existedDoc.DocumentType ?? ''), '');
            if (checkname == name) {
              preventDocToSave = true;
              existedDocList.addIf(!existedDocList.contains(name), name);
            }
          }
          expenseDoc.add(item);
        }
        if (preventDocToSave) {
          showToastMessage(
              'Document Existed Named: ${existedDocList.join(',')}');
          KIsLoading.value = false;
        } else {
          await validateAndSave(true, true, false);
        }
      }
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      update();
      rethrow;
    }
  }

  takeAPhoto() async {
    cameraImages.clear();
    expenseDoc.clear();
    KIsLoading.value = true;
    try {
      String? maxHeight =
          await localStorage.getItem('MOBExpensePhotoMaxHeight');
      if (IsNullOrEmpty(maxHeight)) {
        maxHeight = '1280';
      }
      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 100,
        maxHeight: double.tryParse(maxHeight),
        maxWidth: double.tryParse(maxHeight),
      );
      if (pickedFile != null) {
        cameraImages.add(File(pickedFile.path));
        // Get.back();
      } else {
        KIsLoading.value = false;
        return;
      }
      await validateAndSave(true, true, false);
    } catch (ex) {
      InsertLog(ex);
    }
  }

  validateAndSave(
      bool isFromDocument, bool fromDocument, bool insertDataInDb) async {
    KIsLoading.value = true;
    update();
    final isvalid = expenseFormKey.currentState?.validate();
    await calculateKmRate();
    if ((objExpense.value.Amount ?? 0.00) == 0.00) {
      showToastMessage('Amount can not be Zero!!');
    } else {
      if ((isvalid != false && isFromDocument) || isvalid == true) {
        if (isDocMendatory) {
          if ((cameraImages.isNotEmpty ||
              expenseDoc.isNotEmpty ||
              expenseDocumentList.isNotEmpty)) {
            await saveExpense(false, fromDocument, insertDataInDb);
          } else {
            showToastMessage('Please Upload Bill');
          }
        } else {
          await saveExpense(false, fromDocument, insertDataInDb);
        }

        update();
      } else {
        showToastMessage('Please Fill Required Details');
      }
    }
    KIsLoading.value = false;
    update();
  }

  saveExpense(bool directSave, bool fromDocument, bool insertDataInDb) async {
    try {
      KIsLoading.value = true;
      objExpense.value.AllowSave = directSave;
      if (IsNullOrEmpty(objExpense.value.Id, checkGuidEmpty: directSave)) {
        objExpense.value.Id = '00000000-0000-0000-0000-000000000000';
        objExpense.value.BranchId = KBranchId;

        if (kOrderType == 'CustomerOrder') {
          objExpense.value.OrderId = orderId.value;
        }
      }
      //  else {
      //   // by pass the validation in edit mode
      //   objExpense.value.AllowSave = true;
      // }
      objExpense.value.CreatedDate ??= DateTime.now();

      var mapping = {
        'data': json.encode(objExpense.value),
      };

      formData ??= dio.FormData.fromMap(mapping);

      if (!insertDataInDb) {
        if (expenseDoc.isNotEmpty) {
          for (var item in expenseDoc) {
            formData!.files.add(MapEntry(
              item.name,
              (await dio.MultipartFile.fromFile(item.path ?? '',
                  filename: item.name)),
            ));
            // Add document metadata to list
            expenseDocumentList.add((DocumentDetailsModal()
              ..Id = '' // If you have a real ID, set it here
              ..ReferenceId = '' // If available
              ..UniqueDocumentName = item.name // or a UUID if needed
              ..DocumentName = item.name
              ..DocumentTitle =
                  item.name.split('.').first // name without extension
              ..DocumentType = '.${item.extension ?? ''}'
              ..src = item.path ?? ''));
          }
        }
        if (cameraImages.isNotEmpty) {
          for (var i = 0; i < cameraImages.length; i++) {
            var stream = newhttp.ByteStream(
                DelegatingStream(cameraImages[i].openRead()));
            // get file length
            var length = await cameraImages[i].length();

            // multipart that takes file
            var item = newhttp.MultipartFile('file${i + 1}', stream, length,
                filename: basename(cameraImages[i].path));

            formData!.files.add(MapEntry(
              item.filename ?? '',
              (await dio.MultipartFile.fromFile(cameraImages[i].path,
                  filename: item.filename ?? '')),
            ));

            final file = cameraImages[i];
            final filename = item.filename ?? file.path.split('/').last;
            final fileExtension = filename.split('.').last;
            expenseDocumentList.add(
              (DocumentDetailsModal()
                ..Id = '' // Can set a unique ID if needed
                ..ReferenceId = ''
                ..UniqueDocumentName = filename // or UUID if preferred
                ..DocumentName = filename
                ..DocumentTitle = filename.split('.').first
                ..DocumentType = '.$fileExtension'
                ..src = file.path),
            );
          }
        }
      }

      if (insertDataInDb) {
        var response = await APIRepository()
            .SaveData('Expense', 'SaveExpenseData', formData);

        if (response != null) {
          if (response is Map &&
              !IsNullOrEmpty(response['ErrorMessage']) &&
              response['ErrorMessage'] == 'ExpenseAmountError') {
            String tempOT = isModuleVisible('CUSTNEW_BASIC_INFO')
                ? 'Customer Order'
                : 'Project';
            String message =
                'The Expense Amount exceeds the allocated Budget to this $tempOT => "${response['OrderPrefixNo']}".';
            var checkExpensePOwithCOAmt =
                await localStorage.getItem('CheckExpensePOwithCOAmt');
            if (checkExpensePOwithCOAmt.toLowerCase().replaceAll(' ', '') ==
                'true') {
              showToastMessage(message);
            } else {
              message = '$message  Are you sure want to Proceed?';
              showAlertDialog('Confirmation', message, onConfirm: () {
                Get.back();
                saveExpense(true, fromDocument, false);
              });
            }
          } else {
            showToastMessage('Save Successfully'.tr, Type: 1);
            KIsLoading.value = true;
            objExpense.value.Id = response;
            KBasicInfoId.value = response;
            cameraImages.clear();
            expenseDoc.clear();
            formData = null;
            await getExpenseById();
            if (fromDocument) {
              await getDocumentByReferenceId();
            }
            KIsLoading.value = false;
            update();
          }
        }
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Saving'.tr, Type: 2);
    }
  }

  RemoveExpenseDocument(String id, String? documentName) async {
    try {
      KIsLoading.value = true;
      APIRepository http = APIRepository();
      if (!IsNullOrEmpty(id)) {
        var response =
            await http.SaveData('Expense', 'DeleteDocuemtById?Id=$id', null);
        if (response != null) {
          showToastMessage('Document Deleted Successfully', Type: 1);

          KIsLoading.value = false;
          update();
        } else {
          KIsLoading.value = false;
          showToastMessage('Error In Deleting Document ', Type: 2);
        }
      } else {

        formData!.files.removeWhere((entry) => entry.key == documentName);

        showToastMessage('Document Deleted Successfully', Type: 1);

        KIsLoading.value = false;
        update();
      }
    } catch (ex) {
      rethrow;
    }
  }

  RemoveExpense(String id) async {
    try {
      KIsLoading.value = true;
      APIRepository http = APIRepository();
      var response =
          await http.SaveData('Expense', 'DeleteExpenseById/$id', null);
      if (response != null) {
        Get.back();
        showToastMessage('Expense Deleted Successfully', Type: 1);
        KIsLoading.value = false;
        update();
      } else {
        KIsLoading.value = false;
        showToastMessage('Error In Deleting Expense ', Type: 2);
      }
    } catch (ex) {
      rethrow;
    }
  }

  checkEditRights() {
    // TODO: Set Rights Here
    //submit button Rights and conditions defined here
    editRight.value =
        (hasRights('EXP_BASIC', 'EDIT') || hasRole('Administrator'));
    deleteRight.value =
        (hasRights('EXP_BASIC', 'DELETE') || hasRole('Administrator'));
    showSubmit.value =
        objExpense.value.StatusName == 'Sent Back' && editRight.value;
    // approval details cards hide/show conditions defined here
    showApprovalDetails.value = !IsNullOrEmpty(objExpense.value.Id) &&
        ((objExpense.value.StatusName == 'Approved' ||
                objExpense.value.StatusName == 'Rejected') ||
            objExpense.value.LastApprovedAmount != null);
    showSubmit.refresh();
  }

  getExpenseHistory() async {
    KIsLoading.value = true;
    try {
      expenseHistoryList.clear();
      var response = await APIRepository()
          .GetDetailsById('Expense', 'getExpenseHistory', objExpense.value.Id);

      expenseHistoryList.value = List<HistoryDetails>.from(
          response.map((x) => HistoryDetails.fromJson(x)));
      expenseHistoryList.refresh();
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }

  getMaxAmountEmployeeUser() async {
    try {
      var employeeId = objExpense.value.EmployeeId;
      // var response = APIRepository().GetDetailsById('Expense', 'GetMaxAmountEmployeeUser',KUserId?KUserRole);
      // var response = APIRepository().GetDetailsById('Expense', 'GetMaxAmountEmployeeUser',KUserRole);
      // var response = APIRepository().GetDetailsWithoutId('Expense', 'GetMaxAmountEmployeeUser?$employeeId&param_1=$KUs erRole');
      var response = await APIRepository().GetDetailsByTwoParam(
          'Expense', 'GetMaxAmountEmployeeUser', employeeId, KUserRole);
      if (response.isNotEmpty) {
        // var jsonData = jsonDecode(response);
        // var k = jsonData;
        // List<Map<String, dynamic>> expenseList = List<Map<String, dynamic>>.from(response.map((item) => Map<String, dynamic>.from(item)).toList());
        // var data = expenseList;
        // for (var response in expenseCappingList) {

        // }
        // expenseCappingList = response;

        // expenseList? expenseItem = reponse.firstWhereOrNull((element) => element.Expense);

        // var jsonData = jsonEncode(response);

        // List<Map<String, dynamic>> expenseList = List<Map<String, dynamic>>.from(response.map((item) => Map<String, dynamic>.from(item)).toList());

        for (var i = 0; i < response.length; i++) {
          Map<String, dynamic> currentMap = response[i];

          expenseCategoryId = currentMap['ExpenseCategoryId'];

          if (objExpense.value.ExpenseCategoryId == expenseCategoryId) {
            print('Match found');
            // print('Match found at index $i');
            expenseCappingAmount = currentMap['ExpenseCappingAmount'];
            duration = currentMap['Duration'];
            amount = currentMap['Amount'];
            if (objExpense.value.Amount! > expenseCappingAmount.value) {
              difference.value =
                  objExpense.value.Amount! - expenseCappingAmount.value;
              capping.value = true;
            } else {
              capping.value = false;
            }
            break;
          }
          // else{
          //   print('error');
          // }
        }
      } else {
        capping.value = false;
      }
    } catch (e) {
      InsertLog(e);
    }
  }
}
