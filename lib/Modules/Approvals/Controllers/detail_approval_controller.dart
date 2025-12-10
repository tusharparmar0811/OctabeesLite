import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Expense/expense_edit/Controller/edit_expense_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/additional_field_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../all_models.dart';
import '../../Layout/View/drawer.dart';
import '../../Others/app.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

class ApprovalDetailController extends GetxController {
  TextEditingController percentageController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  RxBool showLoading = false.obs, showProductTabLoading = false.obs;
  late APIRepository appService;
  RxList<BillingProductListModel> billingProductList =
      <BillingProductListModel>[].obs;
  RxList<ExtraChargeDataViewModel> extraChargeDetails =
      <ExtraChargeDataViewModel>[].obs;
  RxList<TaxComponentView> taxComponentView = <TaxComponentView>[].obs;
  RxList<IDValuePair> listTDSTCS = <IDValuePair>[].obs;
  RxBool showTDSAndTCS = false.obs, isDiscountApply = false.obs;
  String taxHeader = 'Tax'.tr;
  RxBool isExtraChargeLoading = false.obs;

  var order = OrderModel().obs;
  RxList<UserList> userList = <UserList>[].obs;
  var orderDetails = OrderDetails();
  var approvalDetails = ApprovalObjects();
  String approvalWorkFlowId = '';
  String title = '';
  RxString underDevelopment = 'Module Under Development'.obs;
  String currencySign = '';
  RxList<LeadStatusViewModel> listofStatus = <LeadStatusViewModel>[].obs;
  Rx<PaymentRequestDataTableViewModel> paymentReqDetails =
      PaymentRequestDataTableViewModel().obs;

  RxList<ApprovalListApp> listofLeave = <ApprovalListApp>[].obs;
  var leaveDetails = ApprovalListApp().obs;
  RxList<IDValuePair> listOfLeaveStatus = <IDValuePair>[].obs;
  Rx<ExpenseDetailsModel> expenseDetail = ExpenseDetailsModel().obs;
  RxBool docLoading = false.obs;
  RxList<DocumentDetailsModal> expenseDocumentList =
      <DocumentDetailsModal>[].obs;
  var leaveRequest = LeavesRequestt();
  RxList<IDValuePair> employeeList = <IDValuePair>[].obs;
  // RxList<LeavesBalance> leaveBalanceList = <LeavesBalance>[].obs;
  RxBool showApprovalButtons = true.obs;
  var pay = PaymentRequest();
  var expenseData = Expense();
  RxList<LeavesBalanceVM> leaveBalanceList = <LeavesBalanceVM>[].obs;

  RxList<AdditionalFieldAnswerList> additionalFieldAnswers =
      <AdditionalFieldAnswerList>[].obs;

  double? outstandingAmount;
  var purchaseRequisition = PurchaseRequisitionList();
  RxList<RequestedProductList> requestedProductList =
      <RequestedProductList>[].obs;
  RxList<LeadStatusViewModel> statusListPurchaseRequisition =
      <LeadStatusViewModel>[].obs;
  var approvedStatusData = [];
  var rejectedStatusData = [];
  var purchaseRequested = PurchaseRequested();
  RxList<DateWiseNoteList> noteListForRaiseAQuery = <DateWiseNoteList>[].obs;
  RxList<ProductAttributeListModel> productList =
      <ProductAttributeListModel>[].obs;
  Rx<InventoryEditDetail> invDetails = InventoryEditDetail().obs;
  RxList<InventoryReceivedModalInfo> inventoryReceivedModalInfo =
      <InventoryReceivedModalInfo>[].obs;
      
