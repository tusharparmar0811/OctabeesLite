// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/additional_field_service.dart';
import 'package:octabees/all_models.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../Services/common_services.dart';
import '../../../Services/storage_service.dart';
import '../../CommonModules/View/popup_customer_view.dart';
import '../../CommonModules/View/popup_search_product_view.dart';
import '../../Lead/View/add_competitor_view.dart';
import '../../Others/common_widgets.dart';

class EditOrderController extends GetxController {
// #region Declare the variables
  ExpansionTileController customerTileController = ExpansionTileController();
  ExpansionTileController basicInfoTileController = ExpansionTileController();
  ExpansionTileController productTileController = ExpansionTileController();
  ExpansionTileController competitorTileController = ExpansionTileController();
  ExpansionTileController shippingAddressTileController =
      ExpansionTileController();
  final AutoScrollController singleChildScrollController =
      AutoScrollController();
  RxString orderHeader = 'order'.obs;
  String validateCompetitor = '',
      zipCodeValidationCountryWise = '',
      taxHeader = 'Tax'.tr,
      currencySign = '',
      rateHeader = 'Rate'.tr,
      convertReferenceId = '',
      isTaxExcluded = '',
      quoteExpiryDate = '',
      convertFromOrderType = '';
  RxBool isPLCCSCLoading = false.obs,
      initLoading = false.obs,
      isSDTCLoading = false.obs,
      isCustomerSDTCLoading = false.obs,
      reasonLost = false.obs,
      isDealerMandatory = false.obs,
      isAssignToLoading = false.obs,
      isSubCategoryMandatory = false.obs,
      reasonDisqualified = false.obs,
      isTerritoryExist = false.obs,
      isTerritoryReadOnly = false.obs,
      isCustomerLoading = false.obs,
      isSALoading = false.obs,
      showCustomerSaveButton = false.obs,
      isExpanded = false.obs,
      showBasicSaveButton = false
          .obs, // this will also expand the Basic card and without it expanded validation will not Work
      isProductCardExpanded = false.obs,
      showCompLoading = false.obs,
      showProdPopupLoading = false.obs,
      doBussinessNameValidate = true.obs,
      showTDSAndTCS = true.obs,
      showCommission = false.obs,
      showProdLoading = false.obs,
      convertFlag = false.obs,
      rightSAVE_ORDER = false.obs,
      isDealer = false.obs,
      isStatusRoleRights = true.obs,
      forTreading = false.obs,
      orderEnablePL = false.obs;
  bool onlySingleAssignTo = false,
      customProductFieldNamesWithTokens = false,
      extraChargeMandatory = false,
      isDiscountApply = false,
      ifPercentage = false,
      validateContactNo = false,
      convertCurrencyRateFlg = false,
      selIsBillCom = true,
      editTDSAmount = false,
      editTCSAmount = false,
      commissionViewRight = false,
      commissionEditRight = false,
      editProductRate = false,
      rightPRODUCT_PRICE = false,
      rightEDIT_TAX = false,
      rightEditPRODUCT = false,
      rightViewPRODUCT = false,
      rightDeletePRODUCT = false,
      enableReadonlyScreens = false,
      isDealerUser = false,
      quotationReadOnlyForDealerUser = false,
      COReadOnlyForDealerUser = false,
      allowZeroRateInProducts = true,
      isAddCustomProductEnable = false,
      isTextProduct = false,
      editableOrderNumber = false,
      isProductCheckPassed = false;
  RxList<Widget> additionalFieldsWidgetList = <Widget>[].obs;
  List<num> editedSubsidyValues = [];
  RxList<CountryViewModel> countryList = <CountryViewModel>[].obs,
      customerCountryList = <CountryViewModel>[].obs;
  late APIRepository appService;
  var order = OrderModel().obs;
  var localStorage = Storage();
  RxList<DropdownList> customerCategoryList = <DropdownList>[].obs,
      customerSubCategoryList = <DropdownList>[].obs,
      contractorList = <DropdownList>[].obs,
      commissionTypeData = <DropdownList>[].obs,
      paymentTermsList = <DropdownList>[].obs,
      allorderSourceData = <DropdownList>[].obs,
      productLineList = <DropdownList>[].obs,
      categoryList = <DropdownList>[].obs,
      subCategoryList = <DropdownList>[].obs,
      dealerDropDownList = <DropdownList>[].obs,
      orderTDSList = <DropdownList>[].obs,
      orderTCSList = <DropdownList>[].obs,
      reasonList = <DropdownList>[].obs,
      userList = <DropdownList>[].obs,
      transportationTermList = <DropdownList>[].obs,
      stateList = <DropdownList>[].obs,
      districtList = <DropdownList>[].obs,
      talukaList = <DropdownList>[].obs,
      cityList = <DropdownList>[].obs,
      customerStateList = <DropdownList>[].obs,
      customerDistrictList = <DropdownList>[].obs,
      customerTalukaList = <DropdownList>[].obs,
      customerCityList = <DropdownList>[].obs,
      commissionTypeList = <DropdownList>[].obs,
      leadSourceData = <DropdownList>[].obs;
  List<DropdownList>? allReasonList;
  RxList<BillingCompanyListModel> billingCompanyList =
      <BillingCompanyListModel>[].obs;
  List<OrderAssigneesModel> orderAssignees = [];
  RxList<String> assignToList = <String>[].obs, entityTypeList = <String>[].obs;
  List<String> fieldsToBeValidate = [];
  RxList<LeadStatusViewModel> statusData = <LeadStatusViewModel>[].obs;
  RxList<IDValuePair> territoryList = <IDValuePair>[].obs,
      closingProbabilityTypeList = <IDValuePair>[].obs;
  Rx<ShippingAddressModel> address = ShippingAddressModel().obs;
  Rx<entity> customer = entity().obs;
  RxList<CompetitorDataListModel> competitorList =
      <CompetitorDataListModel>[].obs;

  RxList<BillingProductListModel> billingProductLists =
      <BillingProductListModel>[].obs;

  var orderDetails = OrderDetails();
  List<IDValuePair> kGSTList = [];
  var readOnlyflg = false;
  List<StatusRoleRights> statusRightsList = [];
  OrderListModel dealerData = OrderListModel();
  // #region Product card related variables
  int qtyDecimalPoint = 0;
  int decimalPoint = 0;
  RxList<ApplicableUom> listOfUOM = <ApplicableUom>[].obs;

  RxList<CommonIdNamePair> discountTypeList = <CommonIdNamePair>[].obs;
  RxList<String> kInCardGSTList = <String>[].obs;
  List<TaxComponentView> taxListForOrder = [], orderTaxComponents = [];
  Rx<num> finalSubTotal = 0.0.obs,
      finalTotal = 0.0.obs,
      finalTotalCharge = 0.0.obs,
      finalTotalGST = 0.0.obs;
  RxList<ExtraChargeDataViewModel> orderExtraCharges =
      <ExtraChargeDataViewModel>[].obs;
  List<String> productLineListForAddInvTab = [];
  bool fromListing = false;
  // #endregion
  var arguments;

  RxBool isHideShippingAddressForEditOrder = true.obs;
  List<getFlagValue> shippingAddressHidePLCCAndSCBaseForEditOrder =
      <getFlagValue>[];
  RxBool isHide = false.obs;
// #endregion

// #region  Controller specific Methods

  @override
  void onReady() async {
    localStorage = Storage();
    appService = APIRepository();
    arguments = Get.arguments;
    KBasicInfoId.value = '';
    kProductline = '';
    showBasicSaveButton.value = false;
    showCustomerSaveButton.value = true;

    if (arguments != null && arguments.isNotEmpty && arguments is Map) {
      KBasicInfoId.value = arguments['OrderId'] ?? '';
      fromListing = (arguments['FromListing'] ?? '').toString().isTrue;

      if (!IsNullOrEmpty(arguments['LeadId'])) {
        convertReferenceId = arguments['LeadId'] ?? '';
        convertFlag.value = true;
      }
      if (!IsNullOrEmpty(arguments['QuotationId'])) {
        convertReferenceId = arguments['QuotationId'] ?? '';
        convertFlag.value = true;
      }
      if (!IsNullOrEmpty(arguments['TaskId'])) {
        convertReferenceId = arguments['TaskId'] ?? '';
        convertFlag.value = true;
      }
      if (!IsNullOrEmpty(arguments['OrderType'])) {
        kOrderType = arguments['OrderType'] ?? '';
      } // also used as conver to Type order
      convertFromOrderType = arguments['ConvertFromOrderType'] ?? '';
    }

    if (convertFlag.value || !IsNullOrEmpty(KBasicInfoId.string)) {
      showBasicSaveButton.value = true;
      showCustomerSaveButton.value = false;
    }
    initLoading.value = true;
    KIsLoading.value = true;
    try {
      onLoadCheckRights();
      await setVariablesFromLocalStorage();
      await clearData();
      orderHeader.value = getOrderNameToShow(kOrderType);
      await initCall();
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
    initLoading.value = false;

    super.onReady();
  }

  void onDispose() {
    isDealerMandatory.value = false;
    kIsApprovalPending.value = false;
    convertReferenceId = '';
    convertFlag.value = false;
    additionalFieldsWidgetList.clear();
    additionalFieldsWidgetList.refresh();
    clearAdditionalFields();
    // competitorList.clear();
    // saveBillingProduct.clear();
    Get.delete<EditOrderController>();
    super.onDelete();
  }

  setVariablesFromLocalStorage() async {
    String cookiesStringValue = '';
    cookiesStringValue = await localStorage.getItem('ValidateContactNo');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      validateContactNo = true;
    }
    isTerritoryExist.value = false;
    cookiesStringValue = await localStorage.getItem('IsTerritoryExist');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isTerritoryExist.value = true;
      isTerritoryExist.refresh();
    }
    isTerritoryReadOnly.value = false;
    cookiesStringValue = await localStorage.getItem('IsTerritoryReadOnly');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isTerritoryReadOnly.value = true;
      isTerritoryReadOnly.refresh();
    }
    cookiesStringValue = await localStorage.getItem('QtyDecimalPoint');
    if (!IsNullOrEmpty(cookiesStringValue)) {
      qtyDecimalPoint = int.tryParse(cookiesStringValue) ?? 0;
    }
    cookiesStringValue = await localStorage.getItem('DecimalPoint');
    if (!IsNullOrEmpty(cookiesStringValue)) {
      decimalPoint = int.tryParse(cookiesStringValue) ?? 0;
    }

    onlySingleAssignTo = false;
    cookiesStringValue = await localStorage.getItem('OnlySingleAssignTo');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      onlySingleAssignTo = true;
    }
    cookiesStringValue = await localStorage.getItem('ShowTDSAndTCS');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      showTDSAndTCS.value = true;
    } else {
      showTDSAndTCS.value = false;
    }
    cookiesStringValue =
        await localStorage.getItem('CustomerSubCategoryMandatory');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isSubCategoryMandatory.value = true;
      isSubCategoryMandatory.refresh();
    }
    cookiesStringValue = await localStorage.getItem('IsDiscountApply');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isDiscountApply = true;
    }
    cookiesStringValue = await localStorage.getItem('ExtraChargeMandatory');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      extraChargeMandatory = true;
    }
    validateCompetitor = await localStorage.getItem('ValidateCompetitor');
    isTaxExcluded = await localStorage.getItem('IsIncTaxCalculation');

    cookiesStringValue =
        await localStorage.getItem('CustomProductFieldNamesWithTokens');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      customProductFieldNamesWithTokens = true;
      taxHeader = 'VAT';
      rateHeader = 'Price';
    }

    zipCodeValidationCountryWise =
        await localStorage.getItem('ZipCodeValidationCountryWise');
    quoteExpiryDate = await localStorage.getItem('ExpiryDate');
    cookiesStringValue = await localStorage.getItem('EnableReadonlyScreens');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      enableReadonlyScreens = true;
    }
    cookiesStringValue = await localStorage.getItem('EditableOrderNumber');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.contains(kOrderType)) {
      editableOrderNumber = true;
    }
    cookiesStringValue = await localStorage.getItem('AllowZeroRateInProducts');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'false') {
      allowZeroRateInProducts = false;
    }
    cookiesStringValue = await localStorage.getItem('ForTreading');
    if (!IsNullOrEmpty(cookiesStringValue)) {
      productLineListForAddInvTab = cookiesStringValue.split(',');
    }
    discountTypeList.clear();
    var temp = CommonIdNamePair();
    temp.Id = '1';
    temp.Name = '₹';
    discountTypeList.add(temp);
    temp = CommonIdNamePair();
    temp.Id = '2';
    temp.Name = '%';
    discountTypeList.add(temp);
    entityTypeList.add('Customer');
    entityTypeList.add('Prospect');
    var closingProbabilityType = [
      '0',
      '10',
      '20',
      '30',
      '40',
      '50',
      '60',
      '70',
      '80',
      '90'
    ];

    closingProbabilityTypeList.clear();
    for (String item in closingProbabilityType) {
      var newItem = IDValuePair();
      newItem.Id = item;
      newItem.Name = '$item % ';
      closingProbabilityTypeList.add(newItem);
    }
    // #region DealerLogin changes
    isDealerUser = false;
    cookiesStringValue = await localStorage.getItem('ReadOnlyForDealerUser');
    if (!IsNullOrEmpty(cookiesStringValue)) {
      var SplitReadOnlyForDealerUser = [];
      var TotalReadOnlyForDealerUser = cookiesStringValue.split(',');
      for (var value in TotalReadOnlyForDealerUser) {
        SplitReadOnlyForDealerUser = value.split(':');
        if (SplitReadOnlyForDealerUser.isNotEmpty) {
          if (SplitReadOnlyForDealerUser[0]
              .toString()
              .toLowerCase()
              .contains('quotation')) {
            if (SplitReadOnlyForDealerUser[1].toString().trim().toLowerCase() ==
                'true') {
              quotationReadOnlyForDealerUser = true;
            } else {
              quotationReadOnlyForDealerUser = false;
            }
          }

          if (SplitReadOnlyForDealerUser[0]
              .toString()
              .toLowerCase()
              .contains('customerorder')) {
            if (SplitReadOnlyForDealerUser[1].toString().trim().toLowerCase() ==
                'true') {
              COReadOnlyForDealerUser = true;
            } else {
              COReadOnlyForDealerUser = false;
            }
          }
        }
      }

      getDataByRole();
    }

    shippingAddressHidePLCCAndSCBaseForEditOrder.clear();
    cookiesStringValue = await localStorage.getItem('SimplifyOrderSegmentWise');
    if (cookiesStringValue.hasValue) {
      var jsondecoded = jsonDecode(cookiesStringValue);

      shippingAddressHidePLCCAndSCBaseForEditOrder =
          List<getFlagValue>.from(// convert JSON object into List
              jsondecoded.map((x) => getFlagValue.fromJson(x)));
    }
    // #endregion
  }

