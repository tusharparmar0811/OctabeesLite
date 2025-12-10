import 'package:flexible_tree_view/flexible_tree_view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../Services/common_services.dart';
import '../../../Services/storage_service.dart';
import '../../../all_models.dart';
import '../../CommonModules/View/send_letter_view.dart';
import '../../Documents/Controller/documents_controller.dart';
import '../../Documents/View/documents_view.dart';
import '../../Others/common.dart';

class OrderController extends GetxController {
  RxBool showLoading = true.obs;
  RxBool processLoading = false.obs;
  RxList<ViewOrderDetailsModel> viewOrderDetailsModel =
      <ViewOrderDetailsModel>[].obs;
  late DocumentLibraryController documentController;
  // RxList<OrderList> orderList = <OrderList>[].obs;
  Rx<OrderListModel> orderList = OrderListModel().obs;
  RxList<BillingProductListModel> billingProductList =
      <BillingProductListModel>[].obs;
  RxList<ExtraChargeDataViewModel> extraChargeDetails =
      <ExtraChargeDataViewModel>[].obs;
  RxList<BillingInventoryViewModel> billingInventoryViewModel =
      <BillingInventoryViewModel>[].obs;
  RxList<LastApprovalDetailsModel> lastApprovalDetail =
      <LastApprovalDetailsModel>[].obs;
  RxList<AdditionalFieldGroupModel> additionalFieldGroups =
      <AdditionalFieldGroupModel>[].obs;
  // Rx<ViewAdditinalFieldDetails> viewAdditinalFieldDetails =
  //     ViewAdditinalFieldDetails().obs;
  List<ViewAdditinalFieldDetails> additionalFieldList = [];
  RxList<TaxComponentView> taxComponentView = <TaxComponentView>[].obs;
  RxList<IDValuePair> listTDSTCS = <IDValuePair>[].obs;
  RxList<TaskListModel> taskLists = <TaskListModel>[].obs;
  RxList<OrderProcessViewModel> orderProcessViewModel =
      <OrderProcessViewModel>[].obs;
  RxList<TreeNode<OrderProcessViewModel>> nodes =
      <TreeNode<OrderProcessViewModel>>[].obs;
  RxString orderTypeHeader = ''.obs;
  RxString currencySign = ''.obs, approvalWorkFlowId = ''.obs;
  late var localStorage = Storage();
  RxBool isProductTabLoading = false.obs;
  RxBool showTDSAndTCS = false.obs;
  bool selIsBillCom = false, isDiscountApply = false;
  String taxHeader = 'Tax'.tr;
  late APIRepository appService;
  bool isSubProjectTab = false, sendLetterRight = false;
  String hideShowSubProject = '';

  @override
  void onInit() {
    appService = APIRepository();
    localStorage = Storage();
    orderTypeHeader.value = kOrderType;
    var arguments = Get.arguments;
    setRight();
    super.onInit();
    kIsApprovalPending.value = false;
    if (arguments != null && arguments is Map) {
      KBasicInfoId.value = arguments['Id'] ?? '';
    }
  }