  RxList<RegularizationList> regularizationList = <RegularizationList>[].obs;
  Rx<RegularizationList> regularizationListModel = RegularizationList().obs;
  Note saveNoteForRaiseAQuery = Note();
  RxDouble expenseCappingAmount = 0.00.obs;
  String? duration;
  RxDouble amount = 0.00.obs;
  RxDouble difference = 0.00.obs;
  RxBool showCapping = false.obs;
  late EditExpenseController _editExpenseController;
  @override
  void onInit() async {
    appService = APIRepository();

    var arguments = Get.arguments;
    if (arguments != null && arguments.isNotEmpty && arguments is Map) {
      kOrderType = arguments['OrderType'] ?? '';
      if (kOrderType == 'PaymentRequestForEmployee' ||
          kOrderType == 'PaymentRequestForVendor') {
        kOrderType = 'PaymentRequest';
      }
      // else {
      //   kOrderType = 'PurchaseOrder';
      // }
      KBasicInfoId.value = arguments['OrderId'] ?? '';
      approvalWorkFlowId = arguments['ApprovalWorkFlowId'] ?? '';
      title = arguments['Title'] ?? '';
      currencySign = arguments['CurrencySign'] ?? '';
      title = getOrderNameToShow(title);
    }

    super.onInit();
    _editExpenseController = EditExpenseController();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;

    showLoading.value = true;

    try {
      await setValueFromLocalStorage();
      showApprovalButtons.value = true;
      if (kOrderType == 'PurchaseOrder' ||
          kOrderType == 'WorkOrder' ||
          kOrderType == 'CustomerOrderNew' ||
          kOrderType == 'Quotation') {
        await getOrderListbyId();
        additionalFieldAnswers.value =
            await GetAdditionalFieldsAnswer(KBasicInfoId.value);
        getUsersByProductLineId();
        if (kProductline.hasValue && KBasicInfoId.value.hasValue) {
          getAllProductTabData(kProductline, KBasicInfoId.value);
        }
      } else if (kOrderType == 'Leave') {
        await getLeaveDetailsbyId();
        await getStatusForLeave();
        await getEmployeeUserList();
        await leavesRequest();
      } else if (kOrderType == 'Expense') {
        await getExpenseDetailsById();
        await getDocumentByReferenceId();
      } else if (kOrderType == 'PaymentRequest') {
        await getPaymentRequestById();
        await getPaymentRequestStatus();
      } else if (kOrderType == 'PurchaseRequisition') {
        await getPurchaseRequestedProducts();
        await getStatus();
      } else if (kOrderType == 'Receive_Stock') {
        await getInventoryById();
      } else if (kOrderType == 'Regularization') {
        await editRegularizationbyId();
      }
    } catch (ex) {
      InsertLog(ex);
      Get.back();
      showToastMessage('Error in fetching data');
    }
    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  Future<void> setValueFromLocalStorage() async {
    var cookiesStringValue =
        await localStorage.getItem('CustomProductFieldNamesWithTokens');
    if (cookiesStringValue.hasValue &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      taxHeader = 'VAT';
    }
    cookiesStringValue = await localStorage.getItem('ShowTDSAndTCS');
    if (cookiesStringValue.hasValue &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      showTDSAndTCS.value = true;
    } else {
      showTDSAndTCS.value = false;
    }
    cookiesStringValue = await localStorage.getItem('IsDiscountApply');
    if (cookiesStringValue.hasValue &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isDiscountApply.value = true;
    } else {
      isDiscountApply.value = false;
    }
  }

  void onDispose() async {
    KBasicInfoId.value = '';
    kOrderType = '';
    KIsLoading.value = false;
    additionalFieldAnswers.clear();
    Get.delete<ApprovalDetailController>();
    super.onDelete();
  }

  getOrderListbyId() async {
    try {
      var response = await APIRepository().GetDetailsWithoutId('Order',
          'GetOrderListbyId?Id=${KBasicInfoId.value}&orderName=$kOrderType&userRole=$KUserRole&userId=$KUserId');

      orderDetails = OrderDetails.fromJson(response);
      order.value = OrderModel.fromJson(orderDetails.OrderList!.toJson());
      kProductline = order.value.ProductLineId ?? '';
      billingProductList.value = orderDetails.BillingProductList ?? [];
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    } finally {
      order.refresh();
      billingProductList.refresh();
    }
  }

  saveApproval(bool? approvalStatus) async {
    KIsLoading.value = true;

    try {
      approvalDetails.BranchId = KBranchId;
      approvalDetails.ObjectId = KBasicInfoId.value;
      approvalDetails.ObjectType = kOrderType;
      if (approvalDetails.ObjectType == 'WorkOrder') {
        approvalDetails.ObjectType = 'WorkOrder';
      }
      approvalDetails.ApprovalWorkFlowId = approvalWorkFlowId;
      approvalDetails.IsSendBack = false;
      if (approvalDetails.Comments.isEmpty) {
        approvalDetails.Comments = null;
      }

      if (approvalStatus == true) {
        approvalDetails.ApprovalStatus = approvalStatus;
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'PaymentRequest'.toLowerCase().replaceAll(' ', '')) {
          for (var item in listofStatus) {
            if (item.Name?.toLowerCase().replaceAll(' ', '') ==
                'Approved'.toLowerCase().replaceAll(' ', '')) {
              approvalDetails.Status = item.Id;
              break;
            }
          }
          approvalDetails.ApprovalValue =
              IsNullOrEmpty(approvalDetails.ApprovalValue)
                  ? amountController.text
                  : approvalDetails.ApprovalValue;
          await saveAdvancePaymentData();
        }
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'Leave'.toLowerCase().replaceAll(' ', '')) {
          for (var leaveStatus in listOfLeaveStatus) {
            if (leaveStatus.Name?.toLowerCase().replaceAll(' ', '') ==
                'Approved'.toLowerCase().replaceAll(' ', '')) {
              approvalDetails.Status = leaveStatus.ID;
              break;
            }
          }
        }
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'Expense'.toLowerCase().replaceAll(' ', '')) {
          approvalDetails.ApprovalValue = approvalDetails.ApprovalValue ??
              '${expenseDetail.value.LastApprovedAmount ?? expenseDetail.value.Amount}';
          await saveExpenseApprovedData();
        }
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'Regularization'.toLowerCase().replaceAll(' ', '')) {
          approvalDetails.Status =
              await getCategoryTypeByNameLeaveStatus('Approved');
        }
      }
      if (approvalStatus == false) {
        approvalDetails.ApprovalStatus = approvalStatus;
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'PaymentRequest'.toLowerCase().replaceAll(' ', '')) {
          approvalDetails.ApprovalValue = '0';
          for (var item in listofStatus) {
            if (item.Name?.toLowerCase().replaceAll(' ', '') ==
                'Rejected'.toLowerCase().replaceAll(' ', '')) {
              approvalDetails.Status = item.Id;
              break;
            }
          }
        }
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'Leave'.toLowerCase().replaceAll(' ', '')) {
          for (var leaveStatus in listOfLeaveStatus) {
            if (leaveStatus.Name?.toLowerCase().replaceAll(' ', '') ==
                'Rejected'.toLowerCase().replaceAll(' ', '')) {
              approvalDetails.Status = leaveStatus.ID;
              break;
            }
          }
        }
        if (kOrderType.toLowerCase().replaceAll(' ', '') ==
            'Regularization'.toLowerCase().replaceAll(' ', '')) {
          approvalDetails.Status =
              await getCategoryTypeByNameLeaveStatus('Rejected');
        }
      }
      if (approvalStatus == null) {
        approvalDetails.IsSendBack = true;
        approvalDetails.ApprovalValue = approvalDetails.ApprovalValue ?? '0';
      }
      approvalDetails.ApprovedSource = 'Mobile';
      //print(jsonEncode(approvalDetails.toJson()));
      var response = await appService.SaveData(
          'Approval', 'SaveApprovalObject', approvalDetails);
      showApprovalButtons.value = false;

      if (response == 1) {
        showApprovalButtons.refresh();
        KIsLoading.value = false;
        if (kOrderType == 'PurchaseRequisition') {
          await checkApprovalAndSaveMaterialRequest(approvalStatus);
        }
        Get.back();
        order.refresh();
        billingProductList.refresh();
        if (approvalStatus == true) {
          showToastMessage(
            'Approved Successfully',
            Type: 1,
          );
        }
        if (approvalStatus == false) {
          showToastMessage(
            'Rejected Successfully',
            Type: 1,
          );
        } else if (approvalStatus == null) {
          showToastMessage(
            'Send Back Successfully',
            Type: 1,
          );
        }
      } else {
        showToastMessage(
          'Error While Saving Data!',
          Type: 2,
        );
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage(
        'Error While Saving Data!',
        Type: 2,
      );
    }
    KIsLoading.value = false;
  }

  getUsersByProductLineId() async {
    try {
      var response = await appService.GetDetailsByExtraParam(
        'Common',
        'GetUsersByProductLineId',
        kProductline,
        kOrderType,
        KBasicInfoId.string,
      );
      userList.clear();
      if (response != null) {
        userList.value =
            List<UserList>.from(response.map((x) => UserList.fromJson(x)));
      }
      userList.refresh();
      order.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getAllProductTabData(String productLineId, String orderId) async {
    try {
      showProductTabLoading.value = true;
      billingProductList.clear();
      extraChargeDetails.clear();
      taxComponentView.clear();
      var response = await appService.GetDetailsWithoutId('Order',
          'GetAllProductTabData?ProductLineId=$productLineId&OrderId=$orderId');
      if (response != null) {
        billingProductList.value = List<BillingProductListModel>.from(
            response['BillingProductListing']
                .map((x) => BillingProductListModel.fromJson(x)));
        extraChargeDetails.value = List<ExtraChargeDataViewModel>.from(
            response['ExtraChargeListing']
                .map((x) => ExtraChargeDataViewModel.fromJson(x)));
        taxComponentView.value = List<TaxComponentView>.from(
            response['OrderTaxComponents']
                .map((x) => TaxComponentView.fromJson(x)));
        if (response['TDSTCSInList'] != null) {
          listTDSTCS.value = List<IDValuePair>.from(
              response['TDSTCSInList'].map((x) => IDValuePair.fromJson(x)));
        }
      }
    } catch (ex) {
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
    showProductTabLoading.value = false;
    extraChargeDetails.refresh();
    billingProductList.refresh();
  }

  getPaymentRequestById() async {
    KIsLoading.value = true;
    try {
      var response = await appService.GetDetailsById(
          'PaymentRequest', 'getPaymentRequestById', KBasicInfoId.value);
      paymentReqDetails.value =
          PaymentRequestDataTableViewModel.fromJson(response[0]);
      if (paymentReqDetails.value.RequestType == '1') {
        paymentReqDetails.value.RequestType = 'Advance';
      }
      if (paymentReqDetails.value.RequestType == '2') {
        paymentReqDetails.value.RequestType = 'Part Payment';
      }
      if (paymentReqDetails.value.RequestType == '3') {
        paymentReqDetails.value.RequestType = 'Full Payment';
      }
      percentageController.text =
          '${paymentReqDetails.value.ApprovedPercentage ?? paymentReqDetails.value.RequestedPercentage}';
      amountController.text =
          '${paymentReqDetails.value.ApprovedAmount ?? paymentReqDetails.value.RequestedAmount}';

      if (paymentReqDetails.value.OrderType != 'Expense') {
        outstandingAmount = paymentReqDetails.value.TotalOrderAmount! -
            paymentReqDetails.value.OrderDueAmount!;
      }

      paymentReqDetails.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    KIsLoading.value = false;
  }

  getPaymentRequestStatus() async {
    KIsLoading.value = true;

    try {
      var response = await appService.GetDetailsWithoutId(
          'Order', 'GetPaymentRequestStatus');
      listofStatus.value = List<LeadStatusViewModel>.from(
          response.map((x) => LeadStatusViewModel.fromJson(x)));
      return listofStatus;
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  getLeaveDetailsbyId() async {
    try {
      var response = await appService.GetDetailsWithoutId('Order',
          'GetApprovalList?type=$kOrderType&BranchId=$KBranchId&userRole=$KUserRole');
      listofLeave.value = List<ApprovalListApp>.from(
          response.map((x) => ApprovalListApp.fromJson(x)));
      for (var item in listofLeave) {
        if (item.Id == KBasicInfoId.value) {
          leaveDetails.value.EmpName = item.EmpName;
          leaveDetails.value.LeaveType = item.LeaveType;
          leaveDetails.value.ActualLeaves = item.ActualLeaves;
          leaveDetails.value.AppliedDate = item.AppliedDate;
          leaveDetails.value.FromDate = item.FromDate;
          leaveDetails.value.ToDate = item.ToDate;
          leaveDetails.value.Comments = item.Comments;
          leaveDetails.value.EmployeeId = item.EmployeeId;

          break;
        }
      }
      return leaveDetails.value;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getEmployeeUserList() async {
    try {
      var response = await APIRepository().GetDetailsByExtraParam('AssetUsage',
          'GetEmployeeUserListByShowOwnData', KBranchId, KUserRole, kOrderType);
      if (response != null) {
        employeeList.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (ex) {
      rethrow;
    }
  }

  leavesRequest() async {
    try {
      leaveRequest.BranchId = KBranchId;
      for (var item in employeeList) {
        if (item.ID == leaveDetails.value.EmployeeId) {
          leaveRequest.EmpGender = item.Gender;
          leaveRequest.EmployeeId = item.Id;
          break;
        }
      }
      leaveRequest.FromDate = leaveDetails.value.FromDate;
      leaveRequest.LeaveID = leaveDetails.value.Id;
      leaveRequest.LeavePeriod = leaveDetails.value.LeavePeriod;
      leaveRequest.LeaveType = leaveDetails.value.LeaveType;
      leaveRequest.ToDate = leaveDetails.value.ToDate;

      var response =
          await appService.SaveData('Leaves', 'LeavesRequest', leaveRequest);
      leaveBalanceList.value = List<LeavesBalanceVM>.from(
          response['LeavesBalance'].map((x) => LeavesBalanceVM.fromJson(x)));
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getStatusForLeave() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeaveStatus');

      listOfLeaveStatus.value =
          List<IDValuePair>.from(response.map((x) => IDValuePair.fromJson(x)));

      return listOfLeaveStatus;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getExpenseDetailsById() async {
    try {
      var response = await appService.GetDetailsWithoutId('Expense',
          'GetExpenseById?Id=${KBasicInfoId.value}&param_1=$KUserRole');
      if (response != null) {
        expenseDetail.value = ExpenseDetailsModel.fromJson(response);
      } else {
        throw Exception('Erorr');
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  getDocumentByReferenceId() async {
    // KIsLoading.value = true;
    docLoading.value = true;
    try {
      if (KBasicInfoId.value.hasValue) {
        var response = await appService.GetDetailsById(
            'Expense', 'GetDocumentByReferenceId', KBasicInfoId.value);

        if (response != null) {
          expenseDocumentList.value = List<DocumentDetailsModal>.from(
              response.map((x) => DocumentDetailsModal.fromJson(x)));
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
    docLoading.value = false;
    // KIsLoading.value = false;
  }

  getPDFToDownload() async {
    try {
      KIsLoading.value = true;

      var orderPDF = OrderPDF();
      orderPDF.OrderID = paymentReqDetails.value.ReferenceId;
      orderPDF.OrderType = paymentReqDetails.value.OrderType;
      orderPDF.Prefix = paymentReqDetails.value.ReferenceOrderNo;

      if (kOrderType == 'PurchaseOrder' || kOrderType == 'WorkOrder') {
        orderPDF.OrderID = KBasicInfoId.value;
        orderPDF.OrderType = kOrderType;
        if(orderDetails!=null && orderDetails.OrderList!=null){
                orderPDF.Prefix=orderDetails.OrderList?.OrderPrefixNo ;
        }
      }

      String? response =
          await appService.SaveData('Order', 'GetPDFToDownload', orderPDF);
      response = response?.replaceAll(KTenantId, '');
      var path = Uri.parse('$kDocumentLocation/${response ?? ""}');
      if (response != '') {
        await launchUrl(path, mode: LaunchMode.externalApplication);
        KIsLoading.value = false;

        return true;
      } else {
        showToastMessage('Document not available', Type: 4);
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  saveAdvancePaymentData() async {
    try {
      pay.BranchId = paymentReqDetails.value.BranchId;
      pay.PartyAccountId = paymentReqDetails.value.PartyAccountId;
      pay.PaymentRequestNo = paymentReqDetails.value.PaymentRequestNo;
      pay.ReferenceId = paymentReqDetails.value.ReferenceId;
      pay.RequestedAmount = paymentReqDetails.value.RequestedAmount;
      pay.RequestedPercentage = paymentReqDetails.value.RequestedPercentage;
      pay.StatusId = paymentReqDetails.value.StatusId;
      pay.Id = paymentReqDetails.value.Id;
      pay.PaymentRequestPrifix = paymentReqDetails.value.PaymentRequestPrifix;
      pay.CreatedDate ??= DateTime.now();
      if (paymentReqDetails.value.RequestType == 'Advance') {
        pay.RequestType = '1';
      }
      if (paymentReqDetails.value.RequestType == 'Part Payment') {
        pay.RequestType = '2';
      }
      if (paymentReqDetails.value.RequestType == 'Full Payment') {
        pay.RequestType = '3';
      }

      pay.ApprovedBy = paymentReqDetails.value.ApprovedBy;
      pay.Description = paymentReqDetails.value.Description;
      pay.OrderType = paymentReqDetails.value.OrderType;
      pay.ApprovedAmount = double.tryParse(
          approvalDetails.ApprovalValue ?? amountController.text);
      pay.ApprovedPercentage = double.tryParse(percentageController.text);

      var response = await appService.SaveData_Multipart(
          'PaymentRequest', 'SavePaymentRequest?UserId=$KUserId', pay);
      return response;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  saveExpenseApprovedData() async {
    try {
      expenseData.ApprovedAmount = double.tryParse(approvalDetails
              .ApprovalValue ??
          '${expenseDetail.value.LastApprovedAmount ?? expenseDetail.value.Amount}');

      expenseData.ApprovedComment = approvalDetails.Comments;
      expenseData.Status = approvalDetails.ApprovalStatus;
      expenseData.Id = approvalDetails.ObjectId;
      expenseData.PaymentAccountId = expenseDetail.value.PaymentAccountId;
      expenseData.ExpenseAccountId = expenseDetail.value.ExpenseAccountId;
      expenseData.BranchId = expenseDetail.value.BranchId;
      var response = await appService.SaveData(
          'Expense', 'SaveExpenseApprovedData', expenseData);
      return response;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getPurchaseRequestedProducts() async {
    KIsLoading.value = true;
    try {
      var response = await appService.GetDetailsById('PurchaseRequisition',
          'GetPurchaseRequestedProducts', KBasicInfoId.value);
      if (response != null) {
        purchaseRequisition =
            PurchaseRequisitionList.fromJson(response['PurchaseRequest']);
        if (response['RequestedProduct'] != null) {
          requestedProductList.value = List<RequestedProductList>.from(
              response['RequestedProduct']
                  .map((x) => RequestedProductList.fromJson(x)));
        }
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    KIsLoading.value = false;
  }

  getStatus() async {
    KIsLoading.value = true;
    try {
      var response = await appService.GetDetailsWithoutId(
          'PurchaseRequisition', 'GetStatus');
      if (response != null) {
        statusListPurchaseRequisition.value = List<LeadStatusViewModel>.from(
            response.map((x) => LeadStatusViewModel.fromJson(x)));
      }
      approvedStatusData = statusListPurchaseRequisition
          .where((p0) => p0.Name == 'Approved')
          .toList();
      rejectedStatusData = statusListPurchaseRequisition
          .where((p0) => p0.Name == 'Rejected')
          .toList();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    KIsLoading.value = false;
  }

  checkApprovalAndSaveMaterialRequest(bool? status) async {
    try {
      if (status == false) {
        await savePurchaseRequest(status);
        return;
      }
      var response = await appService.GetDetailsById(
          'PurchaseRequisition', 'IsApprovalPending', KBasicInfoId);
      if (response != null && (response == 'false' || response == false)) {
        await savePurchaseRequest(status);
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage(
        'Error While Saving Purchase Requisition Data!',
        Type: 2,
      );
    }
  }

  savePurchaseRequest(status) async {
    try {
      purchaseRequisition.BranchId = KBranchId;
      for (var element in requestedProductList) {
        element.AssignTo ??= purchaseRequisition.AssignTo;
      }
      purchaseRequested.RequestedProduct = requestedProductList;
      purchaseRequested.PurchaseRequisition = purchaseRequisition;
      if (status == false) {
        var response = await appService.GetDetailsWithoutId(
            'PurchaseRequisition', 'UpdatePurchaseStatus?param_1=Rejected');
        if (response != null) {
          purchaseRequisition.Status = response;
          await savePurchaseRequisition(true);
        }
      } else if (status) {
        var response = await appService.GetDetailsWithoutId(
            'PurchaseRequisition', 'UpdatePurchaseStatus?param_1=Approved');
        if (response != null) {
          purchaseRequisition.Status = response;
          await savePurchaseRequisition(true);
        }
      } else {
        await savePurchaseRequisition(false);
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  savePurchaseRequisition(status) async {
    try {
      var response = await appService.SaveData('PurchaseRequisition',
          'SavePurchaseRequestedProducts', purchaseRequested);
      if (response != null) {
        var saveMaterialRequest = response;
        saveMaterialRequest;
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  getNoteListasync() async {
    KIsLoading.value = true;
    try {
      noteListForRaiseAQuery.clear();
      NoteSearch noteSearch = NoteSearch();
      noteSearch.ReferenceId = KBasicInfoId.value;
      noteSearch.PageType = kOrderType;
      noteSearch.length = 100;
      var response = await appService.PostWithQueryString(
        'Lead',
        'GetNoteList',
        noteSearch.toJson(),
        'userrole=$KUserRole',
      );

      if (response != null) {
        noteListForRaiseAQuery.value = List<DateWiseNoteList>.from(
          response.map((x) => DateWiseNoteList.fromJson(x)),
        );
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
    noteListForRaiseAQuery.refresh();
    KIsLoading.value = false;
  }

  Future<bool> saveNote() async {
    KIsLoading.value = true;
    try {
      saveNoteForRaiseAQuery.ReferenceId = KBasicInfoId.value;
      saveNoteForRaiseAQuery.OrderType = kOrderType;
      saveNoteForRaiseAQuery.IsQuery = true;
      var result = await appService.SaveData(
          'Lead', 'CreateNote', saveNoteForRaiseAQuery.toJson());
      if (result != null) {
        KIsLoading.value = false;
        return true;
        // await getNoteListasync(); commented due to every time popup opens it fetches the value so after popup closed do no tneed this;
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error while Saving Data', Type: 2);
    }
    KIsLoading.value = false;
    return false;
  }

  getMaxAmountEmployeeUser() async {
    var response = await appService.GetDetailsByTwoParam(
        'Expense',
        'GetMaxAmountEmployeeUser',
        expenseDetail.value.EmployeeId,
        _editExpenseController.employeeId);

    if (response != null) {
      for (var i = 0; i < response.length; i++) {
        Map<String, dynamic> currentMap = response[i];

        String expenseCategoryId = currentMap['ExpenseCategoryId'];

        if (expenseDetail.value.ExpenseCategoryId == expenseCategoryId) {
          print('Match found');
          expenseCappingAmount.value = currentMap['ExpenseCappingAmount'];
          duration = currentMap['Duration'];
          amount.value = currentMap['Amount'];

          if (expenseDetail.value.Amount! > expenseCappingAmount.value) {
            difference.value =
                expenseDetail.value.Amount! - expenseCappingAmount.value;
            showCapping.value = true;
          } else {
            showCapping.value = false;
          }
          break;
        }
      }
    } else {
      showCapping.value = false;
    }
  }

  getInventoryById() async {
    try {
      invDetails.value = InventoryEditDetail();
      productList.clear();
      var response = await appService.GetDetailsById(
          'Inventory', 'GetInventoryDatabyId', KBasicInfoId.value);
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

  getAllInventoryReceivedInfo() async {
    try {
      var response = await appService.GetDetailsById(
          'Inventory', 'GetAllInventoryReceivedInfo', KBasicInfoId.value);
      if (response != null) {
        inventoryReceivedModalInfo.value =
            List<InventoryReceivedModalInfo>.from(
                response.map((x) => InventoryReceivedModalInfo.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
      rethrow;
    }
  }

  editRegularizationbyId() async {
    try {
      if (KBasicInfoId.value != '') {
        APIRepository http = APIRepository();
        var response = await http.GetDetailsWithoutId('Regularization',
            'EditRegularizationbyId?Id=${KBasicInfoId.value}');
        if (response != null) {
          regularizationList.value = List<RegularizationList>.from(
              response['EmpRegularizationPreDataMapping']
                  .map((x) => RegularizationList.fromJson(x)));
          regularizationListModel.value = regularizationList[0];
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  Future<String> getCategoryTypeByNameLeaveStatus(String lookupName) async {
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('CommonHR',
          'CategoryNameById?CategoryName=LeaveStatus&LookupName=$lookupName');
      if (response != null) {
        return response;
      }
    } catch (e) {
      InsertLog(e);
    }
    return '';
  }
}