// #endregion

  initCall() async {
    try {
      if (IsNullOrEmpty(KBasicInfoId.string)) {
        await getAllDropDowns();
        customer.value.Salutation = 1;
        if (convertFlag.value && !IsNullOrEmpty(convertReferenceId)) {
          await runConvertCaseForOrder();
        }
        await getBillingCompanyList();
        await getTaxList();
        order.value.OrderDate = DateTime.now();
        DateTime tempdate = DateTime.now();
        tempdate =
            tempdate.add(Duration(days: int.tryParse(quoteExpiryDate) ?? 0));
        order.value.ExpiryDate = tempdate;
        await getDefaultBranchCurrency();
        order.value.CurrencyConvertRate = 1;
        await convertDataByCurrency(order.value.Currency);
        if (await localStorage.getItem('CreateCOforDealer') == 'true' &&
            isDealer.value == true &&
            kOrderType == 'CustomerOrderNew' &&
            KBasicInfoId.value == '' &&
            convertReferenceId == '') {
          showCustomerSaveButton.value = false;
          showBasicSaveButton.value = true;
          await setCustomerDetails(dealerData, entityType: 'Dealer');
        }
        order.value.IsSplitProduct = false;
        await getValueFromSystemSetting();
      } else {
        await getOrderListbyId();
      }
      getStatusRoleRights();
      await checkPLEnable();
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error while Fetching Data');
    }
  }

  clearData() {
    order.value = OrderModel();
    productLineList.clear();
    assignToList.clear();
    categoryList.clear();
    subCategoryList.clear();
  }

  bool checkDynamicFieldValidaion(String fieldName) {
    if (fieldsToBeValidate.isNotEmpty) {
      for (var item in fieldsToBeValidate) {
        if (item.replaceAll(' ', '').toLowerCase() ==
            fieldName.replaceAll(' ', '').toLowerCase()) {
          return true;
        }
      }
    }

    return false;
  }

  getOrderListbyId() async {
    try {
      kIsApprovalPending.value = false;
      kIsDisableFields.value = false;
      if (!IsNullOrEmpty(KBasicInfoId.string)) {
        var response = await appService.GetDetailsWithoutId('Order',
            'GetOrderListbyId?Id=${KBasicInfoId.string}&orderName=$kOrderType&userRole=$KUserRole');
        orderDetails = OrderDetails.fromJson(response);
        // #region Basic Detials Tab sets
        convertFlag.value = false;
        if (orderDetails.OrderList != null) {
          currencySign = orderDetails.OrderList!.CurrencySign ?? '';
          kIsApprovalPending.value =
              orderDetails.LastApprovalDetails?.IsApprovalPending ?? false;
          kIsDisableFields.value =
              orderDetails.OrderList!.IsDisableFields ?? false;
          await clearData();
          order.value = OrderModel.fromJson(orderDetails.OrderList!.toJson());
          kProductline = order.value.ProductLineId ?? '';
          await setCustomerDetails(orderDetails.OrderList!);
          await getAllDropDowns();
          await getBillingCompanyList();
          selIsBillCom = orderDetails.IsTaxEnable ?? false;
          showCommission.value = orderDetails.OrderList!.IsCommission ?? false;

          if (orderDetails.ProductLineList != null &&
              orderDetails.ProductLineList!.isNotEmpty) {
            for (IDValuePair productline
                in orderDetails.ProductLineList ?? []) {
              var item = DropdownList();
              item.Id = productline.Id;
              item.Name = productline.Name;
              item.ParentId = productline.LookupCategoryId;
              productLineList.add(item);
            }
          }

          if (orderDetails.CategoryList != null &&
              orderDetails.CategoryList!.isNotEmpty) {
            categoryList.value = orderDetails.CategoryList ?? [];
          }
          if (orderDetails.SubCategoryList != null &&
              orderDetails.SubCategoryList!.isNotEmpty) {
            for (IDValuePair subCategory
                in orderDetails.SubCategoryList ?? []) {
              var item = DropdownList();
              item.Id = subCategory.Id;
              item.Name = subCategory.Name;
              item.ParentId = subCategory.LookupCategoryId;
              subCategoryList.add(item);
            }
          }
          if (!IsNullOrEmpty(order.value.CategoryId) &&
              subCategoryList.isEmpty) {
            await getCategoryByProductLineId(order.value.ProductLineId);
          }
          // await changeProductLineStatus();
          if (response['OrderStatus'] != null) {
            statusData.value = List<LeadStatusViewModel>.from(
                response['OrderStatus']
                    .map((x) => LeadStatusViewModel.fromJson(x)));
          }
          for (var element in statusData) {
            element.Id = element.ProcessStatusId;
          }
          await afterStatusListFilledCall();
          await getUserList(territoryId: order.value.TerritoryId);
          if (orderDetails.lstAssignToList != null &&
              orderDetails.lstAssignToList!.isNotEmpty) {
            assignToList.value =
                orderDetails.lstAssignToList!.map((e) => e.id ?? '').toList();
          }
          assignToList.refresh();
          await checkHasProduct(order.value.ProductLineId, false);
          if (orderDetails.ShippingAddress != null) {
            address.value = orderDetails.ShippingAddress!;
          }
          await leadStatusReason();
          await getCountryData();
          DealerAsLeadSourceData();
        }
        if ((assignToList.contains(KUserId)) ||
            (order.value.CreatedBy ?? '').toLowerCase() ==
                KUserId.toLowerCase() ||
            hasRole('Administrator')) {
          readOnlyflg = true;
        }

        if (kIsDisableFields.value != true &&
            !readOnlyflg &&
            enableReadonlyScreens) {
          kIsDisableFields.value = true;
        }
        kIsDisableFields.refresh();

        // #endregion
        // #region PRoduct Tab related code
        billingProductLists.value = orderDetails.BillingProductList ?? [];
        orderExtraCharges.value = orderDetails.OrderExtracharge ?? [];
        orderTaxComponents = orderDetails.OrderTaxComponents ?? [];
        kGSTList = orderDetails.TaxList ?? [];
        kInCardGSTList.value = kGSTList.map((e) => e.Name ?? '').toList();
        await checkForTreding();
        isAddCustomProductEnable = false;
        var systemSettings = orderDetails.SystemSettingList ?? [];
        for (IDValuePair value in systemSettings) {
          if (value.Name == 'AddCustomProduct') {
            if (value.Value == 'true') {
              isAddCustomProductEnable = true;
            }
          }
          if (value.Name == 'IstextProduct') {
            String isTextProductName = value.Value.value;
            isTextProduct = isTextProductName.contains(kOrderType);
            if (!isTextProduct) {
              isAddCustomProductEnable = false;
            }
          }
        }
        if (rightViewPRODUCT) {
          setProductRelatedData(false);
        }
        // #endregion
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Fetching Data');
    }
  }

  void DealerAsLeadSourceData() {
    if (leadSourceData.isNotEmpty &&
        !IsNullOrEmpty(order.value.OrderSourceId)) {
      var leadSource = leadSourceData
          .firstWhereOrNull((p0) => p0.Id == order.value.OrderSourceId);
      if (leadSource != null) {
        isDealerMandatory.value =
            leadSource.SubValue.toString().toLowerCase() ==
                    'dealer'.toLowerCase()
                ? true
                : false;
      }
    }
  }

  getAllDropDowns() async {
    try {
      await getCountryData();
      await getCustomerCountryData();

      var search = OrderSearch();
      search.Type = kOrderType;
      search.BranchId = KBranchId;
      search.UserRole = await localStorage.getItem('userRole');
      search.OrderId =
          IsNullOrEmpty(KBasicInfoId.string) ? null : KBasicInfoId.string;
      var repsonse = await appService.SaveData(
          'Lead', 'LoadDropDownData', search.toJson());
      var allDropdownItem = DropDownDataList.fromJson(repsonse);
      await getProductLine(() {});
      customerCategoryList.value = allDropdownItem.CategoryList ?? [];
      customerSubCategoryList.value = allDropdownItem.SubCategoryList ?? [];
      // categoryList.value = allDropdownItem.CategoryList ?? [];
      commissionTypeData.value = allDropdownItem.CommissionTypeList ?? [];
      allReasonList = allDropdownItem.LostReasonList ?? [];
      paymentTermsList.value = allDropdownItem.PaymentTerms ?? [];
      allorderSourceData.value = allDropdownItem.LeadSourceList ?? [];
      leadSourceData.value = allDropdownItem.LeadSourceList ?? [];
      dealerDropDownList.value = allDropdownItem.DealerList ?? [];
      transportationTermList.value = allDropdownItem.TransportationTerms ?? [];
      orderTDSList.value = allDropdownItem.TDSList ?? [];
      orderTCSList.value = allDropdownItem.TCSList ?? [];
      commissionTypeList.value = allDropdownItem.CommissionTypeList ?? [];
      if (IsNullOrEmpty(order.value.OrderSourceId) &&
          isDealer.isTrue &&
          KBasicInfoId.value == '' &&
          (kOrderType == 'Quotation' || kOrderType == 'CustomerOrderNew')) {
        for (var value in leadSourceData) {
          if (value.SubValue != null &&
              value.SubValue!.toLowerCase() == 'dealer') {
            if (value.Name!.toLowerCase().contains('dealer') ||
                value.Name!.toLowerCase().contains('Channel Partner')) {
              order.value.OrderSourceId = value.Id;
              break;
            }
          }
        }
      }
      if (allDropdownItem.DealerId != null) {
        isDealer.value = true;
        if (IsNullOrEmpty(KBasicInfoId.string)) {
          if (quotationReadOnlyForDealerUser && kOrderType == 'Quotation') {
            isDealerUser = true;
          }
          if (COReadOnlyForDealerUser && kOrderType == 'CustomerOrderNew') {
            isDealerUser = true;
          }
        }
        order.value.DealerId = allDropdownItem.DealerId;
      } else {
        isDealer.value = false;
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getProductLine(Function callback) async {
    var productLines =
        json.decode(await localStorage.getItem('UserProductLines'));

    if (productLines != null && productLines.length > 0) {
      productLineList.value = List<DropdownList>.from(
          productLines.map((x) => DropdownList.fromJson(x)));
    }
    if (productLineList.length == 1) {
      order.value.ProductLineId = productLineList.first.Id;
      kProductline = productLineList.first.Id ?? '';
      if(!IsNullOrEmpty(KBasicInfoId.string)){
        checkHasProduct(order.value.ProductLineId, false);
      }
      else if(IsNullOrEmpty(KBasicInfoId.string)){
        checkHasProduct(kProductline, true);
      }
    }
    else if (!IsNullOrEmpty(KDefaultProductLineId) && IsNullOrEmpty(KBasicInfoId.string)){
      order.value.ProductLineId = KDefaultProductLineId;
      kProductline = order.value.ProductLineId ?? '';
      checkHasProduct(kProductline, true);
    }
    callback();
  }

  getBillingCompanyList() async {
    try {
      billingCompanyList.value = kBillingCompanyList
          .where((element) => element.BranchId == KBranchId)
          .toList();
      if (IsNullOrEmpty(order.value.BillingCompanyId)) {
        if (billingCompanyList.length == 1 ||
            IsNullOrEmpty(KBasicInfoId.string)) {
          order.value.BillingCompanyId = billingCompanyList.first.Id;
          if (!IsNullOrEmpty(billingCompanyList.first.Id)) {
            selIsBillCom = billingCompanyList.first.IsGSTEnable ?? false;
          }
        }
      } else {
        for (var x in billingCompanyList) {
          if (x.BranchId == KBranchId &&
              x.IsBillingCompany == true &&
              IsNullOrEmpty(KBasicInfoId.value) &&
              IsNullOrEmpty(order.value.BillingCompanyId) &&
              x.IsDefaultLocation == true) {
            order.value.BillingCompanyId = x.Id;
            selIsBillCom = x.IsGSTEnable ?? false;
          }
        }
      }
      if (!IsNullOrEmpty(order.value.BillingCompanyId)) {
        var x = billingCompanyList
            .firstWhereOrNull((p0) => p0.Id == order.value.BillingCompanyId);
        if (x != null) {
          selIsBillCom = x.IsGSTEnable ?? false;
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  checkHasProduct(String? productlineId, bool newCase) async {
    try {
      if (!IsNullOrEmpty(productlineId)) {
        if (isTerritoryExist.isTrue) {
          await getTerritoryList();
        } else {
          await getUserList(territoryId: order.value.TerritoryId);
        }
        await getCategoryByProductLineId(productlineId);
        await getExtraChargesList();
        await checkExtraCharges(productlineId, newCase);
      }
      if (newCase) {
        await changeProductLineStatus();
        await changeStatuslogic();
        await afterStatusListFilledCall();
      }
      await getDynamicValidation();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  getCategoryByProductLineId(productCategoryId) async {
    try {
      if (!IsNullOrEmpty(productCategoryId)) {
        categoryList.clear();

        var tempCCList = customerCategoryList
            .where((element) => element.ParentId == productCategoryId)
            .toList();

        categoryList.value = tempCCList;
        categoryList.refresh();
        if (categoryList.length == 1) {
          order.value.CategoryId = categoryList.first.Id;
        }
        else if(IsNullOrEmpty(order.value.CategoryId) && !IsNullOrEmpty(KDefaultCategoryId) && IsNullOrEmpty(KBasicInfoId.string)){
          order.value.CategoryId = KDefaultCategoryId;
        }

        subCategoryList.clear();
        if (!IsNullOrEmpty(order.value.CategoryId)) {
          var tempCSCList = (customerSubCategoryList
              .where((element) => element.ParentId == order.value.CategoryId)
              .toList());

          subCategoryList.value = tempCSCList;

          subCategoryList.refresh();
          if (subCategoryList.length == 1) {
            order.value.SubCategoryId = subCategoryList.first.Id;
          }
        }
        update();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getUserList({String? territoryId, Function? callback}) async {
    isAssignToLoading.value = true;
    try {
      var appService = APIRepository();
      userList.clear();
      if (isTerritoryExist.isTrue &&
          (kOrderType == 'Quotation' || kOrderType == 'CustomerOrderNew') &&
          order.value.ProductLineId.hasValue &&
          territoryId.hasValue &&
          isDealer.isFalse) {
        var response = await appService.GetDetailsByFiveParam(
            'Common',
            'GetUserListByTerritory',
            territoryId,
            order.value.ProductLineId,
            kOrderType,
            KBasicInfoId.string,
            order.value.CategoryId);

        userList.clear();
        if (response != null) {
          userList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
          userList.refresh();
          order.refresh();
          // if ($scope.NewLead) {
          //     $scope.userList = $filter('filter')($scope.CopyUserList, { IsActive: true }, true);
          // } else {
          //     $scope.userList = angular.copy($scope.CopyUserList)
          // }
        }
        if (callback != null) {
          callback();
        }
      } else if (isDealer.isTrue) {
        var response = await appService.GetDetailsById(
            'Lead', 'GetAssociatedUserList', KBasicInfoId.string);

        userList.clear();
        if (response != null) {
          userList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
          userList.refresh();
          order.refresh();
          // if ($scope.NewLead) {
          //     $scope.userList = $filter('filter')($scope.CopyUserList, { IsActive: true }, true);
          // } else {
          //     $scope.userList = angular.copy($scope.CopyUserList)
          // }
        }
        if (callback != null) {
          callback();
        }
      } else {
        //var userList = CommonService.getUserListByProductLine(lead.value.ProductCategoryId);
        var response = await appService.GetDetailsByExtraParam(
          'Common',
          'GetUsersByProductLineId',
          order.value.ProductLineId,
          kOrderType,
          KBasicInfoId.string,
        );

        userList.clear();
        if (response != null) {
          userList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
          userList.refresh();
          order.refresh();
          // if ($scope.NewLead) {
          //     $scope.userList = $filter('filter')($scope.CopyUserList, { IsActive: true }, true);
          // } else {
          //     $scope.userList = angular.copy($scope.CopyUserList)
          // }
        }
        if (callback != null) {
          callback();
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }

    if (KBasicInfoId.isEmpty) {
      if (convertFlag.isTrue) {
        var checkifexistes = assignToList.toList();
        assignToList.clear();
        for (var user in checkifexistes) {
          var check =
              userList.firstWhereOrNull((element) => element.Id == user);
          if (check != null) {
            assignToList.add(user);
          }
        }
      } else {
        assignToList.clear();
        var check =
            userList.firstWhereOrNull((element) => element.Id == KUserId);
        if (check != null) {
          assignToList.add(KUserId);
        }
      }
    }
    isAssignToLoading.value = false;
  }

  getTerritoryList() async {
    if (isTerritoryExist.value) {
      var ids = <String>[];
      var categoryIds = <String>[];
      if (!IsNullOrEmpty(order.value.ProductLineId)) {
        ids.add(order.value.ProductLineId ?? '');
      }

      if (!IsNullOrEmpty(order.value.CategoryId)) {
        categoryIds.add(order.value.CategoryId ?? '');
      }

      TerritorySerachViewModel obj = TerritorySerachViewModel();
      obj.ProductLineIds = ids;
      obj.CategoryIds = categoryIds;

      if (ids.isNotEmpty) {
        var getTerritory = await APIRepository()
            .SaveData('User', 'GetTerritoryByProductLineId', obj.toJson());
        if (getTerritory != null) {
          territoryList.value = List<IDValuePair>.from(
              getTerritory.map((x) => IDValuePair.fromJson(x)));
          // if (isTerritoryReadOnly.isFalse) {
          //   order.value.TerritoryId = null;
          //   var tempterritory = territoryList
          //       .where((p0) =>
          //           (p0.IdString ?? '').toLowerCase() ==
          //               KUserId.toLowerCase() &&
          //           IsNullOrEmpty(order.value.TerritoryId))
          //       .toList();
          //   if (tempterritory.isNotEmpty) {
          //     var territory = tempterritory.first;
          //     if (!IsNullOrEmpty(territory.ID)) {
          //       order.value.TerritoryId = territory.ID;
          //     }
          //   }
          // }
          if (territoryList.length == 1) {
            order.value.TerritoryId = territoryList[0].ID;
          }
          getUserList(territoryId: order.value.TerritoryId);
        }
      }
    }
  }

  changeProductLineStatus() async {
    try {
      APIRepository http = APIRepository();
      statusData.clear();
      if (!IsNullOrEmpty(order.value.ProductLineId)) {
        var response = await http.GetDetailsWithoutId(
            'Lead',
            'GetLeadStatusById'
                "?ProcessLineId=${order.value.ProductLineId ?? ''}"
                '&ProcessFor=$kOrderType'
                '&OrderId=null'
                '&ProcessStatusType=Status'
                "&CategoryId=${order.value.CategoryId ?? ''}"
                "&SubCategoryId=${order.value.SubCategoryId ?? ''}"
                '&IsFromList=null');
        if (response != null) {
          statusData.value = List<LeadStatusViewModel>.from(
            response.map((x) => LeadStatusViewModel.fromJson(x)),
          ).toList();
        }
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  afterStatusListFilledCall() async {
    try {
      var check = statusData.firstWhereOrNull(
          (element) => element.Id == order.value.ProcessStatusId);
      if (check == null) {
        order.value.ProcessStatusId = null;
        order.refresh();
      }
      if (!IsNullOrEmpty(order.value.ProductLineId)) {
        additionalFieldsWidgetList.clear();
        additionalFieldsWidgetList.value = await GetAdditionalField(
          order.value.ProductLineId,
          kOrderType,
          order.value.CategoryId,
          order.value.SubCategoryId,
          convertreferenceId: convertFlag.value ? convertReferenceId : null,
        );
        additionalFieldsWidgetList.refresh();
      }
      doBussinessNameValidate.value = true;
      if (!IsNullOrEmpty(order.value.CategoryId)) {
        var check = categoryList
            .firstWhereOrNull((p0) => p0.Id == order.value.CategoryId);
        if (check != null && !IsNullOrEmpty(check.SubValue)) {
          if (check.SubValue.toString().replaceAll(' ', '').toLowerCase() ==
              'businessname') {
            doBussinessNameValidate.value = false;
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  changeStatuslogic() {
    if (statusData.length == 1) {
      order.value.ProcessStatusId = statusData[0].Id;
      order.refresh();
    }
    if (IsNullOrEmpty(order.value.ProcessStatusId)) {
      var listofStatus = (statusData.where((element) =>
          (element.Name.toString().replaceAll(' ', '').toLowerCase() ==
                  'New'.toLowerCase() ||
              element.Name.toString().replaceAll(' ', '').toLowerCase() ==
                  'Draft'.toLowerCase()))).toList();
      if (listofStatus.isNotEmpty) {
        order.value.ProcessStatusId = listofStatus[0].Id;
      } else {
        order.value.ProcessStatusId = statusData[0].Id;
      }
    }
  }

  getDynamicValidation() async {
    if (!IsNullOrEmpty(order.value.ProcessStatusId)) {
      await applyValidations(
        appService,
        (List<String> value) {
          fieldsToBeValidate = value;
          update();
        },
        leadStatus: order.value.ProcessStatusId,
        productLineId: order.value.ProductLineId,
      );
    }
  }

  leadStatusReason() {
    reasonLost.value = false;
    reasonDisqualified.value = false;
    for (int i = 0; i < statusData.length; i++) {
      var status = statusData[i];
      reasonList.value = (allReasonList ?? [])
          .where((element) =>
              (element.SubValue ?? '').toLowerCase() ==
                  (status.Name ?? '').toLowerCase() &&
              (element.ParentId ?? '').toLowerCase() ==
                  (order.value.ProductLineId ?? '').toLowerCase())
          .toList();

      if (reasonList.isEmpty) {
        reasonList.value = (allReasonList ?? [])
            .where((element) =>
                (element.SubValue ?? '').toLowerCase() ==
                    (status.Name ?? '').toLowerCase() &&
                element.ParentId == null)
            .toList();
      }
      if ((((status.Name ?? '').replaceAll(' ', '').toLowerCase() == 'lost' ||
                  (status.Name ?? '').replaceAll(' ', '').toLowerCase() ==
                      'disqualified' ||
                  (status.Name ?? '').replaceAll(' ', '').toLowerCase() ==
                      'forlost') ||
              reasonList.isNotEmpty) &&
          (order.value.ProcessStatusId ?? '').toLowerCase() ==
              (status.Id ?? '').toLowerCase()) {
        if (KTenantCode != 'GREENIFIT') {
          reasonLost.value = true;
          if (status.Name == 'Disqualified') {
            reasonDisqualified.value = true;
          }
        }
        break;
      }
    }
    reasonLost.refresh();
  }

// #region shipping address related Methods for location fetch
  getCountryData({bool checkStateAndOthersAlso = true}) async {
    countryList.clear();
    APIRepository appService = APIRepository();
    var response =
        await appService.GetDetailsWithoutId('Lookup', 'GetCountryData');

    if (response != null) {
      countryList.value = List<CountryViewModel>.from(
          response.map((x) => CountryViewModel.fromJson(x)));
    }
    if (IsNullOrEmpty(address.value.Country)) {
      address.value.Country = await localStorage.getItem('LocalCountry');
    }
    countryList.refresh();
    if (!IsNullOrEmpty(address.value.Country) && checkStateAndOthersAlso) {
      await getStateData(address.value.Country);
    }
    address.refresh();
    update();
  }

  getStateData(countryId) async {
    if (!IsNullOrEmpty(countryId)) {
      APIRepository appService = APIRepository();
      var response =
          await appService.GetDetailsById('Lookup', 'GetStateData', countryId);

      if (response != null) {
        stateList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (!IsNullOrEmpty(address.value.State)) {
        if (!IsNullOrEmpty(address.value.District)) {
          await getCityData(address.value.District);
        } else {
          await getCityData(address.value.State);
        }
        await getDistrictData(address.value.State);
      }
    }
    stateList.refresh();
    update();
  }

  getDistrictData(stateId) async {
    if (!IsNullOrEmpty(stateId)) {
      districtList.clear();
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsById(
          'Lookup', 'GetDistrictData', '$stateId');

      if (response != null) {
        districtList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (!IsNullOrEmpty(address.value.District)) {
        await getTalukaData(address.value.District);
      }
    }
    districtList.refresh();
    update();
  }

  getTalukaData(districtId) async {
    if (!IsNullOrEmpty(districtId)) {
      talukaList.clear();
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsById(
          'Lookup', 'GetTalukaData', '$districtId');

      if (response != null) {
        talukaList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (!IsNullOrEmpty(address.value.Taluka)) {
        await getCityData(address.value.Taluka);
      }
    }
    address.refresh();
    talukaList.refresh();
    update();
  }

  getCityData(talukaId) async {
    if (!IsNullOrEmpty(talukaId)) {
      cityList.clear();
      APIRepository appService = APIRepository();
      var response =
          await appService.GetDetailsById('Lookup', 'GetCityData', talukaId);

      if (response != null) {
        cityList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      cityList.refresh();
    }
    cityList.refresh();
    update();
  }

  onCountryChange() async {
    address.value.State = null;
    stateList.clear();
    address.value.District = null;
    districtList.clear();
    address.value.Taluka = null;
    talukaList.clear();
    address.value.City = null;
    cityList.clear();
    await getStateData(address.value.Country);
  }
  // #endregion

  saveOrderData() async {
    // if (shippingAddressTileController.isExpanded) {
    //   shippingAddressTileController.collapse();
    // }
    if (IsNullOrEmpty(order.value.EntityId)) {
      await redirectToCustomerTab();
      showToastMessage('Select Customer or Save Customer');
      return;
    }
    if (!await validateStatusWiseAssignee()) {
      return;
    }
    if (billingProductLists.isEmpty) {
      await redirectToBillingProduct();
      showToastMessage('Please Add a Product.');
      return;
    }

    KIsLoading.value = true;
    try {
      OrderDetailsInfo saveOrderObj = OrderDetailsInfo();
      // if (additionalFieldValueChanged) {
      //   await setProductRelatedData();
      // }
      int checkcompetitorNumber = 0;
      saveOrderObj.OrderData = order.value;
      saveOrderObj.OrderData!.TotalAmount = finalTotalCharge.toDouble();
      if (IsNullOrEmpty(KBasicInfoId.string)) {
        saveOrderObj.OrderData!.BranchId = KBranchId.toString();
        saveOrderObj.OrderData!.OrderType = kOrderType;
      }
      saveOrderObj.OrderData!.IsSubOrder = false;
      saveOrderObj.OrderAssignees ??= [];
      saveOrderObj.Role = await localStorage.getItem('userRole');
      for (var assinee in assignToList) {
        var item = OrderAssigneesModel();
        item.UserId = assinee;
        item.OrderId = KBasicInfoId.value;
        saveOrderObj.OrderAssignees!.add(item);
      }
      if (validateCompetitor != '' &&
          reasonLost.isTrue &&
          reasonDisqualified.isFalse &&
          !IsNullOrEmpty(order.value.Id)) {
        List<String> competitorList = validateCompetitor.split(',');
        var tempProductLineList = productLineList
            .where((p0) => p0.Id == order.value.ProductLineId)
            .toList();
        if (tempProductLineList.isNotEmpty) {
          var productLine = tempProductLineList.first;
          for (var element in competitorList) {
            var x = element.split('-');
            if (x.isNotEmpty &&
                x[0].replaceAll(' ', '').toLowerCase() ==
                    ((productLine.Name ?? '')
                        .replaceAll(' ', '')
                        .toLowerCase())) {
              checkcompetitorNumber =
                  int.tryParse(x.length > 1 ? x[1] : '0') ?? 0;
            }
          }
        }
        if (checkcompetitorNumber != 0) {
          var response = await APIRepository().GetDetailsByTwoParam(
              'Lead', 'CheckCompetitor', order.value.Id, checkcompetitorNumber);
          if (response == false) {
            showToastMessage(
                'Please add atleast $checkcompetitorNumber competitor.');
            KIsLoading.value = false;
            update();
            return;
          }
        }
      }
      bool rateZeroFlag = false;
      saveOrderObj.BillingProduct = convertBillingProductModel();
      if (saveOrderObj.BillingProduct!.isNotEmpty && !allowZeroRateInProducts) {
        for (var item in saveOrderObj.BillingProduct!) {
          if (item.ClientRate == 0) {
            rateZeroFlag = true;
          }
        }
      }
      if (rateZeroFlag) {
        KIsLoading.value = false;
        showToastMessage('Product Rate Should not be Zero.');
        return;
      }

      var response = await appService.SaveData(
          'Order', 'SaveOrderData', saveOrderObj.toJson());
      if (response != null && response is Map) {
        KBasicInfoId.value = response['OrderId'];
        showCustomerSaveButton.value = false;
        await saveAdditionalFields(() {});
        await saveShippingAddress();
        await saveExtraCharges();

        if (convertFromOrderType == 'Task') {
          Get.back();
        }
        Future.delayed(const Duration(milliseconds: 100), () {
          showToastMessage('saveSuccessfully'.tr, Type: 1);
        });
        if (convertFromOrderType != 'Task') {
          initLoading.value = true;
          await clearData();
          isProductCardExpanded.value = false;
          await initCall();
          initLoading.value = false;
        }
      }
    } catch (e) {
      showToastMessage(Type: 2, 'Error While Saving Data');
      InsertLog(e);
    }
    KIsLoading.value = false;
  }

  List<BillingProductModel> convertBillingProductModel() {
    List<BillingProductModel> listItem = [];

    var CGSTPercent = 0.0;
    var SGSTPercent = 0.0;
    var CGSTAmount = 0.0;
    var SGSTAmount = 0.0;
    for (var copyitem in billingProductLists) {
      var item = BillingProductModel();
      if (!IsNullOrEmpty(copyitem.ProductId)) {
        if (selIsBillCom) {
          CGSTPercent = ((copyitem.GST ?? 0) / 2);
          SGSTPercent = ((copyitem.GST ?? 0) / 2);
          CGSTAmount = ((copyitem.GSTAmount ?? 0) / 2).toPrecision(2);
          SGSTAmount = ((copyitem.GSTAmount ?? 0) / 2).toPrecision(2);
        }
      }

      item.Id = copyitem.BillingProductId;
      item.ReferenceId = KBasicInfoId.string;
      item.ProductId = copyitem.ProductId;
      item.ProductVariantId = copyitem.ProductVariantId;
      item.UnitConversionId = copyitem.UnitConversionId;
      item.Name = copyitem.Name;
      item.ItemDescription = copyitem.ItemDescription;
      item.NoOfUnit = copyitem.Quantity;
      item.ClientRate = copyitem.Rate;
      item.GSTAmount = copyitem.GSTAmount;
      item.GST = copyitem.GST;
      if (copyitem.objOrderTaxComponent != null) {
        item.OrderTaxComponent = List<OrderTaxComponentModel>.from(copyitem
            .objOrderTaxComponent!
            .map((x) => OrderTaxComponentModel.fromJson(x.toJson())));
      }
      item.CGSTPercent = CGSTPercent;
      item.SGSTPercent = SGSTPercent;
      item.CGSTAmount = CGSTAmount;
      item.SGSTAmount = SGSTAmount;
      item.DiscountType = copyitem.DiscountType;
      item.DiscountAmount = copyitem.DiscountAmount;
      item.TotalAmount = copyitem.TotalAmt;
      item.ItemTotal = billingProductLists.length.toDouble();
      item.ItemHSNCode = copyitem.ItemHSNCode;
      item.IsExcludeTax = copyitem.IsExcludeTax;
      item.TaxHeader = copyitem.GSTString;
      item.InventoryId = copyitem.InventoryId;
      item.AccountId = copyitem.AccountId;
      item.ProductUOMId = copyitem.ProductUOMId;
      item.UnitConversionQty = copyitem.UnitConversionQty;
      item.ConvertedQty = copyitem.ConvertedQty;
      item.ConvertedUOMId = copyitem.ProductUOMId;
      item.MNRERate = copyitem.MNRERate;
      listItem.add(item);
    }
    return listItem;
  }

// #region Customer's Location related methods
  getCustomerCountryData() async {
    customerCountryList.clear();
    APIRepository appService = APIRepository();
    var response =
        await appService.GetDetailsWithoutId('Lookup', 'GetCountryData');

    if (response != null) {
      customerCountryList.value = List<CountryViewModel>.from(
          response.map((x) => CountryViewModel.fromJson(x)));
    }
    customer.value.Country = await localStorage.getItem('LocalCountry');
    customerCountryList.refresh();
    if (!IsNullOrEmpty(customer.value.Country)) {
      await getCustomerStateData(customer.value.Country);
    }
    customer.refresh();
    update();
  }

  getCustomerStateData(countryId) async {
    if (!IsNullOrEmpty(countryId)) {
      APIRepository appService = APIRepository();
      var response =
          await appService.GetDetailsById('Lookup', 'GetStateData', countryId);

      if (response != null) {
        customerStateList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (!IsNullOrEmpty(customer.value.State)) {
        if (!IsNullOrEmpty(customer.value.District)) {
          await getCustomerCityData(customer.value.District);
        } else {
          await getCustomerCityData(customer.value.State);
        }
        if (!kHideDistrict) {
          await getCustomerDistrictData(customer.value.State);
        }
      }
    }
    customerStateList.refresh();
    update();
  }

  getCustomerDistrictData(stateId) async {
    if (!IsNullOrEmpty(stateId)) {
      customerDistrictList.clear();
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsById(
          'Lookup', 'GetDistrictData', '$stateId');

      if (response != null) {
        customerDistrictList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (!IsNullOrEmpty(customer.value.District)) {
        await getCustomerTalukaData(customer.value.District);
      }
    }
    customerDistrictList.refresh();
    update();
  }

  getCustomerTalukaData(districtId) async {
    if (!IsNullOrEmpty(districtId)) {
      customerTalukaList.clear();
      APIRepository appService = APIRepository();
      var response = await appService.GetDetailsById(
          'Lookup', 'GetTalukaData', '$districtId');

      if (response != null) {
        customerTalukaList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (!IsNullOrEmpty(customer.value.Taluka)) {
        await getCustomerCityData(customer.value.Taluka);
      }
    }
    customerTalukaList.refresh();
    update();
  }

  getCustomerCityData(talukaId) async {
    if (!IsNullOrEmpty(talukaId)) {
      customerCityList.clear();
      APIRepository appService = APIRepository();
      var response =
          await appService.GetDetailsById('Lookup', 'GetCityData', talukaId);

      if (response != null) {
        customerCityList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      customerCityList.refresh();
    }
    customerCityList.refresh();
    update();
  }

  onCustomerCountryChange() async {
    customer.value.State = null;
    customerStateList.clear();
    customer.value.District = null;
    customerDistrictList.clear();
    customer.value.Taluka = null;
    customerTalukaList.clear();
    customer.value.City = null;
    customerCityList.clear();
    await getCustomerStateData(customer.value.Country);
  }

// #endregion

  getTerritoryIdByLocation({String? stateId, String? cityId}) async {
    if (stateId != null) {
      var response = await appService.GetDetailsByTwoParam(
          'Territory', 'getTerritoryIdByLocation', stateId, cityId);
      if (response != null) {
        if (response != '00000000-0000-0000-0000-000000000000') {
          order.value.TerritoryId = response;
          await getUserList(territoryId: order.value.TerritoryId);
          order.refresh();
        }
      }
    }
  }

  showBusinessPopup(String? search, String? plId) async {
    if (search.isEmpty) {
      showToastMessage('Please Enter Business Name!');
      return;
    }
    isCustomerLoading.value = true;
    initLoading.value = true;
    var result = await Get.to(
      () => const CustomerPopUpPage(),
      arguments: {'search': search, 'productLineId': plId},
    );
    KIsLoading.value = true;
    if (result != null) {
      CsvLead item = CsvLead.fromJson(result);
      customer.value = entity.fromJson(result);
      customer.value.EntityName = item.CustomerName ?? '';
      order.value.EntityId = item.Id ?? '';
      customer.value.City = item.CityId ?? '';
      customer.value.District = item.DistrictId ?? '';
      customer.value.Taluka = item.TalukaId ?? '';
      customer.value.Country = item.CountryId ?? '';
      customer.value.State = item.StateId ?? '';
      getCustomerStateData(item.CountryId);
      kProductline = item.ProductLineId ?? '';
      order.value.ProductLineId = item.ProductLineId ?? '';
      order.value.CategoryId = item.CustomerCategoryId ?? '';
      order.value.SubCategoryId = item.CustomerSubCategoryId ?? '';
      checkHasProduct(order.value.ProductLineId, true);
      if (isTerritoryReadOnly.isTrue && isTerritoryExist.isTrue) {
        getTerritoryIdByLocation(
            stateId: customer.value.State, cityId: customer.value.City);
      }
      showCustomerSaveButton.value = false;
      showBasicSaveButton.value = true;
      showCustomerSaveButton.refresh();
      showBasicSaveButton.refresh();
    }
    initLoading.value = false;

    customer.refresh();
    order.refresh();
    isCustomerLoading.value = false;
    KIsLoading.value = false;
    update();
  }

  Future<bool> onShippingAddressSwitchChanged(bool isShippingAddress) async {
    KIsLoading.value = true;
    isSALoading.value = true;
    update();
    try {
      if (isShippingAddress) {
        if (order.value.EntityId.isEmpty) {
          return false;
        }
        var response = await appService.GetDetailsWithoutId(
            'Order', 'GetEntityById/?EntityId=${order.value.EntityId ?? ""}');
        if (response != null) {
          var tempCustomer = entity.fromJson(response);
          address.value.AddressLine1 = tempCustomer.Address1;
          address.value.AddressLine2 = tempCustomer.Address2;
          address.value.State = tempCustomer.State;
          address.value.Country = tempCustomer.Country;
          address.value.District = tempCustomer.District;
          address.value.Taluka = tempCustomer.Taluka;
          address.value.City = tempCustomer.City;
          address.value.ZipCode = tempCustomer.Zipcode;
          address.value.GSTNumber = tempCustomer.TaxNo;
          address.value.ContactNo = tempCustomer.ContactNo;
          address.value.ConsigneeName = tempCustomer.EntityName;
        }
      } else {
        if (order.value.EntityId.isEmpty) {
          return true;
        }
        address.value = ShippingAddressModel();
      }
      await getCountryData();
    } catch (ex) {
      InsertLog(ex);
    } finally {
      address.refresh();
      update();
      isSALoading.value = false;
      KIsLoading.value = false;
    }
    return true;
  }

  saveCustomer() async {
    KIsLoading.value = true;
    try {
      // EntityProductLines prod = EntityProductLines();
      // prod.EntityId = customer.value.Id;
      // prod.ProductLineId = order.value.ProductLineId;
      // if (!IsNullOrEmpty(order.value.ProductLineId) &&
      //     IsNullOrEmpty(customer.value.Id, checkGuidEmpty: true)) {
      //   customer.value.ProductLines ??= [];
      //   customer.value.ProductLines?.add(prod);
      // }

      var Data1 = {
        'Id': customer.value.Id,
        'EntityName': customer.value.EntityName,
        'ContactName': customer.value.ContactName,
        'ContactNo': customer.value.ContactNo,
        'EmailId': customer.value.EmailId,
        'BranchId': customer.value.BranchId ?? KBranchId,
        'EntityType': customer.value.EntityType ?? 'Customer',
        'Country': IsNullOrEmpty(customer.value.Country)
            ? null
            : customer.value.Country,
        'State':
            IsNullOrEmpty(customer.value.State) ? null : customer.value.State,
        'District': IsNullOrEmpty(customer.value.District)
            ? null
            : customer.value.District,
        'Taluka':
            IsNullOrEmpty(customer.value.Taluka) ? null : customer.value.Taluka,
        'City': IsNullOrEmpty(customer.value.City) ? null : customer.value.City,
        'Address1': customer.value.Address1,
        'Address2': customer.value.Address2,
        'Zipcode': customer.value.Zipcode,
        'RegistrationNo': customer.value.RegistrationNo,
        'TaxNo': customer.value.TaxNo,
        'CustomerType': customer.value.CustomerType ?? 'Prospect',
        'CustomerCategoryId': customer.value.CustomerCategoryId,
        'CustomerSubCategoryId': customer.value.CustomerSubCategoryId,
        'ProductLines': customer.value.ProductLines,
        'ParentId': customer.value.ParentId,
        'AlternateNo': customer.value.AlternateNo,
        'Salutation': customer.value.Salutation,
        'IsAutogenerateCode': true,
      };

      var response = await appService.SaveData(
          'Entity', 'SaveEntityDataforMobileAPP', Data1);
      if (response != null && response is String) {
        customer.value.Id = response;
        order.value.EntityId = response;
      }
      KIsLoading.value = false;
      customerTileController.collapse();
      await Future.delayed(const Duration(milliseconds: 300));
      singleChildScrollController.highlight(2);
      if (!basicInfoTileController.isExpanded) {
        basicInfoTileController.expand();
      }
      showToastMessage('Customer Saved Successfully', Type: 1);
    } catch (e) {
      showToastMessage('Error While Saving Data');
      InsertLog(e);
    }
  }

  onCompetitorTap(CompetitorDataListModel? competitor) async {
    var map = {
      'CompetitorId': competitor == null ? '' : competitor.Id,
      'ReferenceId': order.value.Id ?? '',
      'ProductLineId': order.value.ProductLineId ?? ''
    };
    await Get.to(() => const AddCompetitorPage(), arguments: map);
    await getCompetetiorList(callBack: (value) {
      competitorList.clear();
      competitorList.addAll(value);
      competitorList.refresh();
    });
  }

  getCompetetiorList({Function? callBack}) async {
    try {
      KIsLoading.value = true;
      showCompLoading.value = true;
      update();
      var searchCompetitor = CompetitorSearch();
      searchCompetitor.start = 0;
      searchCompetitor.length = 100;

      searchCompetitor.ReferenceId = KBasicInfoId.value;

      var response = await APIRepository()
          .SaveData('Lead', 'GetCompetitorList', searchCompetitor.toJson());
      var addList = List<CompetitorDataListModel>.from(
          response['data'].map((x) => CompetitorDataListModel.fromJson(x)));
      if (callBack != null) {
        callBack(addList);
      } else {
        competitorList.value = addList;
      }
      showCompLoading.value = false;
      competitorList.refresh();
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
    }
  }

  deleteProduct(index) async {
    try {
      KIsLoading.value = true;
      // showProdLoading.value = true;
      billingProductLists.removeAt(index);
      billingProductLists.refresh();
      await finalAmount();
      // showProdLoading.value = false;
      KIsLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  setCustomerDetails(OrderListModel OrderList,
      {String entityType = 'Customer'}) async {
    customer.value.Address1 =
        OrderList.Address1Name ?? OrderList.Address1 ?? '';
    customer.value.Address2 =
        OrderList.Address2Name ?? OrderList.Address2 ?? '';
    customer.value.Id = OrderList.EntityId;
    order.value.EntityId = OrderList.EntityId;
    customer.value.EntityName = OrderList.EntityName ?? '';
    customer.value.ContactName = OrderList.ContactName ?? '';
    customer.value.ContactNo = OrderList.ContactNo ?? '';
    customer.value.RegistrationNo = OrderList.RegistrationNo ?? '';
    customer.value.Zipcode = OrderList.Zipcode ?? '';
    customer.value.TaxNo = OrderList.TaxNo ?? '';
    customer.value.EmailId = OrderList.EmailId ?? '';
    customer.value.EntityType = entityType;

    customer.value.Country = OrderList.Country;
    if (IsNullOrEmpty(customer.value.Country)) {
      customer.value.Country = await localStorage.getItem('LocalCountry');
    }
    customer.value.State = OrderList.State ?? OrderList.StateId;
    customer.value.City = OrderList.City ?? OrderList.CityId;
    customer.value.District = OrderList.District ?? OrderList.DistrictId;
    customer.value.Taluka = OrderList.Taluka ?? OrderList.TalukaId;
    customer.value.BranchId = KBranchId;
    customer.value.CustomerCategoryId = OrderList.CategoryId;
    customer.value.CustomerSubCategoryId = OrderList.SubCategoryId;
    customer.value.CustomerType =
        kOrderType != 'Quotation' ? 'Customer' : 'Prospect';
    customer.value.FullAddress = (OrderList.FullAddress ?? '').trim();
    await getCustomerStateData(customer.value.Country);
  }

// #region Product Card related Things

  getTaxListData() async {
    try {
      var reponse = await appService.GetDetailsByTwoParam('TaxMaster',
          'GetTaxListForOrder', order.value.Id, order.value.BillingCompanyId);
      if (reponse != null) {
        taxListForOrder = List<TaxComponentView>.from(
            reponse.map((x) => TaxComponentView.fromJson(x)));
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  countAmount(
    int index, {
    bool calculateFinalAmount = false,
    bool isEdit = false,
  }) async {
    try {
      billingProductLists[index].Rate ??= 0;

      // if (order.value.CurrencyName == 'ALL' || order.value.CurrencyName == 'BGN') {
      //     var Amount = billingProductLists[index].Rate.toString().replaceAll(/,/g, '.');
      //     Amount = Amount.replace(/ /g, '');
      //     Amount = Amount.replace(/\s/g, '');
      //     billingProductLists[index].Rate = parseFloat(parseFloat(Amount).toPrecision(decimalPoint));
      // }
      // else {
      //     billingProductLists[index].Rate = parseFloat(parseFloat(billingProductLists[index].Rate.toString().replace(/,/g, '')).toPrecision(decimalPoint));
      //     var billingProductLists[index] = billingProductLists[index];
      // }

      double? Price = 0.00;
      if (billingProductLists[index].Rate != null) {
        // Price = parseFloat(billingProductLists[index].Rate.toString().replace(/,/g, ''));
        Price = billingProductLists[index].Rate;
      }

      billingProductLists[index].DiscountPrice = 0;
      billingProductLists[index].UOMDecimalPoint ??= qtyDecimalPoint;
      int kUOMDecimalPoint = billingProductLists[index].UOMDecimalPoint ?? 2;
      num QuantityDecimalPoint = (billingProductLists[index].Quantity ?? 0.00)
          .toPrecision(kUOMDecimalPoint);
      billingProductLists[index].TaxableAmount =
          ((Price ?? 0.00) * QuantityDecimalPoint);

      if ((billingProductLists[index].DiscountAmount ?? 0.00) > 0) {
        if (!isDiscountApply) {
          billingProductLists[index].DiscountAmount = 0;
          var discount = ((Price ?? 0.00) * QuantityDecimalPoint) -
              (billingProductLists[index].DiscountAmount ?? 0.00);
          billingProductLists[index].DiscountPrice = discount;
        } else {
          if (billingProductLists[index].DiscountType == null) {
            billingProductLists[index].DiscountAmount = 0;
            var discount = ((Price ?? 0.00) * QuantityDecimalPoint) -
                (billingProductLists[index].DiscountAmount ?? 0.00);
            billingProductLists[index].DiscountPrice = discount;
          } else if (billingProductLists[index].DiscountType == 1) {
            if ((billingProductLists[index].DiscountAmount ?? 0.00) >
                (Price ?? 0.00) * QuantityDecimalPoint) {
              showToastMessage(
                  "You can't enter Discount Price more than Rate !!",
                  Type: 4);
            } else {
              var discount = ((Price ?? 0.00) * QuantityDecimalPoint) -
                  (billingProductLists[index].DiscountAmount ?? 0.00);
              billingProductLists[index].DiscountPrice = discount;
            }
          } else {
            if (billingProductLists[index].DiscountAmount != null) {
              if ((billingProductLists[index].DiscountAmount ?? 0.00) <=
                  (100)) {
                billingProductLists[index].TaxableAmount =
                    ((Price ?? 0.00) * QuantityDecimalPoint);
                if ((billingProductLists[index].DiscountAmount ?? 0.00) >= 0) {
                  // var discount = ((Price ?? 0.00) * QuantityDecimalPoint);
                  var da = ((billingProductLists[index].TaxableAmount ?? 0.00) *
                          (billingProductLists[index].DiscountAmount ?? 0.00)) /
                      100;
                  billingProductLists[index].DiscountPrice =
                      (billingProductLists[index].TaxableAmount ?? 0.00) - da;
                }
              } else {
                showToastMessage(
                    "You can't enter Discount percentage more than 100 !!",
                    Type: 4);
              }
            }
          }
        }
      } else {
        billingProductLists[index].DiscountPrice =
            ((Price ?? 0.00) * QuantityDecimalPoint);
      }

      // if (billingProductLists[index].IsExcludeTax==true && isTaxExcluded == 'true') {
      //     var extracharges = $filter('filter')(order.valueExtraCharges, { ProductId: billingProductLists[index].ProductId }, true);
      //     var SubSidy = 0;
      //     if (extracharges.length > 0) {
      //         for (var i = 0; i < extracharges.length; i++) {
      //             var index = order.valueExtraCharges.findIndex(record => record.ExtraChargeId === extracharges[i].ExtraChargeId);
      //             var amount = CalculateIsExcludeExtracharge(index);
      //             SubSidy = SubSidy + parseFloat(amount);
      //         }
      //     }
      //     var nettotal = (billingProductLists[index].DiscountPrice - SubSidy);
      //     billingProductLists[index].DiscountPrice = parseFloat((nettotal / 1.089).toPrecision(decimalPoint));
      // }

      if (billingProductLists[index].GST != null && selIsBillCom) {
        billingProductLists[index].ActualPrice =
            billingProductLists[index].DiscountPrice;
        if (isEdit == true) {
          var taxDataList = taxListForOrder
              .where((x) =>
                  x.BillingOrderId == null &&
                  x.TaxName == billingProductLists[index].GSTString)
              .toList();
          if (taxDataList.isNotEmpty) {
            num totalPrice = 0;
            billingProductLists[index].objOrderTaxComponent = taxDataList;
            for (var value in taxDataList) {
              var actualPrice = billingProductLists[index].ActualPrice ?? 0.00;
              num tempPrice = 0.00;
              tempPrice =
                  (actualPrice * (value.AmountPercentage ?? 0.00)) / 100;
              tempPrice = (tempPrice * (value.TaxPercentage ?? 0.00)) / 100;
              totalPrice = totalPrice + tempPrice;
            }
            billingProductLists[index].GSTAmount = totalPrice.toDouble();
            billingProductLists[index].TotalAmt =
                (billingProductLists[index].ActualPrice ?? 0) +
                    (billingProductLists[index].GSTAmount ?? 0);
            billingProductLists[index].TotalAmt =
                (billingProductLists[index].TotalAmt ?? 0)
                    .toPrecision(decimalPoint);
            billingProductLists[index].GSTAmount =
                (billingProductLists[index].GSTAmount ?? 0)
                    .toPrecision(decimalPoint);
            await calculateRateWithTax(index);
          }
        } else {
          num totalPrice = 0;
          for (TaxComponentView value1
              in billingProductLists[index].objOrderTaxComponent ?? []) {
            num actualPrice = billingProductLists[index].ActualPrice ?? 0;
            num tempPrice = 0;
            tempPrice = (actualPrice * (value1.AmountPercentage ?? 0)) / 100;
            tempPrice = (tempPrice * (value1.TaxPercentage ?? 0)) / 100;
            totalPrice = totalPrice + tempPrice;
          }

          billingProductLists[index].GSTAmount = totalPrice.toDouble();
          billingProductLists[index].TotalAmount =
              ((billingProductLists[index].ActualPrice ?? 0) +
                  (billingProductLists[index].GSTAmount ?? 0));
          billingProductLists[index].ActualPrice =
              (((billingProductLists[index].Rate ?? 0) *
                      (billingProductLists[index].Quantity ?? 0))
                  .toPrecision(decimalPoint));
          billingProductLists[index].GSTAmount =
              (billingProductLists[index].GSTAmount ?? 0)
                  .toPrecision(decimalPoint);
          billingProductLists[index].TotalAmt =
              (billingProductLists[index].TotalAmount ?? 0)
                  .toPrecision(decimalPoint);
          await calculateRateWithTax(index);
          // if (IsFinalAmount) {
          //   FinalAmount();
          // }
        }
      } else {
        billingProductLists[index].GSTAmount = 0;
        if (billingProductLists[index].DiscountPrice != null) {
          billingProductLists[index].ActualPrice =
              billingProductLists[index].DiscountPrice;
        } else {
          billingProductLists[index].ActualPrice = 0;
        }
        billingProductLists[index].objOrderTaxComponent = [];
        billingProductLists[index].TotalAmt =
            (billingProductLists[index].ActualPrice ?? 0) +
                (billingProductLists[index].GSTAmount ?? 0);
        billingProductLists[index].TotalAmt =
            (billingProductLists[index].TotalAmt ?? 0)
                .toPrecision(decimalPoint);
        await calculateRateWithTax(index);
      }
      if (calculateFinalAmount) {
        await finalAmount();
      }
    } catch (e) {
      InsertLog(e);
    }
    update();
    billingProductLists.refresh();
  }

  calculateRateWithTax(index) {
    num DiscountPrice = 0;

    num DiscountAmount = (billingProductLists[index].DiscountAmount ?? 0);
    num Price = (billingProductLists[index].Rate ?? 0);
    if ((DiscountAmount) > 0) {
      if (!isDiscountApply) {
        num discount = (Price) - (DiscountAmount);
        DiscountPrice = discount;
      } else {
        if (billingProductLists[index].DiscountType == null) {
          DiscountAmount = 0;
          num discount = (Price) - (DiscountAmount);
          DiscountPrice = discount;
        } else if (billingProductLists[index].DiscountType == 1) {
          num discount = (Price) - (DiscountAmount);
          DiscountPrice = discount;
        } else {
          if ((DiscountAmount) >= (0)) {
            // var discount = Price;
            var da = (Price * DiscountAmount) / 100;
            DiscountPrice = Price - da;
          }
        }
      }
    } else {
      DiscountPrice = (Price);
    }
    num GSTAmount = 0;
    num TotalAmount = 0;

    if (billingProductLists[index].GST != null && selIsBillCom) {
      num TotalPrice = 0;
      for (TaxComponentView value1
          in billingProductLists[index].objOrderTaxComponent ?? []) {
        num ActualPrice = DiscountPrice;
        num tempPrice = 0;
        tempPrice = (ActualPrice * (value1.AmountPercentage ?? 0)) / 100;
        tempPrice = (tempPrice * (value1.TaxPercentage ?? 0)) / 100;
        TotalPrice = TotalPrice + tempPrice;
      }
      GSTAmount = TotalPrice;
      TotalAmount = (DiscountPrice + GSTAmount);
      billingProductLists[index].RateWithTax = TotalAmount.toDouble();
    } else {
      GSTAmount = 0;
      TotalAmount = DiscountPrice + GSTAmount;
      billingProductLists[index].RateWithTax = TotalAmount.toDouble();
    }
  }

  String updateProductName = '';
  showProductNamePopup(int index) async {
    var jsonValue = await Get.to(() => const SearchProductPopUp(), arguments: {
      'ProductLineId': kProductline,
      'ProductName': billingProductLists[index].Name
    });

    if (jsonValue != null) {
      KIsLoading.value = true;
      showProdPopupLoading.value = true;
      try {
        var returnedValues = ProductList.fromJson(jsonValue);

        billingProductLists[index].Name = returnedValues.Name;
        updateProductName = returnedValues.Name.value;
        // billingProduct.value.ProductCategoryId = returnedValues.ProductCategoryId;
        billingProductLists[index].ProductId = returnedValues.Id;
        billingProductLists[index].ProductCategoryId =
            returnedValues.ProductCategoryId;
        billingProductLists[index].ProductVariantId =
            returnedValues.ProductVariantId;
        // billingProduct.value.NoOfUnit = 1.00;
        billingProductLists[index].Quantity = 1.00;
        billingProductLists[index].NoOfUnit = 1.00;
        billingProductLists[index].Rate = returnedValues.ProductRate;
        billingProductLists[index].ItemDescription = returnedValues.Description;
        billingProductLists[index].UnitConversionId =
            returnedValues.UnitConversionId;
        returnedValues.UnitOfMeasurementString;
        billingProductLists[index].ItemHSNCode = returnedValues.HSNCode;
        billingProductLists[index].HSNCode = returnedValues.HSNCode;
        billingProductLists[index].Tax = returnedValues.TaxPercentage;
        billingProductLists[index].GSTString = returnedValues.TaxPercentage;
        billingProductLists[index].GST =
            getDecimalFromPercentage(returnedValues.TaxPercentage);
        await getApplicableUomByProductId(billingProductLists[index].ProductId);
        checkExtraCharges(order.value.ProductLineId, KBasicInfoId.isEmpty);
        await getMasterPrice(index, callback: () async {
          await countAmount(index, isEdit: true);
        });
      } catch (e) {
        InsertLog(e);
      }
      showProdPopupLoading.value = false;
      KIsLoading.value = false;
      billingProductLists.refresh();
    }

    update();
  }

  getMasterPrice(index, {Function? callback}) async {
    try {
      var obj = {
        'ProductCategoryId': billingProductLists[index].ProductCategoryId,
        'ProductId': billingProductLists[index].ProductId,
        'ProductVariantId': billingProductLists[index].ProductVariantId,
        'Qty': billingProductLists[index].Quantity,
        'OrderDate': order.value.OrderDate.toString(),
        'ReferenceId': order.value.Id,
        'IsPriceFor': 1,
      };

      var response =
          await appService.SaveData('Costing', 'GetApplyMasterPriceQty', obj);
      if (response != null) {
        var p1 = PriceApply.fromJson(response);
        if (kOrderType != 'PurchaseOrder' && kOrderType != 'Bill') {
          if (p1.SellingPrice != null && p1.SellingPrice != 0) {
            billingProductLists[index].Rate = p1.SellingPrice;
            if (convertCurrencyRateFlg) {
              if (order.value.CurrencyConvertRate != null) {
                billingProductLists[index].Rate =
                    (billingProductLists[index].Rate ?? 0.00) /
                        (order.value.CurrencyConvertRate ?? 1);
              }
            }
          }
        } else {
          if (p1.SellingPrice != null) {
            billingProductLists[index].Rate = p1.PurchasePrice;
            if (convertCurrencyRateFlg) {
              if (order.value.CurrencyConvertRate != null) {
                billingProductLists[index].Rate =
                    (billingProductLists[index].Rate ?? 0.00) /
                        (order.value.CurrencyConvertRate ?? 1);
              }
            }
          }
        }

        if (p1.MNRERate != null) {
          billingProductLists[index].MNRERate = p1.MNRERate;
        }
      }

      if (!kAllowedMasterPriceModules.contains(kOrderType.toLowerCase())) {
        if (callback != null) {
          await callback();
        }
        return;
      } else {
        await getUpdatedAllBillingPrice(index, callback: callback);
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getApplicableUomByProductId(productId) async {
    try {
      if (!IsNullOrEmpty(productId)) {
        var reponse = await appService.GetDetailsWithoutId(
            'Product', 'GetApplicableUomByProductId?ProductId=' + productId);

        if (reponse != null) {
          listOfUOM.value = List<ApplicableUom>.from(
              reponse.map((x) => ApplicableUom.fromJson(x)));
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    listOfUOM.refresh();
  }

  getUpdatedAllBillingPrice(int index, {Function? callback}) async {
    List<BillingProductListModel> list = [];
    list.add(billingProductLists[index]);
    var data = {
      'CustomerId': order.value.EntityId,
      'billingProducts': list.toString(),
    };
    var response = await appService.SaveData(
        'MasterPrice', 'GetRateByCustomerIdAndVariant', data);
    if (response != null) {
      var billingList = List<BillingProductListModel>.from(
          response.map((x) => BillingProductListModel.fromJson(x)));
      if (billingList.isNotEmpty) {
        var responseIndex = billingList.indexWhere((x) =>
            x.Quantity == billingProductLists[index].Quantity &&
            x.ProductVariantId == billingProductLists[index].ProductVariantId);
        if (billingList[responseIndex].ProductRate != null) {
          billingProductLists[index].Rate =
              billingList[responseIndex].ProductRate;
        }
      }
    }
    if (callback != null) {
      callback();
    }
  }

  onQtyChagneDecimalPoint(int index) async {
    await getMasterPrice(index, callback: () async {
      await countAmount(index);
    });

    billingProductLists.refresh();
    KIsLoading.value = false;
    update();
  }

  rateChangeDecimalPoint(int index) async {
    KIsLoading.value = true;
    await countAmount(index);
    KIsLoading.value = false;
    update();
  }

  discountTaxChange(int index) async {
    KIsLoading.value = true;
    // if (isRateWithTax) {
    //   calculateRateWithoutTax(index, IsTax);
    // } else {
    update();
    await countAmount(index, isEdit: true);
    // }
    KIsLoading.value = false;
  }

  finalAmount() async {
    try {
      num GSTTotal = 0.0;
      num Sub = 0.0;

      for (BillingProductListModel value in billingProductLists) {
        value.DiscountPrice ??= 0;

        Sub = (Sub) + (value.DiscountPrice ?? 0);
        GSTTotal = (GSTTotal) + (value.GSTAmount ?? 0);
        value.DiscountPrice =
            (value.DiscountPrice ?? 0).toPrecision(decimalPoint);
        value.GSTAmount = (value.GSTAmount ?? 0).toPrecision(decimalPoint);
      }
      finalSubTotal.value = (Sub).toDouble().toPrecision(decimalPoint);
      finalTotalGST.value = (GSTTotal).toDouble().toPrecision(decimalPoint);
      showTDSAndTCS.value = !showTDSAndTCS.value;
      if (order.value.TDSAccountId != null) {
        if (editTDSAmount != true) {
          var objdata1 = orderTDSList.firstWhereOrNull(
              (element) => element.Id == order.value.TDSAccountId);

          if (objdata1 != null) {
            var objdata = (objdata1.Name ?? '').split('-')[2];
            var percentage = getDecimalFromPercentage(objdata);
            order.value.TDSAmount = ((finalSubTotal) * (percentage ?? 0)) / 100;
          }
        }
      } else {
        order.value.TDSAmount = 0;
      }
      order.value.TDSAmount ??= 0;
      if (order.value.TCSAccountId != null) {
        if (editTCSAmount != true) {
          var objdata1 = orderTCSList.firstWhereOrNull(
              (element) => element.Id == order.value.TCSAccountId);

          if (objdata1 != null) {
            var objdata = (objdata1.Name ?? '');
            var percentage = getDecimalFromPercentage(objdata);
            var taxableamt = ((finalSubTotal.value) + (finalTotalGST.value));
            order.value.TCSAmount = ((taxableamt) * (percentage ?? 0)) / 100;
            order.value.TCSAmount =
                ((order.value.TCSAmount ?? 0).toPrecision(decimalPoint));
          }
        }
      } else {
        order.value.TCSAmount = 0;
      }
      order.value.TCSAmount ??= 0;
      finalTotal.value = ((finalSubTotal.value + finalTotalGST.value) -
              (order.value.TDSAmount ?? 0) +
              (order.value.TCSAmount ?? 0))
          .toDouble()
          .toPrecision(decimalPoint);

      showTDSAndTCS.value = !showTDSAndTCS.value;
      if (order.value.IsAmountRoundOf == true) {
        finalTotal.value = finalTotal.value.round();
      }
      if (orderExtraCharges.isNotEmpty) {
        for (var value in orderExtraCharges) {
          await extraChargeAmountChange(
              value.ChargeAmount, orderExtraCharges.indexOf(value), null);
        }
      } else {
        finalTotalCharge.value = finalTotal.value + 0;
        order.value.TotalAmount = finalTotalCharge.toDouble();
      }
    } catch (e) {
      InsertLog(e);
    } finally {
      finalSubTotal.refresh();
      finalTotalGST.refresh();
      finalTotalCharge.refresh();
      finalTotal.refresh();
      order.refresh();
      showTDSAndTCS.refresh();
    }
  }

// #endregion

  setProductRelatedData(bool isEdit) async {
    showProdLoading.value = true;
    try {
      await getTaxListData();

      for (BillingProductListModel item in billingProductLists) {
        item.ConvertedQty = (item.ConvertedQty ?? 0.00)
            .toPrecision(item.ConvertedUOMDecimalPoint ?? 0);
        item.UnitConversionQty = (item.ConvertedQty ?? 0.00)
            .toPrecision(item.ConvertedUOMDecimalPoint ?? 0);
        item.Quantity =
            (item.NoOfUnit ?? 0).toPrecision(item.UOMDecimalPoint ?? 0);
        item.Quantity1 =
            (item.NoOfUnit1 ?? 0).toPrecision(item.UOMDecimalPoint ?? 0);
        item.PurchRate = (item.PurchRate ?? 0).toPrecision(qtyDecimalPoint);
        item.Rate = item.ClientRate;
        item.RateCopy = item.ClientRate;
        item.TaxableAmount = (item.Rate ?? 0) * (item.Quantity ?? 0);
        item.IsForProduction ??= false;
        item.DiscountType ??= 2;
        item.DiscountTypeCopy = item.DiscountType;
        item.GST = getDecimalFromPercentage(item.Tax);
        item.GSTString = item.Tax;
        item.BillingProductId = item.Id;
        item.UnitConversionIdCopy = item.UnitConversionId;
        item.objOrderTaxComponent = (orderTaxComponents)
            .where((element) => element.Id == item.Id)
            .toList();
        editedSubsidyValues = [];
        if (orderDetails.SubsidyValues != null &&
            orderDetails.SubsidyValues!.isNotEmpty) {
          for (var value in orderDetails.SubsidyValues ?? []) {
            if (value.Answer is num) {
              editedSubsidyValues.add(value.Answer ?? 0);
            }
          }
        }
        await countAmount(billingProductLists.indexOf(item),
            calculateFinalAmount: true, isEdit: isEdit);
        await setExtraChargeForMobile();
      }
    } catch (e) {
      InsertLog(e);
    }
    showProdLoading.value = false;
  }

  calculateTDSAmount(bool? amountChanged) async {
    KIsLoading.value = true;
    if (amountChanged == true) {
      editTDSAmount = true;
    } else {
      editTDSAmount = false;
    }
    await finalAmount();
    KIsLoading.value = false;
  }

  calculateTCSAmount(bool? amountChanged) async {
    KIsLoading.value = true;
    if (amountChanged == true) {
      editTCSAmount = true;
    } else {
      editTCSAmount = false;
    }
    await finalAmount();
    KIsLoading.value = false;
  }

  setExtraChargeForMobile() async {
    KIsLoading.value = true;

    for (ExtraChargeDataViewModel newObj in orderExtraCharges) {
      newObj.ShowEffect = '';
      if (newObj.Effect == 2) {
        var a = (newObj.ChargeAmount).toString();
        if (!a.contains('-')) {
          newObj.ChargeAmount = '-${newObj.ChargeAmount ?? ''}';
        }
        newObj.ShowEffect = '-';
      }
      var OrderTaxComponent = (orderDetails.OrderTaxComponents ?? [])
          .where((element) => element.Id == newObj.Id)
          .toList();
      newObj.OrderTaxComponents = OrderTaxComponent;
      newObj.ExtraChargeList = orderDetails.ExtrachargeList;
      if (OrderTaxComponent.isNotEmpty) {
        newObj.Tax = OrderTaxComponent.first.TaxName;
      } else {
        newObj.Tax = '';
      }
      await addTaxInExtraChargeList(newObj);
      await extraChargeAmountChange(
          newObj.ChargeAmount, orderExtraCharges.indexOf(newObj), null);
    }
    KIsLoading.value = false;
  }

  extraChargeAmountChange(String? Amount, int index, String? isEdit) async {
    try {
      if (Amount.isEmpty) {
        Amount = '0';
      }
      num Total = finalTotal.value;
      ExtraChargeDataViewModel extracharge = orderExtraCharges[index];
      var flg = false;
      if (extracharge.ProductId.hasValue) {
        Total = 0;
        flg = true;
        var productdata11 = billingProductLists
            .where((p0) => p0.ProductId == extracharge.ProductId)
            .toList();
        List<BillingProductListModel> objProductData = [];
        var deductionType = 'Fixed';
        if (orderDetails.ExtrachargeList.isNotEmpty) {
          var dataextracharges = orderDetails.ExtrachargeList!
              .firstWhereOrNull((s) => s.Id == extracharge.ExtraChargeId);
          if (dataextracharges != null) {
            deductionType = dataextracharges.DeductionType.value;
          }
        }
        if (kOrderType == 'Invoice' &&
            order.value.IsSplitProduct.value &&
            billingProductLists.length > 1) {
          // this code isnt developed as it isnt needed in Mobile app as Invoice inst available in mobile
        } else {
          objProductData = List<BillingProductListModel>.from(productdata11
              .map((x) => BillingProductListModel.fromJson(x.toJson())));
        }

        for (BillingProductListModel value in objProductData) {
          int key = objProductData.indexOf(value);
          if (value.IsExcludeTax == true) {
            orderExtraCharges[index].NotCalculatecharge = true;
          }
          List<AdditionalFieldAnswer> subsidyList = await getsubsidyFieldList();
          var TempArray = <num>[];

          for (var x in subsidyList) {
            if (!IsNullOrEmpty(x.Answer)) {
              TempArray.add(num.tryParse(x.Answer ?? '0') ?? 0.00);
            }
          }

          if (TempArray.isEmpty && editedSubsidyValues.isNotEmpty) {
            TempArray = editedSubsidyValues;
          }

          if (kSubsidyExtensionValue == '') {
            kSubsidyExtension = false;
            TempArray.add((value.Quantity ?? 0.00));
          } else {
            kSubsidyExtension = true;
            // TempArray.add((value.Quantity ?? 0.0) +
            //     (double.tryParse(SubsidyExtensionValue.toString()) ??
            //         0.00));
            TempArray.add((value.Quantity ?? 0.0));
          }

          if (TempArray.isNotEmpty) {
            value.Quantity =
                TempArray.reduce((curr, next) => (curr < next) ? curr : next)
                    .toDouble();
          }
          if (kSubsidyExtension == true) {
            value.Quantity = (value.Quantity ?? 0.0) +
                (double.tryParse(kSubsidyExtensionValue.toString()) ?? 0.00);
          }

          if ((value.Quantity ?? 0).ceil() >= (extracharge.FromQty ?? 0.00)) {
            var pendqty =
                ((value.Quantity ?? 0) - ((extracharge.FromQty ?? 0) - 1));
            //  NEW LOGIC
            if (extracharge.FromQty == 0) {
              pendqty = (parseFloat(value.Quantity));
            }

            if ((pendqty) <= (extracharge.ToQty ?? 0)) {
              flg = false;

              // #region Government Rules wise Logic Add

              if (parseFloat(value.Quantity).isBetween(
                  extracharge.FromQty.value, extracharge.ToQty.value)) {
                value.Quantity =
                    parseFloat(value.Quantity) - parseInt(extracharge.FromQty);
              } else {
                if (parseFloat(value.Quantity) >= extracharge.FromQty.value &&
                    parseFloat(value.Quantity) >= extracharge.ToQty.value) {
                  value.Quantity = parseInt((parseFloat(value.Quantity) -
                          parseFloat(extracharge.FromQty)))
                      .toDouble();
                }
              }
              // #endregion

              num tempSubsidy =
                  num.tryParse(kSubsidyExtensionValue.toString()) ?? 0.0;
              if (Amount.value.contains('%')) {
                if (kSubsidyExtension &&
                    !(tempSubsidy.isBetween(
                        extracharge.FromQty.value, extracharge.ToQty.value))) {
                  Total = Total +
                      tempCalculationForextraChrge(
                          value, key, value.IsExcludeTax);
                } else {
                  Total = Total +
                      tempCalculationForextraChrge(
                          value, key, value.IsExcludeTax);
                }
              } else {
                if (deductionType == 'Quantity' && Amount != '-') {
                  Amount =
                      (value.Quantity.value * Amount.toDouble()).toString();
                }
              }
            } else {
              flg = false;
              //NEW LOGIC
              value.Quantity = (parseFloat(extracharge.ToQty) -
                      parseFloat(extracharge.FromQty))
                  .round()
                  .toDouble();
              if (Amount.value.contains('%')) {
                num tempSubsidy =
                    num.tryParse(kSubsidyExtensionValue.toString()) ?? 0.0;
                if (kSubsidyExtension) {
                  if (!(tempSubsidy > (extracharge.FromQty ?? 0.00) &&
                      tempSubsidy < (extracharge.ToQty ?? 0.00))) {
                    Total = Total +
                        tempCalculationForextraChrge(
                            value, key, value.IsExcludeTax);
                  } else {
                    value.Quantity = ((extracharge.ToQty ?? 0) -
                            (num.tryParse(kSubsidyExtensionValue.toString()) ??
                                0))
                        .toDouble();
                    if (value.Quantity.value > 0) {
                      Total = (Total) +
                          tempCalculationForextraChrge(
                              value, key, value.IsExcludeTax);
                    }
                  }
                } else {
                  Total = Total +
                      tempCalculationForextraChrge(
                          value, key, value.IsExcludeTax);
                }
              } else {
                if (deductionType == 'Quantity' && Amount != '-') {
                  Amount =
                      (value.Quantity.value * Amount.toDouble()).toString();
                }
              }
            }
          }
        }
      } else if (extracharge.OnSubTotal == true) {
        Total = finalSubTotal.value;
      }

      var a = Amount;
      if (!IsNullOrEmpty(Amount)) {
        a = a.toString();
        var amt = 0.00;
        if (a.contains('%')) {
          ifPercentage = true;
          var percentage = a.split('%');
          var number = (percentage[0]).toString();
          if (number.contains('-')) {
            var c = number.split('-');
            int check = int.parse(c[1]);
            if (check <= 100) {
              var b = (Total * check) / 100;
              amt = b;
              if (orderExtraCharges[index].Effect == null ||
                  (!IsNullOrEmpty(orderExtraCharges[index].Name) &&
                      (orderExtraCharges[index].Name ?? '')
                          .toLowerCase()
                          .replaceAll(' ', '')
                          .contains('roundoff'))) {
                orderExtraCharges[index].Effect = 2;
              }
              orderExtraCharges[index].ShowEffect = '-';
            } else {
              showToastMessage("You can't Enter percentage more than 100 !!");
            }
          } else {
            var c = int.tryParse(number) ?? 0;
            if (c <= 100) {
              var b = ((Total * c) / 100);
              amt = b;
            } else {
              showToastMessage("You can't Enter percentage more than 100 !!");
            }
          }
        } else {
          var b = (Amount);
          if (a.contains('-')) {
            var c = a.split('-');
            if (!flg) {
              amt = double.tryParse(c[1]) ?? 0;
            }
            if (orderExtraCharges[index].Effect == null ||
                (!IsNullOrEmpty(orderExtraCharges[index].Name) &&
                    (orderExtraCharges[index].Name ?? '')
                        .toLowerCase()
                        .replaceAll(' ', '')
                        .contains('roundoff'))) {
              orderExtraCharges[index].Effect = 2;
            }
            orderExtraCharges[index].ShowEffect = '-';
          } else {
            if (!flg) {
              amt = double.tryParse(b ?? '0') ?? 0.0;
            }
            if (orderExtraCharges[index].Effect == null ||
                (!IsNullOrEmpty(orderExtraCharges[index].Name) &&
                    (orderExtraCharges[index].Name ?? '')
                        .toLowerCase()
                        .replaceAll(' ', '')
                        .contains('roundoff'))) {
              orderExtraCharges[index].Effect = 1;
            }
            orderExtraCharges[index].ShowEffect = '';
          }
        }
        var ChargePrice = 0.0;
        if (orderExtraCharges[index].IsCOCharge != true) {
          ChargePrice = amt;
        }
        String? referenceId;
        if (!IsNullOrEmpty(KBasicInfoId.string)) {
          referenceId = KBasicInfoId.string;
        }
        if (selIsBillCom && extracharge.Tax != '' && extracharge.Tax != null) {
          if (isEdit == 'true') {
            var taxURI = Uri.encodeComponent(extracharge.Tax ?? '');
            var response = await appService.GetDetailsByFourParam(
                'TaxMaster',
                'GetTaxForOrder',
                referenceId,
                extracharge.Id,
                taxURI,
                order.value.BillingCompanyId);
            if (response != null) {
              var modelResponse = List<TaxComponentView>.from(
                  response.map((x) => TaxComponentView.fromJson(x)));
              var TotalPrice = 0.0;
              if (modelResponse.isNotEmpty) {
                orderExtraCharges[index].OrderTaxComponents = modelResponse;
                for (var value in modelResponse) {
                  var ActualPrice = ChargePrice;
                  var tempPrice = 0.0;
                  tempPrice =
                      (ActualPrice * (value.AmountPercentage ?? 0.00)) / 100;
                  tempPrice = (tempPrice * (value.TaxPercentage ?? 0.0)) / 100;
                  TotalPrice = TotalPrice + tempPrice;
                }
              }
              orderExtraCharges[index].ChargePrice =
                  ((ChargePrice) + (TotalPrice)).toPrecision(decimalPoint);
              orderExtraCharges[index].ShowChargePrice =
                  (orderExtraCharges[index].ShowEffect ?? '') +
                      (ChargePrice + TotalPrice)
                          .toPrecision(decimalPoint)
                          .toString();
              await calculateTotalCharges();
            }
          } else {
            var TotalPrice = 0.0;
            for (var value1 in extracharge.OrderTaxComponents ?? []) {
              var ActualPrice = ChargePrice;
              var tempPrice = 0.0;
              tempPrice = (ActualPrice * value1.AmountPercentage) / 100;
              tempPrice = (tempPrice * value1.TaxPercentage) / 100;
              TotalPrice = TotalPrice + tempPrice;
            }
            orderExtraCharges[index].ChargePrice =
                ((ChargePrice) + (TotalPrice)).toPrecision(decimalPoint);
            orderExtraCharges[index].ShowChargePrice =
                (orderExtraCharges[index].ShowEffect ?? '') +
                    ((ChargePrice) + (TotalPrice))
                        .toPrecision(decimalPoint)
                        .toString();
            await calculateTotalCharges();
          }
        } else {
          orderExtraCharges[index].OrderTaxComponents = [];
          orderExtraCharges[index].ChargePrice =
              (ChargePrice).toPrecision(decimalPoint);
          orderExtraCharges[index].ShowChargePrice =
              (orderExtraCharges[index].ShowEffect ?? '') +
                  (ChargePrice).toPrecision(decimalPoint).toString();
          await calculateTotalCharges();
        }
      }
      orderExtraCharges.refresh();
      billingProductLists.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  addTaxInExtraChargeList(ExtraChargeDataViewModel newObj) {
    newObj.GSTData = kGSTList;
    newObj.GSTStringData = kGSTList.map((e) => e.Name ?? '').toList();
  }

  // #region calculation part
  tempCalculationForextraChrge(
    BillingProductListModel Itemobj,
    key,
    extIsTaxExcluded,
  ) {
    try {
      var Price = 00.0;

      if (Itemobj.Rate != null) {
        Price = (Itemobj.Rate ?? 0.00);
      }

      if (Itemobj.MNRERate != null) {
        if ((Itemobj.MNRERate ?? 0.00) < (Itemobj.Rate ?? 0.00)) {
          Price = (Itemobj.MNRERate ?? 0.0);
        }
      }
      Itemobj.DiscountPrice = 0;
      // Itemobj.DiscountAmount ??= 0;
      Itemobj.UOMDecimalPoint ??= qtyDecimalPoint;

      var QuantityDecimalPoint =
          ((Itemobj.Quantity ?? 0.0).toPrecision(Itemobj.UOMDecimalPoint ?? 0));

      Itemobj.DiscountPrice = (Price * QuantityDecimalPoint);
      Itemobj.TaxableAmount = (Price * QuantityDecimalPoint);

      if (Itemobj.DiscountType == null) {
        Itemobj.DiscountAmount = 0;
        var discount =
            (Price * QuantityDecimalPoint) - (Itemobj.DiscountAmount ?? 0.0);
        Itemobj.DiscountPrice = discount;
      } else if (Itemobj.DiscountType == 1) {
        if ((Itemobj.DiscountAmount ?? 0) > (Price * QuantityDecimalPoint)) {
          showToastMessage("You can't enter Discount Price more than Rate !!");
        } else {
          var discount =
              (Price * QuantityDecimalPoint) - (Itemobj.DiscountAmount ?? 0.0);
          Itemobj.DiscountPrice = discount;
        }
      } else {
        if (Itemobj.DiscountAmount != null && (Itemobj.DiscountAmount) != 0) {
          if ((Itemobj.DiscountAmount ?? 00) <= 100) {
            Itemobj.TaxableAmount = (Price * QuantityDecimalPoint);
            if ((Itemobj.DiscountAmount ?? 0) >= 0) {
              // var discount = (Price * QuantityDecimalPoint);
              var da = ((Itemobj.TaxableAmount ?? 0.00) *
                      (Itemobj.DiscountAmount ?? 0.00)) /
                  100;
              Itemobj.DiscountPrice = (Itemobj.TaxableAmount ?? 0.00) - da;
            }
          } else {
            showToastMessage(
                "You can't enter Discount percentage more than 100 !!");
          }
        }
      }

      if (extIsTaxExcluded == true && isTaxExcluded == 'true') {
        Itemobj.GSTAmount = 0;
        Itemobj.TotalAmt =
            (Itemobj.DiscountPrice ?? 0.0) + (Itemobj.GSTAmount ?? 0.00);
        Itemobj.TotalAmt = (Itemobj.TotalAmt ?? 0.00).toPrecision(decimalPoint);
        return (Itemobj.TotalAmt);
      } else {
        if (Itemobj.GST != null && selIsBillCom) {
          double? TotalPrice = 0.0;
          if (Itemobj.objOrderTaxComponent != null) {
            if (Itemobj.objOrderTaxComponent!.isNotEmpty) {
              for (var value in Itemobj.objOrderTaxComponent ?? []) {
                var ActualPrice = Itemobj.DiscountPrice ?? 0;
                var tempPrice = 0.0;
                tempPrice = (ActualPrice * value.AmountPercentage) / 100;
                tempPrice = (tempPrice * value.TaxPercentage) / 100;
                TotalPrice = (TotalPrice ?? 0.00) + (tempPrice);
              }
            }
          }
          Itemobj.GSTAmount = TotalPrice;
          Itemobj.TotalAmt =
              (Itemobj.DiscountPrice ?? 0.0) + (Itemobj.GSTAmount ?? 0);
          Itemobj.TotalAmt =
              (Itemobj.TotalAmt ?? 0.00).toPrecision(decimalPoint);
          return Itemobj.TotalAmt;
        } else {
          Itemobj.GSTAmount = 0;
          Itemobj.ActualPrice = Itemobj.DiscountPrice;
          Itemobj.objOrderTaxComponent = [];
          Itemobj.TotalAmt =
              (Itemobj.ActualPrice ?? 0.0) + (Itemobj.GSTAmount ?? 0.0);
          Itemobj.TotalAmt =
              (Itemobj.TotalAmt ?? 0.00).toPrecision(decimalPoint);
          return (Itemobj.TotalAmt);
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  calculateTotalCharges() {
    var Total = 0.0;
    var add = 0.00;
    var remove = 0.00;
    if (orderExtraCharges.isNotEmpty) {
      for (ExtraChargeDataViewModel value in orderExtraCharges) {
        var amt = 0.00;

        if (value.NotCalculatecharge != true) {
          if (value.Effect == 1) {
            amt = (value.ChargePrice ?? 0.0);
            add = add + (amt);
          } else if (value.Effect == 2) {
            amt = (value.ChargePrice ?? 0.00);
            remove = remove + (amt);
          }
        }
      }
    }

    add = (add) + (finalTotal.value);

    Total = ((add) - (remove));
    finalTotalCharge.value = (Total).toPrecision(decimalPoint);
    //commented because in web there isnt any reference for this 2 linecode
    // order.value.TotalAmount = (Total + finalTotal.value);
    // order.value.TotalAmount =
    //     (order.value.TotalAmount).toPrecision(decimalPoint);
    if (order.value.IsAmountRoundOf == true) {
      finalTotalCharge.value = finalTotalCharge.round();
    }
    order.value.TotalAmount = finalTotalCharge.toDouble();
  }
  // #endregion

  setExtraCharge(ExtraChargeId, index) async {
    KIsLoading.value = true;
    try {
      for (var value in orderExtraCharges[index].ExtraChargeList ?? []) {
        if (value.Id == ExtraChargeId) {
          orderExtraCharges[index].ChargeId = value.ChargeId;
          orderExtraCharges[index].ChargeAmount = value.ChargeAmount;
          orderExtraCharges[index].Effect = value.Effect;
          orderExtraCharges[index].ProductId = value.ProductId;
          orderExtraCharges[index].OnSubTotal = value.OnSubTotal;
          orderExtraCharges[index].FromQty = value.FromQty;
          orderExtraCharges[index].ToQty = value.ToQty;
          orderExtraCharges[index].NotCalculatecharge =
              value.NotCalculatecharge;
          orderExtraCharges[index].GSTData = kGSTList;
          orderExtraCharges[index].GSTStringData =
              kGSTList.map((e) => e.Name ?? '').toList();
          orderExtraCharges[index].Tax = value.Tax;
          orderExtraCharges[index].IsReadonlyCharge = value.IsReadonlyCharge;
          orderExtraCharges[index].IsApplyBillCharge = value.IsApplyBillCharge;
          orderExtraCharges[index].Name = value.Name;

          // if (order.value.BeneficiaryCategoryId != undefined) {
          //     if (CategoryExtraCharge == undefined) {
          //       GetExtraChargeByCategory(selected.originalObject.ProductVariantId);
          //     } else {
          //         angular.forEach(CategoryExtraCharge, function (value, key) {
          //             var RoleData = $filter('filter')(ItemDetails, { ProductVariantId: value.ProductVariantId }, true)[0];
          //             if (RoleData != null) {
          //                 angular.forEach(order.valueExtraCharges, function (value1, key) {
          //                     if (value1.ExtraChargeId == value.Id) {
          //                         value1.ChargeAmount = value.ChargeAmount;
          //                     }
          //                 });
          //             }
          //         });
          //     }
          // }
          orderExtraCharges[index].ShowEffect = '';

          if (value.Effect == '2' ||
              value.Effect == 'Remove' ||
              value.Effect == 2) {
            var a = (value.ChargeAmount).toString();
            if (!a.contains('-')) {
              orderExtraCharges[index].ChargeAmount = '-' + value.ChargeAmount;
            }
            orderExtraCharges[index].ShowEffect = '-';
          }

          if (!IsNullOrEmpty(value.ProductId)) {
            if (isTaxExcluded == 'true') {
              for (var value in billingProductLists) {
                await countAmount(index);
              }
            } else {
              await extraChargeAmountChange(value.ChargeAmount, index, 'true');
            }
          } else {
            await extraChargeAmountChange(value.ChargeAmount, index, 'true');
          }
        }
        orderExtraCharges.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }

  deleteExtraCharges(index) async {
    orderExtraCharges.removeAt(index);
    if (isTaxExcluded == 'true') {
      for (var value in billingProductLists) {
        await countAmount(index);
        await finalAmount();
      }
    } else {
      calculateTotalCharges();
    }
    orderExtraCharges.refresh();
    update();
  }

  chargeAmountChange(Amount, index) async {
    KIsLoading.value = true;
    try {
      if (isTaxExcluded == 'true') {
        for (int i = 0; i <= billingProductLists.length; i++) {
          await countAmount(i);
        }
      } else {
        await extraChargeAmountChange(Amount, index, null);
      }
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
  }

  getExtraChargesList() async {
    try {
      if (kProductline != '') {
        var response = await appService.GetDetailsById(
            'Order',
            'GetExtraChargesList',
            '$kProductline?OrderType=$kOrderType&CategoryId=${order.value.CategoryId}&SubCategoryId=${order.value.SubCategoryId}');
        if (response != null) {
          orderDetails.ExtrachargeList = List<ExtraChargeDataViewModel>.from(
              response.map((x) => ExtraChargeDataViewModel.fromJson(x)));
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  saveExtraCharges() async {
    try {
      List<OrderExtraCharges> extraChargeToSave = List<OrderExtraCharges>.from(
          orderExtraCharges.map((x) => OrderExtraCharges.fromJson(x.toJson())));
      for (int i = 0; i < extraChargeToSave.length; i++) {
        extraChargeToSave[i].OrderId = KBasicInfoId.string;
        if (orderExtraCharges[i].OrderTaxComponents != null &&
            orderExtraCharges[i].OrderTaxComponents!.isNotEmpty) {
          extraChargeToSave[i].OrderTaxComponent =
              List<OrderTaxComponentModel>.from(orderExtraCharges[i]
                  .OrderTaxComponents!
                  .map((x) => OrderTaxComponentModel.fromJson(x.toJson())));
        }
      }
      var response;
      if (extraChargeToSave.isNotEmpty) {
        response = await appService.SaveData(
            'Order', 'SaveExtraChargeData', json.encode(extraChargeToSave));
      } else {
        response = await appService.GetDetailsById(
            'Order', 'RemoveExtraChargeById', KBasicInfoId.string);
      }
      if (response == null) {
        showToastMessage('Error Occured While Saving Extra Charges', Type: 2);
      }
    } catch (e) {
      showToastMessage('Error Occured While Saving Extra Charges', Type: 2);
      InsertLog(e);
    }
  }

  getTaxList() async {
    try {
      if (IsNullOrEmpty(KBasicInfoId.string)) {
        var response = await appService.GetDetailsById(
            'Order', 'GetTaxByBillingCompany', order.value.BillingCompanyId);

        kGSTList = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));

        kInCardGSTList.value = kGSTList.map((e) => e.Name ?? '').toList();
        kInCardGSTList.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  checkExtraCharges(String? productLineId, bool newCaseCheck) async {
    String? orderId = KBasicInfoId.string;
    String ordertype = kOrderType;
    bool check = false;
    if (convertFromOrderType != 'Task') {
      if (!convertFlag.value) {
        if (isModuleVisible('CUSTNEW_BASIC_INFO') &&
            kOrderType == 'CustomerOrder') {
          ordertype = 'CustomerOrderNew';
          orderId = order.value.ConvertReferenceId ?? '';
          check = newCaseCheck;
        }
      } else {
        if (convertFromOrderType != 'Lead') {
          orderId = convertReferenceId;
          ordertype = convertFromOrderType;
        }
        check = false;
      }
    }
    bool newcase = IsNullOrEmpty(orderId);
    var response = await appService.GetDetailsBySixParam(
        'Order',
        'CheckExtraCharges',
        productLineId,
        newcase ? null : orderId,
        ordertype,
        check,
        order.value.CategoryId,
        order.value.SubCategoryId);
    if (response != null) {
      var objOrderExtraCharges = List<ExtraChargeListModel>.from(
          response.map((x) => ExtraChargeListModel.fromJson(x)));

      if (response.length > 0) {
        orderExtraCharges.clear();

        for (var value in objOrderExtraCharges) {
          if ((value.DefaultLoad != null && value.DefaultLoad == true) ||
              (value.Id != '00000000-0000-0000-0000-000000000000')) {
            var newObj = ExtraChargeDataViewModel();
            newObj.Id = value.Id;
            newObj.ChargeId = value.ChargeId;
            newObj.Name = value.Name;
            newObj.ChargeAmount = value.ChargeAmount;
            newObj.Effect = value.Effect;
            newObj.OrderId = value.OrderId;
            newObj.ProductId = value.ProductId;
            newObj.FromQty = value.FromQty;
            newObj.ToQty = value.ToQty;
            newObj.OnSubTotal = value.OnSubTotal;
            newObj.DefaultLoad = value.DefaultLoad;
            newObj.IsReadonlyCharge = value.IsReadonlyCharge;
            newObj.ExtraChargeId = value.ExtraChargeId;
            newObj.ShowEffect = '';
            if (value.Effect == '2' ||
                value.Effect == 'Remove' ||
                value.Effect == 2) {
              var a = (value.ChargeAmount).toString();
              if (!a.contains('-')) {
                newObj.ChargeAmount = '-${value.ChargeAmount ?? ''}';
              }
              newObj.ShowEffect = '-';
            }
            newObj.ExtraChargeList = orderDetails.ExtrachargeList;
            newObj.Tax = value.Tax;
            addTaxInExtraChargeList(newObj);
            if (!IsNullOrEmpty(value.ProductId)) {
              var Productdatacheck = billingProductLists
                  .where((element) => element.ProductId == value.ProductId)
                  .toList();
              if (Productdatacheck.isNotEmpty) {
                orderExtraCharges.add(newObj);
                await extraChargeAmountChange(
                    value.ChargeAmount, orderExtraCharges.length - 1, 'true');
              }
            } else {
              orderExtraCharges.add(newObj);
              await extraChargeAmountChange(
                  value.ChargeAmount, orderExtraCharges.length - 1, 'true');
            }
          }
        }
        if (extraChargeMandatory == true &&
            !IsNullOrEmpty(KBasicInfoId.string)) {
          orderExtraCharges.clear();
          var newObj = ExtraChargeDataViewModel();
          newObj.GSTData = kGSTList;
          newObj.ExtraChargeList = orderDetails.ExtrachargeList;
          orderExtraCharges.add(newObj);
        }
      } else {
        // if (newcase) {
        //   orderExtraCharges.clear();
        // }
        finalTotalCharge.value = finalTotal.value;
        order.value.TotalAmount = finalTotalCharge.toDouble();
      }
    }
    orderExtraCharges.refresh();
  }

  saveShippingAddress() async {
    try {
      if (IsNullOrEmpty(address.value.Country)) {
        address.value.Country = await localStorage.getItem('LocalCountry');
      }

      address.value.ReferenceId = KBasicInfoId.string;
      var response = await appService.SaveData(
          'Order', 'SaveShippingAddress', address.toJson());
      if (response != null) {
        address.value.Id = response;
      }
    } catch (e) {
      showToastMessage('Error Occured While Saving Shipping Address', Type: 2);
      InsertLog(e);
    }
  }

  onLoadCheckRights() {
    var newOrder = IsNullOrEmpty(KBasicInfoId.string);
    rightViewPRODUCT = checkRightWithVisibility(
            'Quotation', 'QUO_PRODUCT', 'VIEW') ||
        checkRightWithVisibility('CustomerOrderNew', 'CUSTNEW_PRODUCT', 'VIEW');
    var quotesave =
        (checkRightWithVisibility('Quotation', 'QUO_BASIC_INFO', 'EDIT') ||
            (checkRightWithVisibility('Quotation', 'QUO_BASIC_INFO', 'ADD') &&
                newOrder));
    var cosave = (checkRightWithVisibility(
            'CustomerOrderNew', 'CUSTNEW_BASIC_INFO', 'EDIT') ||
        (checkRightWithVisibility(
                'CustomerOrderNew', 'CUSTNEW_BASIC_INFO', 'ADD') &&
            newOrder));
    rightSAVE_ORDER.value = (quotesave || cosave);
    rightSAVE_ORDER.refresh();
  }

  checkProductTabRights() {
    commissionViewRight =
        (checkRightWithVisibility('Quotation', 'QUO_COMM_BASIC', 'VIEW') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CONEW_COMM_BASIC', 'EDIT'));

    commissionEditRight =
        (checkRightWithVisibility('Quotation', 'QUO_COMM_BASIC', 'EDIT') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CONEW_COMM_BASIC', 'EDIT'));
    editProductRate =
        checkRightWithVisibility('Quotation', 'QUO_PRODUCT', 'EDIT_RATE') ||
            kOrderType != 'Quotation';

    rightPRODUCT_PRICE = checkRightWithVisibility(
            'CustomerOrderNew', 'CUSTNEW_PRODUCT_PRICE', 'VIEW') ||
        kOrderType ==
            'Quotation'; // this has role added because of Quotaion shows discount Price
    rightEDIT_TAX =
        checkRightWithVisibility('Quotation', 'QUO_PRODUCT', 'EDIT_TAX') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CUSTNEW_PRODUCT', 'EDIT_TAX');
    rightEditPRODUCT = checkRightWithVisibility(
            'Quotation', 'QUO_PRODUCT', 'EDIT') ||
        checkRightWithVisibility('CustomerOrderNew', 'CUSTNEW_PRODUCT', 'EDIT');
    rightDeletePRODUCT =
        (checkRightWithVisibility('Quotation', 'QUO_PRODUCT', 'DELETE') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CUSTNEW_PRODUCT', 'DELETE'));
  }

  // #region Convert Case related Methods convertcase convertMethod
  runConvertCaseForOrder() async {
    try {
      if (!IsNullOrEmpty(convertFromOrderType)) {
        if (kOrderType == 'Quotation' && convertFromOrderType == 'Lead') {
          await convertLeadToQuotation();
        } else if (convertFromOrderType == 'Quotation' &&
            kOrderType == 'CustomerOrderNew') {
          await convertQuotationToCustomerOrder();
        } else if (convertFromOrderType == 'Task' &&
            kOrderType == 'CustomerOrderNew') {
          await convertTaskToCustomerOrder();
        }
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('There Is Some Error While Converting Data');
    }
  }

  convertLeadToQuotation() async {
    try {
      // this method will be little dynamic due to various models used in this
      showCustomerSaveButton.value = false;
      var response = await appService.GetDetailsById(
          'Order', 'GetLeadConvertToData', convertReferenceId);
      order.value = OrderModel.fromJson(response['LeadConvertToData']);
      order.value.Id = null;
      order.value.ConvertReferenceId = convertReferenceId;
      order.value.EstClosingDate = DateTime.now();
      kProductline = order.value.ProductLineId ?? '';
      order.value.OrderSourceId = response['LeadConvertToData']['AboutUs'];
      customer.value = entity.fromJson(response['EntityDetails']);
      order.value.EntityId = customer.value.Id;
      customer.value.FullAddress = response['LeadConvertToData']['FullAddress'];
      await getCustomerStateData(customer.value.Country);
      if (response['LeadAssignees'] != null) {
        List<LeadAssignee> leadAssignee = List<LeadAssignee>.from(
            response['LeadAssignees'].map((x) => LeadAssignee.fromJson(x)));
        for (var assignee in leadAssignee) {
          assignToList.addIf(
              !assignToList.contains(assignee.UserId), assignee.UserId ?? '');
        }
      }
      assignToList.refresh();
      if (leadSourceData.isNotEmpty &&
          !IsNullOrEmpty(order.value.OrderSourceId)) {
        var leadSource = leadSourceData
            .where((p0) => p0.Id == order.value.OrderSourceId)
            .first;
        isDealerMandatory.value =
            leadSource.SubValue.toString().toLowerCase() ==
                    'dealer'.toLowerCase()
                ? true
                : false;
      }

      // await getCurrencyList();
      var response1 = await appService.GetDetailsByTwoParam('Lead',
          'GetLeadProductById', order.value.ConvertReferenceId, 'Quotation');
      if (response1 != null) {
        var billingProduct = List<BillingProductListModel>.from(
            response1.map((x) => BillingProductListModel.fromJson(x)));

        for (var value in billingProduct) {
          billingProductLists.add(value);
        }
        await checkHasProduct(order.value.ProductLineId, true);
        setProductRelatedData(true);
      }
      billingProductLists.refresh();
      update();
    } catch (e) {
      rethrow;
    }
  }

  convertQuotationToCustomerOrder() async {
    // TaxType = 'GST';

    await convertOrderToOrder();
  }

  convertOrderToOrder() async {
    try {
      var response = await appService.SaveData(
          'Order',
          'getConvertedQuoteData/$convertReferenceId?FromOrderType=$convertFromOrderType',
          null);
      var m_Item1 = response['m_Item1'];
      if (m_Item1 != null) {
        order.value = OrderModel.fromJson(m_Item1);
        order.value.Id = null;
        order.value.ConvertReferenceId = convertReferenceId;

        kProductline = order.value.ProductLineId ?? '';
        if (!IsNullOrEmpty(order.value.EntityId)) {
          var response1 = await appService.GetDetailsById(
              'Entity', 'GetEntityDetailsById', order.value.EntityId);
          if (response1 != null) {
            customer.value = entity.fromJson(response1[0]);
            await setCustomerDetails(OrderListModel.fromJson(m_Item1));
            customer.value.FullAddress = response1[0]['CompAddress'];
          }
        }
        GetConvertedShippingAddress(convertReferenceId);

        // #region PRoduct Tab related code
        var billingProduct = List<BillingProductListModel>.from(
            response['m_Item2']
                .map((x) => BillingProductListModel.fromJson(x)));

        billingProductLists.addAll(billingProduct);
        billingProductLists.refresh();
        await checkHasProduct(order.value.ProductLineId, true);
        if (m_Item1['OrderAssigneesList'] != null) {
          List<OrderAssigneesModel> assignee = List<OrderAssigneesModel>.from(
              m_Item1['OrderAssigneesList']
                  .map((x) => OrderAssigneesModel.fromJson(x)));
          for (var assignee in assignee) {
            assignToList.addIf(
                !assignToList.contains(assignee.UserId), assignee.UserId ?? '');
          }
        }

        kGSTList = orderDetails.TaxList ?? [];
        kInCardGSTList.value = kGSTList.map((e) => e.Name ?? '').toList();

        await setProductRelatedData(true);
        await checkForTreding();
        // #endregion
      }
    } catch (ex) {
      rethrow;
    }
  }

  GetConvertedShippingAddress(id) async {
    var response =
        await appService.GetDetailsById('Order', 'GetShippingAddress', id);
    if (response != null) {
      address.value = ShippingAddressModel.fromJson(response);
      //  countryData = [];
      stateList.value = address.value.StateList ?? [];
      districtList.value = address.value.DistrictList ?? [];
      talukaList.value = address.value.TalukaList ?? [];
      cityList.value = address.value.CityList ?? [];

      await getCountryData(checkStateAndOthersAlso: false);
      if (!IsNullOrEmpty(address.value.District)) {
        await getCityData(address.value.District);
      }
    } else {
      address.value = ShippingAddressModel();
    }
  }

  convertDataByCurrency(String? currencyId) {
    String? CurrName = '';

    if (kCurrencyList.isNotEmpty) {
      var Singledata =
          kCurrencyList.firstWhereOrNull((a) => a.Id == currencyId);
      if (Singledata != null) {
        CurrName = Singledata.Name;
        if (IsNullOrEmpty(currencySign)) {
          currencySign = Singledata.SubValue ?? '';
        }
      }
    }
  }

  convertTaskToCustomerOrder() async {
    try {
      isProductCardExpanded.value = true;
      checkProductTabRights();
      order.value.Id = null;
      order.value.ConvertReferenceId = convertReferenceId;
      order.value.EntityId = arguments['TaskEntityId'];
      if (!IsNullOrEmpty(order.value.EntityId)) {
        var response = await appService.GetDetailsWithoutId(
            'Entity', 'GetEntityById?EntityId=${order.value.EntityId}');
        if (response != null) {
          customer.value = entity.fromJson(response['_Entitydata']);
          await getCustomerStateData(customer.value.Country);
        }
      }
      order.value.CategoryId = customer.value.CustomerCategoryId;
      order.value.SubCategoryId = customer.value.CustomerSubCategoryId;
      if (!IsNullOrEmpty(order.value.CategoryId)) {
        var category = customerCategoryList
            .firstWhereOrNull((p0) => p0.Id == order.value.CategoryId);
        if (category != null) {
          order.value.ProductLineId = category.ParentId;
          kProductline = category.ParentId ?? '';
        }
      } else {
        var response = await appService.GetDetailsById(
            'Entity', 'GetProductLineListByEntityId', order.value.EntityId);
        if (response != null && response[0] != null) {
          order.value.ProductLineId = response[0];
          kProductline = response[0] ?? '';
        }
      }
      if (!IsNullOrEmpty(order.value.ProductLineId)) {
        await checkHasProduct(order.value.ProductLineId, true);
      }
      await singleChildScrollController.scrollToIndex(3,
          preferPosition: AutoScrollPosition.begin);
      singleChildScrollController.highlight(3);
    } catch (e) {
      rethrow;
    }
  }
  // #endregion

  getStatusRoleRights() async {
    if (!hasRole('Administrator')) {
      var response = await appService.GetDetailsByFourParam(
          'Common',
          'GetStatusRoleRights',
          order.value.ProductLineId,
          order.value.CategoryId,
          order.value.SubCategoryId,
          kOrderType);
      statusRightsList = List<StatusRoleRights>.from(
          response.map((x) => StatusRoleRights.fromJson(x)));

      checkStatusRoleRights();
    }
  }

  checkStatusRoleRights() {
    isStatusRoleRights.value = true;
    if (order.value.ProcessStatusId != null) {
      var Rights = statusRightsList
          .where((element) => element.Status == order.value.ProcessStatusId)
          .toList();
      if (Rights.isEmpty) {
        isStatusRoleRights.value = false;
      }
    }
    isStatusRoleRights.refresh();
  }

  getDataByRole() async {
    try {
      isDealerUser = false;
      var response = await appService.GetDetailsById(
          'Order', 'GetUserIdByDealer', KUserId);
      if (response != null) {
        isDealer.value = true;
        if (!IsNullOrEmpty(KBasicInfoId.value)) {
          if ((quotationReadOnlyForDealerUser && kOrderType == 'Quotation') ||
              (COReadOnlyForDealerUser && kOrderType == 'CustomerOrderNew')) {
            isDealerUser = true;
          }
        }
        if (await localStorage.getItem('CreateCOforDealer') == 'true' &&
            IsNullOrEmpty(KBasicInfoId.value)) {
          await getDealerDetailsById(response);
        }
      } else {
        isDealer.value = false;
      }
    } catch (e) {
      rethrow;
    }
  }

  getDealerDetailsById(dealerId) async {
    try {
      var response = await appService.GetDetailsById(
          'Entity', 'GetDealerLoggedInDetailsById', dealerId);
      if (response != null) {
        var dd = response[0];
        dealerData = OrderListModel.fromJson(dd);
        dealerData.Id = '';
        dealerData.EntityId = dd['Id'];
        dealerData.EntityName = dd['CustomerName'];
        dealerData.Country = dd['CountryId'];
        dealerData.State = dd['StateId'];
        dealerData.District = dd['DistrictId'];
        dealerData.Taluka = dd['TalukaId'];
        dealerData.City = dd['CityId'];
        order.value.DealerId = dealerData.EntityId;
      } else {
        showToastMessage('System did not get dealer data for Logged in User.',
            Type: 3);
      }
    } catch (e) {
      rethrow;
    }
  }

  getDefaultBranchCurrency() async {
    if (IsNullOrEmpty(order.value.Currency)) {
      order.value.Currency =
          await localStorage.getItem('DefaultBranchCurrency');

      convertDataByCurrency(order.value.Currency);
    }
  }

  Future<bool> validateStatusWiseAssignee() async {
    var statusFlag = true;
    try {
      var roleNameForStatus = '';
      var roleNameForMessage = '';
      var assigntoListWithUserRole = <DropdownList>[];
      var status = statusData
              .firstWhere((element) =>
                  element.Id == (order.value.ProcessStatusId ?? ''))
              .Name ??
          '';
      var statusWiseAssignee =
          await localStorage.getItem('StatusWiseAssignee_Order');

      for (var item in assignToList) {
        var assignee =
            userList.firstWhereOrNull((element) => element.Id == item);
        if (assignee != null) {
          assigntoListWithUserRole.add(assignee);
        }
      }

      if (!IsNullOrEmpty(statusWiseAssignee)) {
        var splitStatusWiseAssignee = [];
        var splitStatusWiseAssignee1 = [];
        var splitStatusWiseAssignee2 = [];
        var totalStatusWiseAssignee = statusWiseAssignee.split(',');

        for (var statusRole in totalStatusWiseAssignee) {
          if (!IsNullOrEmpty(statusRole)) {
            splitStatusWiseAssignee = statusRole.split('-');
          }
          if (splitStatusWiseAssignee.isNotEmpty) {
            if (splitStatusWiseAssignee[0].toString().trim() == kOrderType) {
              if (splitStatusWiseAssignee.length > 1 &&
                  !IsNullOrEmpty(splitStatusWiseAssignee[1])) {
                splitStatusWiseAssignee1 =
                    splitStatusWiseAssignee[1].toString().split(';');
              }
              for (var b = 0; b < splitStatusWiseAssignee1.length; b++) {
                if (!IsNullOrEmpty(splitStatusWiseAssignee1[b])) {
                  splitStatusWiseAssignee2 =
                      splitStatusWiseAssignee1[b].toString().split(':');
                }
                if (splitStatusWiseAssignee2.isNotEmpty) {
                  if (splitStatusWiseAssignee2[0]
                      .toString()
                      .trim()
                      .contains(status)) {
                    var RoleNameArr = <DropdownList>[];
                    if (splitStatusWiseAssignee2.length > 1) {
                      roleNameForStatus =
                          splitStatusWiseAssignee2[1].toString().trim();
                      roleNameForMessage =
                          roleNameForStatus.replaceAll('/', ' or ');
                    }
                    for (var value in roleNameForStatus.split('/')) {
                      var RoleNamesingle = DropdownList();
                      RoleNamesingle.UserRoles = value;
                      RoleNameArr.add(RoleNamesingle);
                    }

                    if (assignToList.isNotEmpty) {
                      for (var i = 0;
                          i < assigntoListWithUserRole.length;
                          i++) {
                        var MultiRoleUser =
                            (assigntoListWithUserRole[i].UserRoles ?? '')
                                .split(',');
                        for (var v = 0; v < MultiRoleUser.length; v++) {
                          var IsRoleUserAssigned = RoleNameArr.where(
                                  (element) =>
                                      element.UserRoles == MultiRoleUser[v])
                              .toList();

                          if (IsRoleUserAssigned.isNotEmpty) {
                            statusFlag = true;
                            break;
                          } else {
                            statusFlag = false;
                          }
                        }
                        if (statusFlag == true) {
                          break;
                        }
                      }
                    } else {
                      statusFlag = false;
                    }
                  }
                } else {
                  statusFlag = true;
                  break;
                }
              }
            }
          }
        }
      }
      if (!statusFlag) {
        showToastMessage(
            'Select Atleast One $roleNameForMessage User For Status $status');
      } else {
        statusFlag = true;
      }
    } catch (e) {
      InsertLog(e);
      statusFlag = false;
      showToastMessage('Error While Processing Data', Type: 2);
    }
    return statusFlag;
  }

  Future<void> onProductLineChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      isPLCCSCLoading.value = true;
      update();
      kProductline = newSelectedValue.Id;
      order.value.ProductLineId = newSelectedValue.Id;
      order.value.CategoryId = null;
      order.value.SubCategoryId = null;

      order.value.ProcessStatusId = null;
      if (kOrderType == 'CustomerOrderNew') {
        forTreading.value = false;
        for (var item in productLineListForAddInvTab) {
          if (item == newSelectedValue.Name) {
            forTreading.value = true;
          }
        }
      }
      forTreading.refresh();
      await checkHasProduct(newSelectedValue.Id, true);
      isPLCCSCLoading.value = false;
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      isPLCCSCLoading.value = false;
      update();
    }
  }

  Future<void> onCategoryChanged(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      isPLCCSCLoading.value = true;
      update();
      order.value.CategoryId = newSelectedValue.Id;
      order.value.SubCategoryId = null;
      order.value.ProcessStatusId = null;
      await checkHasProduct(order.value.ProductLineId, true);
      isPLCCSCLoading.value = false;
      KIsLoading.value = false;
      update();
    } catch (ex) {
      isPLCCSCLoading.value = false;
      KIsLoading.value = false;
      update();
    }
  }

  Future<void> onSubcategoryChanged(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      isPLCCSCLoading.value = true;
      order.value.ProcessStatusId = null;
      order.value.SubCategoryId = newSelectedValue.Id;
      await changeProductLineStatus();
      await changeStatuslogic();
      await afterStatusListFilledCall();
      // await getAssigneeByorderRules();
      await getDynamicValidation();
      isPLCCSCLoading.value = false;
      KIsLoading.value = false;
      update();
    } catch (ex) {
      isPLCCSCLoading.value = false;
      KIsLoading.value = false;
      update();
    }
  }

  checkForTreding() {
    forTreading.value = false;
    var productLine = productLineList
        .firstWhereOrNull((p0) => p0.Id == order.value.ProductLineId);
    if (productLine != null) {
      for (var item in productLineListForAddInvTab) {
        if (item == productLine.Name) {
          forTreading.value = true;
        }
      }
    }
  }

  checkPLEnable() async {
    orderEnablePL.value = true;
    String enablePL = await localStorage.getItem('EnablePL');
    if ((((kOrderType == 'Quotation' &&
                !hasRights('QUO_BASIC_INFO', 'ENABLE_PL')) ||
            (kOrderType == 'CustomerOrderNew') &&
                !hasRights('CUSTNEW_BASIC_INFO', 'ENABLE_PL'))) &&
        enablePL != '' &&
        !hasRole('Administrator')) {
      List<String> splitEnablePL = [];
      List<String> totalEnablePL = enablePL.split('|');
      for (var value in totalEnablePL) {
        splitEnablePL = value.split(':');
        if (splitEnablePL.isNotEmpty) {
          if ((splitEnablePL[0]
                      .toString()
                      .toLowerCase()
                      .contains('quotation') &&
                  kOrderType == 'Quotation') ||
              (splitEnablePL[0]
                      .toString()
                      .toLowerCase()
                      .contains('customerorder') &&
                  kOrderType == 'CustomerOrderNew')) {
            if (IsNullOrEmpty(splitEnablePL[1])) {
              orderEnablePL.value = true;
            } else {
              List<String> totalEnableStatus = splitEnablePL[1].split(',');
              if (totalEnableStatus.isNotEmpty) {
                if (totalEnableStatus[0].toLowerCase() == 'none') {
                  orderEnablePL.value = false;
                } else {
                  orderEnablePL.value = false;
                  for (var item in totalEnableStatus) {
                    if (!orderEnablePL.value) {
                      var checkPL = statusData
                          .where((element) =>
                              element.Id == order.value.ProcessStatusId &&
                              element.Name == item)
                          .toList();

                      if (checkPL.isNotEmpty) {
                        orderEnablePL.value = true;
                      }
                    }
                  }
                }
              } else {
                orderEnablePL.value = true;
              }
            }
          }
        }
      }
    }
  }

  getValueFromSystemSetting() async {
    try {
      String check = await localStorage.getItem('AddCustomProduct');
      if (check.hasValue && check.toLowerCase() == 'true') {
        isAddCustomProductEnable = true;
      }
      String isTextProductName = await localStorage.getItem('IstextProduct');
      isTextProduct = isTextProductName.contains(kOrderType);
      order.value.IsSplitProduct = false;
    } on Exception catch (e) {
      InsertLog(e);
    }
  }

  redirectToCustomerTab() async {
    await singleChildScrollController.scrollToIndex(
      1,
      preferPosition: AutoScrollPosition.begin,
      duration: const Duration(seconds: 1),
    );
    singleChildScrollController.highlight(1);
    if (!customerTileController.isExpanded) {
      customerTileController.expand();
    }
  }

  redirectToBillingProduct() async {
    await singleChildScrollController.scrollToIndex(
      3,
      preferPosition: AutoScrollPosition.begin,
      duration: const Duration(seconds: 1),
    );
    singleChildScrollController.highlight(3);
    if (!productTileController.isExpanded) {
      productTileController.expand();
    }
  }

  redirectToBasicInfo() async {
    await singleChildScrollController.scrollToIndex(
      2,
      preferPosition: AutoScrollPosition.begin,
      duration: const Duration(seconds: 1),
    );
    singleChildScrollController.highlight(2);
    if (!basicInfoTileController.isExpanded) {
      basicInfoTileController.expand();
    }
  }

  checkShippingAddressHideForEditOrder() {
    // Function to hide site address for Quotation and Customer Orders
    String? nameforProductLine;
    String? nameforCategoryLine;
    String? nameforSubCategoryLine;

    DropdownList? productLineItem = productLineList.firstWhereOrNull(
      (item) => item.Id == order.value.ProductLineId,
    );
    if (productLineItem != null) {
      nameforProductLine = productLineItem.Name;
    }

    DropdownList? categoryItem = categoryList.firstWhereOrNull(
      (item) => item.Id == order.value.CategoryId,
    );
    if (categoryItem != null) {
      nameforCategoryLine = categoryItem.Name;
    }

    DropdownList? subcategoryItem = subCategoryList.firstWhereOrNull(
      (item) => item.Id == order.value.SubCategoryId,
    );
    if (subcategoryItem != null) {
      nameforSubCategoryLine = subcategoryItem.Name;
    }

    var productLine = nameforProductLine;
    var category = nameforCategoryLine;
    var subCategory = nameforSubCategoryLine;

    getFlagValue? fetch =
        shippingAddressHidePLCCAndSCBaseForEditOrder.firstWhereOrNull((item) =>
            item.ProductLine == productLine &&
            (item.Category == category || item.Category == '') &&
            (item.SubCategory == subCategory || item.SubCategory == ''));

    if (fetch != null) {
      // onShippingAddressSwitchChanged(true);
      isHide.value = true;
      // bindShippingAddress();
      // onSwitchChanged(true);
      return isHideShippingAddressForEditOrder.value = false;
    } else {
      return isHideShippingAddressForEditOrder.value = true;
    }
  }

  //Function to show Product Line in segment expansionlist
  showSegmentProductLine() {
    String? productLineName;

    DropdownList? productLineItem = productLineList.firstWhereOrNull(
      (item) => item.Id == order.value.ProductLineId,
    );
    if (productLineItem != null) {
      productLineName = productLineItem.Name;
    }
    return productLineName;
  }

  //Function to show Category in segment expansionlist
  showSegmentCategory() {
    String? categoryName;

    DropdownList? categoryItem = categoryList.firstWhereOrNull(
      (item) => item.Id == order.value.CategoryId,
    );
    if (categoryItem != null) {
      categoryName = categoryItem.Name;
    }
    return categoryName;
  }

  //Function to show sub category in segment expansionlist
  showSegmentSubCategory() {
    String? subCategoryName;

    DropdownList? subCategoryItem = subCategoryList.firstWhereOrNull(
      (item) => item.Id == order.value.SubCategoryId,
    );
    if (subCategoryItem != null) {
      subCategoryName = subCategoryItem.Name;
    }
    return subCategoryName;
  }

  showSegmentStatus() {
    String? statusName;

    LeadStatusViewModel? statusItem = statusData.firstWhereOrNull(
      (item) => item.Id == order.value.ProcessStatusId,
    );
    if (statusItem != null) {
      statusName = statusItem.Name;
    }
    return statusName;
  }
}
