import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:octabees/Modules/Authentication/View/login_view.dart';
import 'package:octabees/Modules/CommonModules/View/popup_project_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../../all_models.dart';
import '../../../Others/app.dart';
import '../../../Others/common.dart';
import '../../../Others/extension.dart';

class AddPaymentRequestController extends GetxController {
  final GlobalKey<FormBuilderState> jobFormKey = GlobalKey<FormBuilderState>();
  RxList<DocumentDetailsModal> expenseDocumentList =
      <DocumentDetailsModal>[].obs;

  Rx<PaymentRequest> paymentRequest = PaymentRequest().obs;
  String referenceName = '';
  String partyAccountName = '';

  RxBool hideButton = false.obs;

  List<File> cameraImages = <File>[];

  RxBool showLoading = false.obs;
  RxList<IDValuePair> assignToList = <IDValuePair>[].obs;

  var saveRights = false.obs;
  String screenCode = '';
  bool hasRightToSelectEmployee = false;
  late APIRepository appServices;
  @override
  void onInit() {
    appServices = APIRepository();
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;
    showLoading.value = true;
    try {
      paymentRequest.value.RequestedAmount = (1.00).toDouble();
      checkRight();
      await getTaskUserList();

      if ((kOrderType == 'Expense' &&
              (!hasRights('PaymentRequest_BASIC', 'ISOWN') ||
                  hasRole('Administrator'))) ||
          kOrderType == 'SalesCommission') {
        hasRightToSelectEmployee = true;
      } else {
        getEmployeeIdbasedonUserId();
        partyAccountName = kDisplayName;
      }
    } catch (e) {
      Get.back();
      showToastMessage('Error While Fetching Data');
    }
    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    KIsLoading.value = false;
    KisFromLead.value = false;
    Get.delete<AddPaymentRequestController>();
    super.onDelete();
  }