  @override
  Future<void> onReady() async {
    kIsDisableFields.value = false;
    orderTypeHeader.value = getOrderNameToShow(kOrderType);
    showLoading.value = true;
    KIsLoading.value = true;
    var cookiesStringValue =
        await localStorage.getItem('CustomProductFieldNamesWithTokens');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      taxHeader = 'VAT';
    }
    cookiesStringValue = await localStorage.getItem('ShowTDSAndTCS');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      showTDSAndTCS.value = true;
    } else {
      showTDSAndTCS.value = false;
    }
    cookiesStringValue = await localStorage.getItem('IsDiscountApply');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isDiscountApply = true;
    } else {
      isDiscountApply = false;
    }
    hideShowSubProject = await localStorage.getItem('HideShowSubProject');

    await viewOrderDetailsById();
    documentController = Get.put(DocumentLibraryController());
    showLoading.value = false;
    KIsLoading.value = false;
    mediaGalleryController.checkRights();
    super.onReady();
  }

  void onDispose() async {
    // update();
    kProcessId = '';
    kProductline = '';
    KBasicInfoId.value = '';
    KIsLoading.value = false;
    kIsApprovalPending.value = false;
    kIsDisableFields.value = false;
    Get.delete<OrderController>();
    super.onDelete();
  }

  viewOrderDetailsById() async {
    showLoading.value = true;
    try {
      var response = await appService.GetDetailsWithoutId('Order',
          'ViewOrderDetails?OrderId=${KBasicInfoId.value}&getExtra=false');
      if (response != null) {
        orderList.value = OrderListModel?.fromJson(response['OrderListing']);
        kIsDisableFields.value = orderList.value.IsDisableFields ?? false;
        currencySign.value = orderList.value.CurrencySign ?? '';
        if (response['LastApprovalDetails'] != null) {
          orderList.value.LastApprovalDetails =
              LastApprovalDetailsModel?.fromJson(
                  response['LastApprovalDetails']);
        }
        kProductline = orderList.value.ProductLineId ?? '';
        kIsApprovalPending.value =
            orderList.value.LastApprovalDetails?.IsApprovalPending ?? false;
        if (kIsApprovalPending.value && kDebugMode) {
          checkApprovalByModuleStatus(objectId: KBasicInfoId.string);
        }
        // taskLists.value = List<TaskLists>.from(
        //     response['TaskList']['data'].map((x) => TaskLists.fromJson(x)));
        String? amt = '0.00';
        checkForSubProject();
        if (!IsNullOrEmpty(orderList.value.QuotationNo)) {
          List<String> splitPoName =
              (orderList.value.QuotationNo ?? '').split('||NR');
          if (splitPoName.isNotEmpty) {
            orderList.value.QuotationNo = splitPoName[0];
          }
          if (splitPoName.length > 1) {
            amt = double.tryParse(splitPoName[1])?.toStringAsFixed(2);
          }
        }
        if ((orderList.value.TotalAmount ?? 0.00) == 0.00) {
          orderList.value.TotalAmount = double.tryParse(amt ?? '0.00');
        }
        selIsBillCom = response['IsTaxEnable'];
        // billingProductList.value = List<BillingProductListModel>.from(
        //     response['BillingProductListing']
        //         .map((x) => BillingProductListModel.fromJson(x)));
        // extraChargeDetails.value = List<ExtraChargeDetails>.from(
        //     response['ExtraChargeListing']
        //         .map((x) => ExtraChargeDetails.fromJson(x)));
        // taxComponentView.value = List<TaxComponentView>.from(
        //     response['OrderTaxComponents']
        //         .map((x) => TaxComponentView.fromJson(x)));
        additionalFieldList = List<ViewAdditinalFieldDetails>.from(
            response['AdditionalFieldList']
                .map((x) => ViewAdditinalFieldDetails.fromJson(x)));

        showLoading.value = false;
        update();
      }
    } catch (ex) {
      showLoading.value = false;
      KIsLoading.value = false;
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
  }

  onItemTap(Id) async {
    var map = {'Id': Id};
    await Get.toNamed(Routes.VIEW_JOB, arguments: map);
    await refreshOrderDetails();
  }

  getOrderProcess() async {
    processLoading.value = true;
    KIsLoading.value = true;
    try {
      var response = await appService.GetDetailsWithoutId('Order',
          'GetOrderProcess?ProcessLineId=${orderList.value.ProductLineId}&ProcessFor=${orderList.value.OrderType}&OrderId=${orderList.value.Id}&ProcessStatusType=2&Role=$KUserRole&CategoryId=${orderList.value.CategoryId}&SubCategoryId=${orderList.value.SubCategoryId}');
      if (response != null) {
        orderProcessViewModel.value = List<OrderProcessViewModel>.from(
            response.map((x) => OrderProcessViewModel.fromJson(x)));
        update();
        nodes.clear();
        await generateNodes();
      }
      KIsLoading.value = false;
      processLoading.value = false;
      update();
    } catch (ex) {
      showLoading.value = false;
      KIsLoading.value = false;
      InsertLog(ex);
    }
  }

  final int maxDepth = 8;

  generateNodes() async {
    int count = 0;
    int depth = 1;
    for (var i = 0; i < orderProcessViewModel.length; i++) {
      count++;
      await calculateOrderProcessdata(orderProcessViewModel[i]);
      var item = orderProcessViewModel[i];
      item.ProcessNumber = count.toString();
      if (item.Child != null) {
        if (item.Child!.isNotEmpty) {
          item.IsParent = true;
        } else {
          item.IsParent = false;
        }
      } else {
        item.IsParent = false;
      }
      nodes.add(
        TreeNode(
          data: item,
          expanded: false,
          children:
              await generateChildrenNodes(item.Child, count.toString(), depth),
        ),
      );
    }
  }

  Future<List<TreeNode<OrderProcessViewModel>>> generateChildrenNodes(
    List<OrderProcessViewModel>? child,
    String parentNumber,
    int depth,
  ) async {
    var children = <TreeNode<OrderProcessViewModel>>[];

    if (child != null && child.isNotEmpty) {
      int childNumber = 1;
      for (var i = 0; i < child.length; i++) {
        var item = child[i];
        await calculateOrderProcessdata(item);
        item.ProcessNumber = '$parentNumber.$childNumber';
        children.add(
          TreeNode(
            data: item,
            expanded: false,
            children: await generateChildrenNodes(
                item.Child, item.ProcessNumber ?? '', depth),
          ),
        );
        childNumber++;
      }
    }
    return children;
  }

  openDocument(item) async {
    kProcessId = item.Id ?? '';
    await documentController.clearDocumentList();
    await documentController.refreshList();
    await Get.to(() => const ShowFolderList());
    kProcessId = '';
    documentController.folderPath.value = '/';
    documentController.parentIdList.clear();
    await getOrderProcess();
    update();
  }

  calculateOrderProcessdata(OrderProcessViewModel item) {
    try {
      if (item.ESD != null && item.ECD != null) {
        var etd = (DateUtils.dateOnly(item.ECD!))
            .difference(DateUtils.dateOnly(item.ESD!));
        item.EstimatedDays = etd.inDays + 1;
      }
      if (item.ESD != null && item.ASD != null) {
        var atd = (DateUtils.dateOnly(item.ASD!))
            .difference(DateUtils.dateOnly(item.ESD!));
        item.OnTimeDays = atd.inDays;
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  sendLetter() async {
    var map = {
      'PageType': kOrderType,
      'ReferenceId': KBasicInfoId.value,
      'ProductLineId': orderList.value.ProductLineId,
      'CategorId': orderList.value.CategoryId,
      'SubCategoryId': orderList.value.SubCategoryId,
      'EmailId': orderList.value.EmailId,
      'OrderPrefix': '${orderList.value.OrderPrefixNo}',
      'ProcessStatusId': orderList.value.ProcessStatusId,
    };
    await Get.to(() => const SentLetter(), arguments: map);
    await refreshOrderDetails();
  }

  // getProductTabData() async {
  //   _KIsLoading.value = true;
  //   try {
  //     await getBillingProductById();
  //     await getExtraCharges();
  //   } catch (ex) {
  //     InsertLog(ex);
  //     showToastMessage('An Error Occure While Fetching Data!', Type: 2);
  //   }
  //   _KIsLoading.value = false;
  //   update();
  // }

  // getBillingProductById() async {
  //   try {
  //     var _response = await appService.GetDetailsWithoutId('BillingProduct',
  //         'GetBillingProductById?ReferenceId=${_KBasicInfoId.string}');
  //     if (_response != null) {
  //       billingProductList.value = List<BillingProductList>.from(
  //           _response.map((x) => BillingProductList.fromJson(x)));
  //     }
  //     billingProductList.refresh();
  //   } catch (ex) {
  //     rethrow;
  //   }
  // }

  getAllProductTabData() async {
    KIsLoading.value = true;
    try {
      billingProductList.clear();
      extraChargeDetails.clear();
      taxComponentView.clear();
      var response = await appService.GetDetailsWithoutId('Order',
          'GetAllProductTabData?ProductLineId=$kProductline&OrderId=${KBasicInfoId.string}');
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
    extraChargeDetails.refresh();
    billingProductList.refresh();
    KIsLoading.value = false;
  }

  checkApprovalByModuleStatus(
      {required String objectId, String? objectType}) async {
    objectType ??= kOrderType;
    var response = await appService.GetDetailsWithoutId('order',
        'CheckApprovalByModuleStatus/$objectId?param_1=$objectType&branchId=$KBranchId');
    if (response != null) {
      approvalWorkFlowId.value = response['WorkFlowId'];
    }
  }

  convertQuoteToCustomerOrder() async {
    bool validationPassed = await getFormValidations(
      convertOrderFrom: 'Quotation',
      convertOrderTo: 'CustomerOrderNew',
      convertToLabalName: 'Customer Order',
      categoryId: orderList.value.CategoryId,
      subCategoryId: orderList.value.SubCategoryId,
      status: orderList.value.ProcessStatusId,
      validateMandatoryFields: false,
    );
    if (validationPassed) {
      kIsApprovalPending.value = false;
      var map = {
        'QuotationId': KBasicInfoId.value,
        'OrderType': 'CustomerOrderNew',
        'ConvertFromOrderType': 'Quotation'
      };
      await Get.toNamed(Routes.EditOrder, arguments: map);
      KBasicInfoId.value = orderList.value.Id ?? '';
      kOrderType = orderList.value.OrderType ?? '';
      kProductline = orderList.value.ProductLineId ?? '';
      kIsApprovalPending.value =
          orderList.value.LastApprovalDetails?.IsApprovalPending ?? false;
      kIsDisableFields.value = orderList.value.IsDisableFields ?? false;
      await refreshOrderDetails();
      update();
    }
  }

  checkForSubProject() {
    isSubProjectTab = false;
    if (!IsNullOrEmpty(hideShowSubProject)) {
      var productlines = hideShowSubProject.split(',');
      if (productlines.isNotEmpty) {
        for (var element in productlines) {
          if (element == orderList.value.ProductLineName) {
            isSubProjectTab = true;
          }
        }
      }
    }
  }

  void setRight() {
    //TODO: Add rights here also
    sendLetterRight = (checkRightWithVisibility(
            'Quotation', 'QUO_LETTERS', 'VIEW') ||
        checkRightWithVisibility(
            'CustomerOrder', 'CUST_ORDER_LETTER', 'VIEW') ||
        checkRightWithVisibility(
            'CustomerOrderNew', 'CUSTNEW_ORDER_LETTER', 'VIEW') ||
        checkRightWithVisibility('SubOrder', 'BENEFICIARY_LETTER', 'VIEW') ||
        checkRightWithVisibility('PurchaseOrder', 'PURC_LETTERS', 'VIEW'));
  }

  refreshOrderDetails() async {
    KIsLoading.value = true;
    showLoading.value = true;
    await viewOrderDetailsById();
    showLoading.value = false;
    KIsLoading.value = false;
    showLoading.refresh();
    update();
  }
}