  getEmployeeIdbasedonUserId() async {
    showLoading.value = true;
    try {
      var employeeId = await appServices.GetDetailsWithoutId(
          'CommonHR', 'GetEmployeeIdbasedonUserId?UserId=$KUserId');
      if (employeeId != null) {
        dynamic response;
        response = await appServices.GetDetailsWithoutId(
            'JournalEntry', 'GetUserAccounts');

        if (response != null) {
          var matchingItem = response.firstWhere(
            (item) => item['ReferenceId'] == employeeId,
            orElse: () => {}, // Return an empty map if no match
          );

          // Extract the AccountId if the map is not empty
          paymentRequest.value.PartyAccountId =
              matchingItem.isNotEmpty ? matchingItem['AccountId'] : null;
        }
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  Future<void> savePaymentRequest() async {
    // Prepare the request data as a JSON string
    var requestData = {
      'OrderType': 'Expense',
      'PartyAccountId': paymentRequest.value.PartyAccountId,
      'PartyAccountName': partyAccountName,
      'ReferenceId': paymentRequest.value.ReferenceId,
      'RequestedAmount': paymentRequest.value.RequestedAmount,
      'RequestedPercentage': 0,
      'Description': paymentRequest.value.Description,
      'BranchId': KBranchId,
      'StatusId': 'c88ed3fc-984b-481a-be2a-5d940d35ecc6',
      'PaymentExecutionDate':
          paymentRequest.value.CreatedDate?.toIso8601String()
    };

    // Add the file to the request
    List<String> filePaths = cameraImages.map((file) => file.path).toList();
    // Send the request and await the response
    try {
      KIsLoading.value = true;
      var response = await appServices.SaveData_Multipart(
          'PaymentRequest', 'SavePaymentRequest?UserId=$KUserId', requestData,
          filePaths: filePaths);
      if (response != null) {
        // Check if the request was successful
        if (response.statusCode == 200) {
          showToastMessage('Advance Payment Requested Successfully', Type: 1);
          KIsLoading.value = false;
          update();
          Get.back();
          print('Success: ${response.statusCode}');
        } else {
          showToastMessage('Something went wrong [${response.statusCode}]!',
              Type: 2);
          KIsLoading.value = false;
          print('Failed with status code: ${response.statusCode}');
        }
      } else {
        KIsLoading.value = false;
      }
    } catch (e) {
      KIsLoading.value = false;
      print('Error occurred: $e');
    }
  }

  getTaskUserList() async {
    showLoading.value = true;
    try {
      dynamic response;
      response = await appServices.GetDetailsWithoutId(
          'JournalEntry', 'GetUserAccounts');

      if (response != null) {
        assignToList.value =
            List<IDValuePair>.from(response.map((x) => IDValuePair.fromJson({
                  'Id': x['AccountId'], // Map AccountId to Id
                  'Name': x['Name'], // Map Name as is
                })));
      }
      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  setRights() {
    /* set Order wise screencode over here && Right code can be in any case (lower/caps) */
    // TODO: Set Rights Here
    kOrderType = 'Expense';
    if (kOrderType == 'Expense') {
      screenCode = 'PaymentRequest_BASIC';
    } else if (kOrderType == 'Task') {
      screenCode = 'JOB_DETAILS';
    } else if (kOrderType == 'Lead') {
      screenCode = 'LEAD_JOBS';
    } else if (kOrderType == 'AMC') {
      screenCode = 'AMC_JOBS';
    } else if (kOrderType == 'Task') {
      screenCode = 'JOB_DETAILS';
    } else if (kOrderType == 'Tender') {
      screenCode = 'TENDER_JOBS';
    } else if (kOrderType == 'Complaint') {
      screenCode = 'COMPAINT_JOBS';
    } else if (kOrderType == 'Costing') {
      screenCode = 'COST_TASKS';
    } else if (kOrderType == 'Quotation') {
      screenCode = 'QUO_JOBS';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_JOBS';
    } else if (kOrderType == 'Invoice') {
      screenCode = 'INV_JOBS';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'SubOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'PurchaseOrder') {
      screenCode = 'PURC_JOBS';
    } else if (kOrderType == 'Bill') {
      screenCode = 'BILL_JOBS';
    } else if (kOrderType == 'OMProjects') {
      screenCode = 'OMP_JOBS';
    } else if (kOrderType == 'Customer') {
      screenCode = 'CUSTOMER_TASKS';
    }
  }

  checkRight() async {
    await setRights();
    String rightCode = 'ADD';
    if (screenCode == 'PaymentRequest_BASIC') {
      rightCode = 'EDIT';
    }
    saveRights.value =
        (hasRights(screenCode, rightCode) || hasRole('Administrator')) &&
            isModuleVisible(screenCode);
  }

  showProjectPopup(String? search, String? plId) async {
    if (search.isEmpty) {
      showToastMessage('Please Enter Project Name!');
      return;
    }
    showLoading.value = true;
    var result = await Get.to(() => ProjectPopUpView(),
        arguments: {'search': search, 'productLineId': plId});
    if (result != null) {
      await selectedNewEntity(result);
    }
    showLoading.value = false;
    update();
  }

  selectedNewEntity(Map<String, dynamic> result) async {
    try {
      paymentRequest.value.ReferenceId = result['Id'];
      referenceName = result['Name'];
      paymentRequest.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  uploadFile() async {
    try {
      KIsLoading.value = true;
      ;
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
          File file = File(item.path!);
          for (var existedDoc in expenseDocumentList) {
            var checkname = (existedDoc.DocumentName ?? '')
                .replaceAll((existedDoc.DocumentType ?? ''), '');
            if (checkname == name) {
              preventDocToSave = true;
              // Convert PlatformFile to File
              cameraImages.addIf(
                  !cameraImages
                      .any((existingFile) => existingFile.path == file.path),
                  file);
            }
          }
          cameraImages.add(file);
        }
        if (preventDocToSave) {
          showToastMessage(
              'Document Existed Named: ${existedDocList.join(',')}');
          KIsLoading.value = false;
        } else {
          await validateAndSave(true, true);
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
      await validateAndSave(true, true);
    } catch (ex) {
      InsertLog(ex);
    }
  }

  validateAndSave(bool isFromDocument, bool fromDocument) async {
    KIsLoading.value = true;
    update();

    if ((isFromDocument)) {
      if ((cameraImages.isNotEmpty || expenseDocumentList.isNotEmpty)) {
        expenseDocumentList.clear(); // Clear the existing list
        for (File file in cameraImages) {
          // Create a DocumentDetailsModal and add it to the RxList
          DocumentDetailsModal documentDetails = DocumentDetailsModal();

          // Manually set the properties of the documentDetails object
          documentDetails.DocumentName = file.path;
          documentDetails.UniqueDocumentName = file.uri.pathSegments.last;
          documentDetails.DocumentType =
              '.${file.path.split('.').last.toLowerCase()}';

          // Add the populated object to the expenseDocumentList
          expenseDocumentList.add(documentDetails);
        }
      } else {
        showToastMessage('Please Upload Document');
      }
      update();
    } else {
      showToastMessage('Please Fill Required Details');
    }
    KIsLoading.value = false;
    update();
  }

  removeExpenseDocument(String id) {
    try {
      int countBefore = expenseDocumentList.length;
      expenseDocumentList
          .removeWhere((document) => document.UniqueDocumentName == id);
      cameraImages.removeWhere((file) => file.uri.pathSegments.last == id);

      int countAfter = expenseDocumentList.length;

      if (countBefore == (countAfter + 1)) {
        showToastMessage('Document Deleted Successfully', Type: 1);
      } else {
        showToastMessage('Error In Deleting Document ', Type: 2);
      }
    } catch (ex) {
      rethrow;
    }
  }
}
