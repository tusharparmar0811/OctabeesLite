import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/View/edit_product_view.dart';
import 'package:octabees/Modules/CommonModules/View/popup_customer_view.dart';
import 'package:octabees/Modules/CommonModules/View/popup_search_product_view.dart';
import 'package:octabees/Modules/Lead/View/edit_lead_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/additional_field_service.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';
import '../View/add_competitor_view.dart';

class EditLeadController extends GetxController {
  final formSaveKey = GlobalKey<FormBuilderState>();
  RxBool showLoading = false.obs;
  RxBool showProdLoading = false.obs;
  RxBool showProductTabVisible = false.obs,
      refreshCustomerDetailVisible = false.obs;
  final localStorage = Storage();

  RxBool isOnline = false.obs;
  Rx<LeadDetails> leadDetails = LeadDetails().obs;
  Rx<LeadList> leadList = LeadList().obs;
  Rx<Lead> lead = Lead().obs;
  RxList<DropdownList> stateList = <DropdownList>[].obs,
      cityList = <DropdownList>[].obs,
      districtList = <DropdownList>[].obs,
      talukaList = <DropdownList>[].obs,
      shippingStateList = <DropdownList>[].obs,
      shippingCityList = <DropdownList>[].obs,
      shippingDistrictList = <DropdownList>[].obs,
      shippingTalukaList = <DropdownList>[].obs;
  RxList<CountryViewModel> countryList = <CountryViewModel>[].obs,
      shippingCountryList = <CountryViewModel>[].obs;
  RxList<DropdownList> leadSourceList = <DropdownList>[].obs;
  RxList<DropdownList> leadQualityList = <DropdownList>[].obs;
  RxList<DropdownList> productLineList = <DropdownList>[].obs;
  RxList<DropdownList> userList = <DropdownList>[].obs;
  List<DropdownList>? customerCategoryList;
  List<DropdownList>? customerSubCategoryList;
  RxList<DropdownList> categoryList = <DropdownList>[].obs;
  RxList<DropdownList> subCategoryList = <DropdownList>[].obs;
  RxList<LeadStatusViewModel> statusData = <LeadStatusViewModel>[].obs;
  List<DropdownList>? dealerDropDownList;
  List<BillingCompanyListModel>? billingCompanyList =
      <BillingCompanyListModel>[];
  RxList<DropdownList> reasonList = <DropdownList>[].obs;
  RxList<String> leadAssignees = <String>[].obs;

  List<DropdownList>? allReasonList;
  RxList<Widget> additionalFieldsWidgetList = <Widget>[].obs;
  List<BillingProductListModel> billingProductLists =
      <BillingProductListModel>[];
  RxList<BillingProductModel> saveBillingProduct = <BillingProductModel>[].obs;
  RxList<IDValuePair> territoryList = <IDValuePair>[].obs;
  RxList<CompetitorDataListModel> competitorList =
      <CompetitorDataListModel>[].obs;
  String defaultState = '', forTreadingProductLine = '';
  bool validateContactNo = false,
      enableReadonlyScreens = false,
      readOnlyFlag = false;
  bool showBillingCompany = false;
  bool isEnableNextActivityPopup = false, loggedInUserIsNotAssignee = false;
  RxBool isLeadSourceDealer = false.obs,
      isLeadSourceCustomerReference = false.obs;
  RxBool isDealer = false.obs, dealerUserProductLine = false.obs;
  RxBool reasonLost = false.obs;
  RxBool reasonDisqualified = false.obs;
  RxBool isTerritoryExist = false.obs;
  RxBool isTerritoryReadOnly = false.obs;
  RxBool isSubCategoryMandatory = false.obs;
  RxBool isSDTCLoading = false.obs;
  RxBool isPLCCSCLoading = false.obs;
  RxBool isAssignToLoading = false.obs, isStatusRoleRights = true.obs;
  RxBool showCompLoading = false.obs,
      saveLeadButton = false.obs,
      leadEnablePL = false.obs,
      isSALoading = false.obs;
  String zipCodeValidationCountryWise = '', entityAccountManagerId = '';
  List<String> fieldsToBeValidate = [];
  Rx<NextActivity> nextActivity = NextActivity().obs;
  String validateCompetitor = '';
  List<StatusRoleRights> statusRightsList = [];
  late APIRepository appService;
  bool isDealerUser = false,
      leadReadOnlyForDealerUser = false,
      dealerAutoAssigned = false,
      checkConvertCaseFieldValidation = false,
      isHideSiteAddressInLead = false;
  CsvLead dealerData = CsvLead();
  Rx<AddressModel> address = AddressModel().obs;
  var cardScannedResults = <AdditionalFieldListModel>[];
  RxList<EntityList> entityList = <EntityList>[].obs;

  RxBool isHideShippingAddress = true.obs;
  List<getFlagValue> shippingAddressHidePLCCAndSCBase = <getFlagValue>[];
  RxBool isHide = false.obs;

  bool isFromListing = true;
  Rx<OrderNoList> quickLead = OrderNoList().obs;
  List<CheckLeadList> checkList = []; // 1.0.0.37 roll back
  RxBool isDuplicateLead = false.obs; // 1.0.0.37 roll back
  RxBool isSave = false.obs; // 1.0.0.37 roll back

  @override
  void onInit() async {
    appService = APIRepository();
    var arguments = Get.arguments;
    showLoading.value = true;
    super.onInit();
    if (arguments != null && arguments is Map) {
      KBasicInfoId.value = arguments['Id'] ?? '';
      cardScannedResults = arguments['CardScanDetails'] ?? [];
      checkConvertCaseFieldValidation =
          arguments['CheckConvertCaseFieldValidation'] ?? false;
      isFromListing = arguments['FromListing'];
    }
  }

  @override
  void onReady() async {
    try {
      kIsApprovalPending.value = false;
      kOrderType = 'Lead';
      await setValueFromStorage();
      await clearAllData();
      await onInitCall();
      showLoading.value = false;
      update();
    } catch (ex) {
      showLoading.value = false;
      InsertLog(ex);
      Get.back();
      showToastMessage('Error while fetching data', Type: 2);
    }
    super.onReady();
  }

  Future<void> setValueFromStorage() async {
    isOnline.value = await CheckConnectivity();
    validateContactNo = false;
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
    isEnableNextActivityPopup = false;
    cookiesStringValue = await localStorage.getItem('EnableNextActivityPopup');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isEnableNextActivityPopup = true;
    }
    cookiesStringValue =
        await localStorage.getItem('CustomerSubCategoryMandatory');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isSubCategoryMandatory.value = true;
      isSubCategoryMandatory.refresh();
    }
    validateCompetitor = await localStorage.getItem('ValidateCompetitor');
    forTreadingProductLine = await localStorage.getItem('ForTreading');

    zipCodeValidationCountryWise =
        await localStorage.getItem('ZipCodeValidationCountryWise');
    cookiesStringValue = await localStorage.getItem('EnableReadonlyScreens');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      enableReadonlyScreens = true;
    }
    cookiesStringValue =
        await localStorage.getItem('LoggedInUserIsNotAssignee');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      loggedInUserIsNotAssignee = true;
    }
    cookiesStringValue = await localStorage.getItem('DealerAutoAssgined');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      dealerAutoAssigned = true;
    }
    var readOnlyForDealerUser =
        await localStorage.getItem('ReadOnlyForDealerUser');
    if (readOnlyForDealerUser != '') {
      var splitReadOnlyForDealerUser = [];
      var totalReadOnlyForDealerUser = readOnlyForDealerUser.split(',');
      for (var value in totalReadOnlyForDealerUser) {
        splitReadOnlyForDealerUser = value.split(':');
        if (splitReadOnlyForDealerUser.isNotEmpty) {
          if (splitReadOnlyForDealerUser[0]
              .toString()
              .toLowerCase()
              .contains('lead')) {
            if (splitReadOnlyForDealerUser[1].toString().trim().toLowerCase() ==
                'true') {
              leadReadOnlyForDealerUser = true;
            } else {
              leadReadOnlyForDealerUser = false;
            }
          }
        }
      }
    }

    shippingAddressHidePLCCAndSCBase.clear();
    cookiesStringValue = await localStorage
        .getItem('SimplifyOrderSegmentWise'); // get cookie value
    if (cookiesStringValue.hasValue) {
      var jsondecoded = jsonDecode(cookiesStringValue);

      shippingAddressHidePLCCAndSCBase =
          List<getFlagValue>.from(// convert JSON object into List
              jsondecoded.map((x) => getFlagValue.fromJson(x)));
    }

    cookiesStringValue = await localStorage.getItem('HideSiteAddressInLead');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      isHideSiteAddressInLead = true;
    }
  }

  void onDispose() async {
    isLeadSourceDealer.value = false;
    kIsApprovalPending.value = false;
    additionalFieldsWidgetList.clear();
    clearAdditionalFields();
    competitorList.clear();
    saveBillingProduct.clear();
    Get.delete<EditLeadController>();
    super.onDelete();
  }

  clearAllData() async {
    kIsApprovalPending.value = false;
    leadDetails.value = LeadDetails();
    leadList.value = LeadList();
    lead.value = Lead();
    stateList.clear();
    cityList.clear();
    districtList.clear();
    leadSourceList.clear();
    leadQualityList.clear();
    productLineList.clear();
    customerCategoryList?.clear();
    customerSubCategoryList?.clear();
    categoryList.clear();
    subCategoryList.clear();
    statusData.clear();
    dealerDropDownList?.clear();
    clearAdditionalFields();
    additionalFieldsWidgetList.clear();

    billingProductLists.clear();
    saveBillingProduct.clear();
    update();
  }

  onInitCall() async {
    try {
      //START basicInfo related code
      // saveLeadButton.value = false;
      saveLeadButton.value =
          (checkRightWithVisibility('Lead', 'LEAD_BASIC', 'EDIT') ||
              checkRightWithVisibility('Lead', 'LEAD_BASIC', 'ADD') ||
              checkRightWithVisibility('Lead', 'LEAD_LISTING', 'ADD') ||
              checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT'));
      kIsDisableFields.value = false;
      kIsApprovalPending.value = false;
      showBillingCompany = false;
      String tempShowBillingCompany =
          await localStorage.getItem('AllowBillingLocationWiseLead');
      if (!IsNullOrEmpty(tempShowBillingCompany) &&
          tempShowBillingCompany.replaceAll(' ', '').toLowerCase() == 'true') {
        showBillingCompany = true;
        billingCompanyList =
            kBillingCompanyList.where((e) => e.BranchId == KBranchId).toList();
        if (billingCompanyList?.length == 1) {
          lead.value.BillingCompanyId = billingCompanyList?.first.Id;
        }
      }
      await getDataByRole();
      if (KBasicInfoId.string == '') {
        //new case
        KIsLoading.value = true;
        update();
        lead.value.LeadDate = DateTime.now();

        await getProductLine(() async {
          await getDropDownData();
          if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
            await getCategoryByProductLineId(lead.value.ProductCategoryId);
          }
          await getCountryData();
          await getShippingCountryData();
          await getStateData(lead.value.Country);
          isAssignToLoading.value = true;
          leadAssignees.clear();
          leadAssignees.add(KUserId);

          isAssignToLoading.value = false;
        }, true);
        if (leadReadOnlyForDealerUser && isDealer.value) {
          isDealerUser = false;
        }
        lead.value.Salutation = 1;
        await setCardScannedValue();
        leadAssignees.refresh();
        lead.refresh();
        KIsLoading.value = false;
        update();
        // saveLeadButton.value =
        //     (checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT') ||
        //         checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT'));
      } else {
        await getLeadListById();
      }
      await getStatusRoleRights();
      await checkPLEnable();
      if (checkConvertCaseFieldValidation) {
        await getDynamicValidation(
            convertToQuotation: true,
            callback: () {
              Future.delayed(Durations.long1, () {
                formSaveKey.currentState?.validate();
              });
            });
      }
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
    }
  }

  getProductLine(Function callback, bool isNewCase) async {
    var productLines =
        json.decode(await localStorage.getItem('UserProductLines'));

    if (productLines != null && productLines.length > 0) {
      productLineList.value = List<DropdownList>.from(
          productLines.map((x) => DropdownList.fromJson(x)));
    }
    await callback();
    if (productLineList.length == 1 && isNewCase) {
      lead.value.ProductCategoryId = productLineList.first.Id;
      kProductline = lead.value.ProductCategoryId.value;
      await checkHasProduct(false);
    } else if (isNewCase && !IsNullOrEmpty(KDefaultProductLineId)) {
      lead.value.ProductCategoryId = KDefaultProductLineId;
      kProductline = lead.value.ProductCategoryId.value;
      await checkHasProduct(false);
    }
  }

  getLeadListById() async {
    //Edit lead Edit lead
    try {
      KIsLoading.value = true;
      update();
      await getProductLine(() {}, false);
      await getDropDownData();
      clearAdditionalFields();
      additionalFieldsWidgetList.clear();
      if (KBasicInfoId.string != '') {
        var response = await appService.GetDetailsWithoutId('Lead',
            'GetLeadListbyId?LeadId=${KBasicInfoId.string}&IsOpportunity=false&userRole=$KUserRole');
        if (response != null) {
          await getCountryData();
          await getShippingCountryData();

          leadDetails.value = LeadDetails.fromJson(response);
          lead.value = Lead.fromJson(leadDetails.value.leadList!.toJson());
          kProductline = lead.value.ProductCategoryId ?? '';
          saveLeadButton.value = false;
          if (checkRightWithVisibility('Lead', 'LEAD_BASIC', 'EDIT')) {
            saveLeadButton.value = true;
          }

          if ((lead.value.CreatedBy ?? '').toLowerCase() ==
              KUserId.toLowerCase()) {
            if (checkRightWithVisibility('Lead', 'LEAD_BASIC', 'CREATEDEDIT')) {
              saveLeadButton.value = true;
            }
          }
          if (saveLeadButton.value == false) {
            if (leadDetails.value.lstBranchList != null) {
              for (var item in leadDetails.value.lstBranchList ?? []) {
                if (KUserId.toLowerCase() == (item.id ?? '').toLowerCase()) {
                  if (checkRightWithVisibility(
                      'Lead', 'LEAD_BASIC', 'ASSIGNEDEDIT')) {
                    saveLeadButton.value = true;
                    break;
                  }
                }
              }
            }
          }

          if (leadDetails.value.leadList != null) {
            kIsDisableFields.value =
                leadDetails.value.leadList!.IsDisableFields ?? false;
          }
          kIsApprovalPending.value =
              leadDetails.value.LastApprovalDetails?.IsApprovalPending ?? false;
          // String? status = lead.value.LeadStatus;
          leadList.value = leadDetails.value.leadList!;

          // #region address related code
          LookupDropDownList? lookupDropDownList =
              leadDetails.value.lookupDroupDownList;
          if (lookupDropDownList != null) {
            if ((lookupDropDownList.StateList ?? []).isNotEmpty) {
              stateList.value =
                  (lookupDropDownList.StateList ?? <DropdownList>[].obs);
            } else {
              await getStateData(lead.value.Country);
            }

            districtList.value =
                (lookupDropDownList.DistrictList ?? <DropdownList>[].obs);
            talukaList.value =
                (lookupDropDownList.TalukaList ?? <DropdownList>[].obs);
            cityList.value =
                (lookupDropDownList.CityList ?? <DropdownList>[].obs);
            if (leadDetails.value.ShippingAddress != null) {
              address.value = leadDetails.value.ShippingAddress!;
              getShippingStateData(address.value.Country.value);
            }

            // #endregion

            isPLCCSCLoading.value = true;
            categoryList.value = (leadDetails.value.CategoryList ?? []);
            subCategoryList.value = (leadDetails.value.SubCategoryList ?? []);
            isPLCCSCLoading.value = false;
            leadAssignees.clear();
            if (leadDetails.value.lstBranchList != null) {
              for (var assignee in leadDetails.value.lstBranchList!) {
                leadAssignees.add(assignee.id ?? '');
              }
            }
            leadAssignees.refresh();
            if ((leadAssignees.contains(KUserId)) ||
                (lead.value.CreatedBy ?? '').toLowerCase() ==
                    KUserId.toLowerCase() ||
                hasRole('Administrator')) {
              readOnlyFlag = true;
            }
            if (kIsDisableFields.value != true &&
                !readOnlyFlag &&
                enableReadonlyScreens) {
              kIsDisableFields.value = true;
            }
            kIsDisableFields.refresh();
            if (leadSourceList.isNotEmpty &&
                !IsNullOrEmpty(lead.value.AboutUs)) {
              DropdownList leadSource = leadSourceList
                  .where((p0) => p0.Id == lead.value.AboutUs)
                  .firstOrNull ?? DropdownList();
              if (leadSource.Name.value.replaceAll(' ', '').toLowerCase() ==
                  'customerreference') {
                isLeadSourceCustomerReference.value = true;
                await getEntityList();
              } else {
                isLeadSourceDealer.value =
                    leadSource.SubValue.toString().toLowerCase() ==
                            'dealer'.toLowerCase()
                        ? true
                        : false;
              }
            }
            await checkHasProduct(true);
            await leadStatusReason();
            if (response['LeadStatus'] != null) {
              statusData.value = List<LeadStatusViewModel>.from(
                response['LeadStatus']
                    .map((x) => LeadStatusViewModel.fromJson(x)),
              ).toList();
            }
            var check = statusData.firstWhereOrNull(
                (element) => element.Id == lead.value.LeadStatus);
            if (check == null) {
              lead.value.LeadStatus = null;
              lead.refresh();
            }
            // lead.value.LeadStatus = status;
            // await getLeadProductById();
            KIsLoading.value = false;
            leadAssignees.refresh();
            lead.refresh();
            update();
          }
        } else {
          KIsLoading.value = false;
          showToastMessage('An Error Occur While Fetching Data!', Type: 2);
          update();
        }
      }
    } catch (ex) {
      KIsLoading.value = false;
      showToastMessage('An Error Occur While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
  }

  getDropDownData() async {
    try {
      DropdownSearch dropdownSearch = DropdownSearch();
      dropdownSearch.BranchId = KBranchId;
      dropdownSearch.OrderId = KBasicInfoId.string;
      dropdownSearch.Type = 'Lead';
      dropdownSearch.UserRole = await localStorage.getItem('userRole');

      var response = await appService.SaveData(
          'Lead', 'LoadDropDownData', dropdownSearch.toJson());
      if (response != null) {
        var allDropdownList = DropDownDataList.fromJson(response);
        leadSourceList.value = (allDropdownList.LeadSourceList ?? []);
        // productLineList.value = (allDropdownList.ProductLineList ?? []);
        customerCategoryList = (allDropdownList.CategoryList ?? []);
        customerSubCategoryList = (allDropdownList.SubCategoryList ?? []);
        leadQualityList.value = (allDropdownList.LeadQualityList ?? []);
        dealerDropDownList = (allDropdownList.DealerList ?? []);
        allReasonList = (allDropdownList.LostReasonList ?? []);
        userList.value = (allDropdownList.OwnerList ?? []);
        userList.refresh();
        leadSourceList.refresh();
        leadQualityList.refresh();
        lead.refresh();
        update();
      } else {
        throw Exception('Response is null');
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  checkHasProduct(bool fromEdit) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
      if (isTerritoryExist.value) {
        await getTerritoryList();
      } else {
        await getUserList(territoryId: lead.value.TerritoryId ?? '');
      }

      await getCategoryByProductLineId(lead.value.ProductCategoryId);
    }
    if (!fromEdit) {
      await changeProductLineStatus();
      await changeStatuslogic();
      await getAssigneeByLeadRules();
    } else {
      if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
        await clearAdditionalFields();
        additionalFieldsWidgetList.clear();
        additionalFieldsWidgetList.value = await GetAdditionalField(
          lead.value.ProductCategoryId,
          'Lead',
          lead.value.Category,
          lead.value.SubCategory,
        );
      }
    }
    if (!checkConvertCaseFieldValidation) {
      await getDynamicValidation();
    }
    await checkForTrading();

    update();
  }

  getCategoryByProductLineId(productCategoryId) async {
    try {
      if (!IsNullOrEmpty(productCategoryId)) {
        categoryList.clear();

        var tempCCList = customerCategoryList
            ?.where((element) => element.ParentId == productCategoryId)
            .toList();

        categoryList.value = tempCCList ?? <DropdownList>[];
        categoryList.refresh();
        if (categoryList.length == 1) {
          lead.value.Category = categoryList.first.Id;
        } else if (IsNullOrEmpty(lead.value.Category) &&
            !IsNullOrEmpty(KDefaultCategoryId) &&
            IsNullOrEmpty(KBasicInfoId.string)) {
          lead.value.Category = KDefaultCategoryId;
        }

        subCategoryList.clear();
        if (!IsNullOrEmpty(lead.value.Category)) {
          var tempCSCList = (customerSubCategoryList
              ?.where((element) => element.ParentId == lead.value.Category)
              .toList());

          subCategoryList.value = tempCSCList ?? <DropdownList>[];

          subCategoryList.refresh();
          if (subCategoryList.length == 1) {
            lead.value.SubCategory = subCategoryList.first.Id;
          }
        }
        update();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  changeProductLineStatus() async {
    try {
      statusData.clear();
      if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
        var response = await appService.GetDetailsWithoutId(
            'Lead',
            'GetLeadStatusById'
                "?ProcessLineId=${lead.value.ProductCategoryId ?? ''}"
                '&ProcessFor=Lead'
                '&OrderId=null'
                '&ProcessStatusType=Status'
                "&CategoryId=${lead.value.Category ?? ''}"
                "&SubCategoryId=${lead.value.SubCategory ?? ''}"
                '&IsFromList=null');
        if (response != null) {
          statusData.value = List<LeadStatusViewModel>.from(
            response.map((x) => LeadStatusViewModel.fromJson(x)),
          ).toList();
          var check = statusData.firstWhereOrNull(
              (element) => element.Id == lead.value.LeadStatus);
          if (check == null) {
            lead.value.LeadStatus = null;
            lead.refresh();
          }
        }
        if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
          await clearAdditionalFields();
          additionalFieldsWidgetList.clear();
          additionalFieldsWidgetList.value = await GetAdditionalField(
            lead.value.ProductCategoryId,
            'Lead',
            lead.value.Category,
            lead.value.SubCategory,
          );
        }
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getLeadProductById() async {
    try {
      if (KBasicInfoId.string != '') {
        var response = await appService.GetDetailsById(
            'Lead', 'GetLeadProductById', KBasicInfoId.string);
        if (response != null) {
          var responseModel = List<BillingProductListModel>.from(
              response.map((x) => BillingProductListModel.fromJson(x)));
          saveBillingProduct.value = List<BillingProductModel>.from(
              response.map((x) => BillingProductModel.fromJson(x)));

          billingProductLists = responseModel;
        }
        // update();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  // showProductPopup(index) async {
  //   var jsonValue = await Get.to(() => const SearchProductPopUp(),
  //       arguments: [lead.value.ProductCategoryId]);
  //   var returnedValues = BillingProductList.fromJson(jsonValue);
  //   billingProductLists[index].Name = returnedValues.Name;
  //   billingProductLists[index].ProductCategoryId =
  //       returnedValues.ProductCategoryId;
  //   billingProductLists[index].ProductId = returnedValues.Id;
  //   billingProductLists[index].ProductVariantId =
  //       returnedValues.ProductVariantId;
  //   billingProductLists[index].NoOfUnit = 1.00;
  //   // billingProductLists.refresh();
  //   update();
  // }

  showBusinessPopup(String? search, String? plId) async {
    if (search.isEmpty) {
      showToastMessage('Please Enter Business Name!');
      return;
    }
    showLoading.value = true;
    var result = await Get.to(() => const CustomerPopUpPage(),
        arguments: {'search': search, 'productLineId': plId});
    if (result != null) {
      await selectedNewEntity(result);
    }
    showLoading.value = false;
    update();
  }

  editProduct(index) async {
    if (KBasicInfoId.string != '') {
      List<BillingProductModel> tempList = [];
      tempList.addAll(saveBillingProduct);

      if (index == tempList.length) {
        tempList.add(BillingProductModel());
        var jsonValue =
            await Get.to(() => const SearchProductPopUp(), arguments: [
          lead.value.ProductCategoryId,
        ]);
        if (jsonValue != null) {
          var returnedValues = ProductList.fromJson(jsonValue);
          if ((saveBillingProduct.where((p0) =>
                  p0.ProductVariantId == returnedValues.ProductVariantId))
              .isEmpty) {
            tempList[index].Name = returnedValues.Name;
            tempList[index].ProductId = returnedValues.Id;
            tempList[index].ProductVariantId = returnedValues.ProductVariantId;
            tempList[index].NoOfUnit = 1.00;
            tempList[index].ItemDescription = returnedValues.Description;
            tempList[index].UnitConversionId = returnedValues.UnitConversionId;
            await Get.to(() => const ProductPage(), arguments: [
              lead.value.ProductCategoryId,
              KBasicInfoId.string,
              index,
              tempList
            ]);
          } else {
            // Get.back(result: false);
            showToastMessage(
                'The Product ${returnedValues.ProductCode} is already mentioned in Products list. Please increase the Qty in same Product only.');
            return;
          }
        }
      } else {
        await Get.to(() => const ProductPage(), arguments: [
          lead.value.ProductCategoryId,
          KBasicInfoId.string,
          index,
          tempList
        ]);
      }
      showProdLoading.value = true;
      await getLeadProductById();
      showProdLoading.value = false;
    } else {
      showToastMessage(Type: 4, 'Please Save Lead First');
      showProdLoading.value = false;
    }
  }

  deleteProduct(BillingProductModel item, index) async {
    try {
      KIsLoading.value = true;
      showProdLoading.value = true;

      saveBillingProduct.removeAt(index);
      await appService.GetDetailsById(
          'BillingProduct', 'DeleteBillingProduct', item.Id);
      showToastMessage('Deleted Successfully'.tr, Type: 1);
      await getLeadProductById();
      showProdLoading.value = false;
      KIsLoading.value = false;
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getCountryData() async {
    countryList.clear();

    var response =
        await appService.GetDetailsWithoutId('Lookup', 'GetCountryData');

    if (response != null) {
      countryList.value = List<CountryViewModel>.from(
          response.map((x) => CountryViewModel.fromJson(x)));
    }
    lead.value.Country = await localStorage.getItem('LocalCountry');
    countryList.refresh();
    update();
  }

  getCityData(talukaId) async {
    if (!IsNullOrEmpty(talukaId)) {
      cityList.clear();

      var response =
          await appService.GetDetailsById('Lookup', 'GetCityData', talukaId);

      if (response != null) {
        cityList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
    }
    update();
  }

  getStateData(countryId) async {
    try {
      if (!IsNullOrEmpty(countryId)) {
        var response = await appService.GetDetailsById(
            'Lookup', 'GetStateData', countryId);

        if (response != null) {
          stateList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    update();
  }

  getDistrictData(stateId) async {
    try {
      if (!IsNullOrEmpty(stateId) && !kHideDistrict) {
        districtList.clear();
        var response = await appService.GetDetailsById(
            'Lookup', 'GetDistrictData', '$stateId');

        if (response != null) {
          districtList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    update();
  }

  getTalukaData(districtId) async {
    try {
      if (!IsNullOrEmpty(districtId) && !kHideTaluka) {
        talukaList.clear();
        var response = await appService.GetDetailsById(
            'Lookup', 'GetTalukaData', '$districtId');

        if (response != null) {
          talukaList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    update();
  }

//save lead Code  savelead
  createProcess() async {
    KIsLoading.value = true;
    update();
    try {
      if (!await validateStatusWiseAssignee()) {
        KIsLoading.value = false;
        return;
      }

      if (!await getFormValidations(
        convertToLabalName: 'Lead',
        convertOrderFrom: 'Lead',
        convertOrderTo: '',
        validationType: 2,
        categoryId: lead.value.Category,
        subCategoryId: lead.value.SubCategory,
        status: lead.value.LeadStatus,
      )) {
        KIsLoading.value = false;
        return;
      }
      int checkCompetitorNumber = 0;
      var leadDetailsInfo = LeadDetailsInfo();
      if (reasonLost.isFalse) {
        lead.value.LostReason = null;
      }
      lead.value.BranchId = KBranchId;
      lead.value.ShippingAddress = address.value;
      leadDetailsInfo.LeadData = lead.value;
      leadDetailsInfo.Role = KUserRole;
      leadDetailsInfo.LeadAssignees?.clear();
      for (var assignee in leadAssignees) {
        var item = LeadAssignee();
        item.UserId = assignee;
        item.LeadId = KBasicInfoId.string;
        leadDetailsInfo.LeadAssignees?.add(item);
      }
      leadDetailsInfo.AdditionalFieldAnswers = saveAdditionalAnswerList;

      leadDetailsInfo.NextActivityData = null;
      leadDetailsInfo.lstOrderProcess = [];

      if (validateCompetitor != '' &&
          reasonLost.isTrue &&
          reasonDisqualified.isFalse &&
          !IsNullOrEmpty(lead.value.Id)) {
        List<String> competitorList = validateCompetitor.split(',');
        var tempProductLineList = productLineList
            .where((p0) => p0.Id == lead.value.ProductCategoryId)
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
              checkCompetitorNumber =
                  int.tryParse(x.length > 1 ? x[1] : '0') ?? 0;
            }
          }
        }
        if (checkCompetitorNumber != 0) {
          var response = await appService.GetDetailsByTwoParam(
              'Lead', 'CheckCompetitor', lead.value.Id, checkCompetitorNumber);
          if (response == false) {
            showToastMessage(
                'Please add at least $checkCompetitorNumber competitor.');
            KIsLoading.value = false;
            update();
            return;
          }
        }
      }
      var response = await appService.SaveData(
        'Lead',
        'CreateProcess',
        leadDetailsInfo.toJson(),
      );

      if (response != null) {
        lead.value.Id = response['LeadId'];
        KBasicInfoId.value = response['LeadId'];

        // Future.delayed(const Duration(milliseconds: 100), () {
        if (isFromListing == false) {
          String LeadPrefixNo =
              (lead.value.LeadPrefix ?? '') + lead.value.LeadNo.toString();
          if (IsNullOrEmpty(lead.value.CompanyName) &&
              IsNullOrEmpty(LeadPrefixNo)) {
            quickLead.value.SearchCompanyName = lead.value.ContactName;
          } else if (IsNullOrEmpty(LeadPrefixNo)) {
            quickLead.value.SearchCompanyName = lead.value.CompanyName;
          } else {
            quickLead.value.SearchCompanyName =
                '(' + LeadPrefixNo + ')' + lead.value.CompanyName.toString();
          }
          quickLead.value.Id = lead.value.Id;
          Get.back(result: quickLead.toJson());
        } else {
          showToastMessage(Type: 1, 'saveSuccessfully'.tr);
        }
        // });

        if (isEnableNextActivityPopup && !IsNullOrEmpty(KBasicInfoId.string)) {
          if (statusData
              .where((p0) =>
                  (((p0.Name ?? '').replaceAll(' ', '').toLowerCase() ==
                          'Follow up'.replaceAll(' ', '').toLowerCase()) ||
                      ((p0.Name ?? '').replaceAll(' ', '').toLowerCase() ==
                          'On Hold'.replaceAll(' ', '').toLowerCase())) &&
                  lead.value.LeadStatus == p0.Id)
              .isNotEmpty) {
            checkNextActivity();
          }
        }
        showLoading.value = true;
        await clearAllData();
        await onInitCall();
        showLoading.value = false;
        KIsLoading.value = false;
        update();
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error In Saving Data', Type: 2);
      KIsLoading.value = false;
    }
  }

  leadStatusReason() {
    try {
      reasonLost.value = false;
      reasonDisqualified.value = false;
      for (int i = 0; i < statusData.length; i++) {
        var status = statusData[i];
        reasonList.value = (allReasonList ?? [])
            .where((element) =>
                (element.SubValue ?? '').toLowerCase() ==
                    (status.Name ?? '').toLowerCase() &&
                (element.ParentId ?? '').toLowerCase() ==
                    (lead.value.ProductCategoryId ?? '').toLowerCase())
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
            (lead.value.LeadStatus ?? '').toLowerCase() ==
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
    } catch (e) {
      InsertLog(e);
    }
    reasonLost.refresh();
  }

  onCountryChange() async {
    lead.value.State = null;
    stateList.clear();
    lead.value.District = null;
    districtList.clear();
    lead.value.Taluka = null;
    talukaList.clear();
    lead.value.City = null;
    cityList.clear();
    await getStateData(lead.value.Country);
  }

  getTerritoryList() async {
    try {
      if (isTerritoryExist.value) {
        var ids = <String>[];
        var categoryIds = <String>[];
        if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
          ids.add(lead.value.ProductCategoryId ?? '');
        }

        if (!IsNullOrEmpty(lead.value.Category)) {
          categoryIds.add(lead.value.Category ?? '');
        }

        TerritorySerachViewModel obj = TerritorySerachViewModel();
        obj.ProductLineIds = ids;
        obj.CategoryIds = categoryIds;

        if (ids.isNotEmpty) {
          var getTerritory = await appService.SaveData(
              'User', 'GetTerritoryByProductLineId', obj.toJson());
          if (getTerritory != null) {
            territoryList.value = List<IDValuePair>.from(
                getTerritory.map((x) => IDValuePair.fromJson(x)));
            // if (isTerritoryReadOnly.isFalse) {
            //   lead.value.TerritoryId = null;
            //   var tempterritory = territoryList
            //       .where((p0) =>
            //           (p0.IdString ?? '').toLowerCase() ==
            //               KUserId.toLowerCase() &&
            //           IsNullOrEmpty(lead.value.TerritoryId))
            //       .toList();
            //   if (tempterritory.isNotEmpty) {
            //     var territory = tempterritory.first;
            //     if (!IsNullOrEmpty(territory.ID)) {
            //       lead.value.TerritoryId = territory.ID;
            //     }
            //   }
            // }
            if (territoryList.length == 1) {
              lead.value.TerritoryId = territoryList[0].ID;
            }
            await getUserList(territoryId: lead.value.TerritoryId);
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getUserList({String? territoryId, Function? callback}) async {
    isAssignToLoading.value = true;
    try {
      userList.clear();
      if (isTerritoryExist.isTrue && territoryId.hasValue && isDealer.isFalse) {
        if (lead.value.ProductCategoryId.hasValue) {
          var response = await appService.GetDetailsByFiveParam(
              'Common',
              'GetUserListByTerritory',
              territoryId,
              lead.value.ProductCategoryId,
              'Lead',
              KBasicInfoId.string,
              lead.value.Category);

          userList.clear();
          if (response != null) {
            userList.value = List<DropdownList>.from(
                response.map((x) => DropdownList.fromJson(x)));
            userList.refresh();
            lead.refresh();
            // if ($scope.NewLead) {
            //     $scope.Userlist = $filter('filter')($scope.CopyUserList, { IsActive: true }, true);
            // } else {
            //     $scope.Userlist = angular.copy($scope.CopyUserList)
            // }
          }
          if (callback != null) {
            callback();
          }
        }
      } else if (isDealer.isTrue) {
        var response = await appService.GetDetailsByFourParam(
          'Lead',
          'GetAssociatedUserList',
          KBasicInfoId.string,
          lead.value.ProductCategoryId,
          lead.value.Category,
          territoryId,
        );

        userList.clear();
        if (response != null) {
          userList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
          userList.refresh();
          lead.refresh();
          // if ($scope.NewLead) {
          //     $scope.Userlist = $filter('filter')($scope.CopyUserList, { IsActive: true }, true);
          // } else {
          //     $scope.Userlist = angular.copy($scope.CopyUserList)
          // }
        }
        if (callback != null) {
          callback();
        }
      } else {
        //var userList = CommonService.getUserListByProductLine(lead.value.ProductCategoryId);
        var response = await appService.GetDetailsByFourParam(
            'Common',
            'GetUsersByProductLineId',
            lead.value.ProductCategoryId,
            'Lead',
            KBasicInfoId.string,
            lead.value.Category);

        userList.clear();
        if (response != null) {
          userList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
          userList.refresh();
          lead.refresh();
          // if ($scope.NewLead) {
          //     $scope.Userlist = $filter('filter')($scope.CopyUserList, { IsActive: true }, true);
          // } else {
          //     $scope.Userlist = angular.copy($scope.CopyUserList)
          // }
        }
        if (callback != null) {
          callback();
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
    isAssignToLoading.value = false;
  }

  getTerritoryIdByLocation({String? stateId, String? cityId}) async {
    try {
      if (stateId != null) {
        var response = await appService.GetDetailsByTwoParam(
            'Territory', 'getTerritoryIdByLocation', stateId, cityId);
        if (response != null) {
          if (response != '00000000-0000-0000-0000-000000000000') {
            lead.value.TerritoryId = response;
            await getUserList(territoryId: lead.value.TerritoryId);
            lead.refresh();
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getAssigneeByLeadRules() async {
    try {
      if (!IsNullOrEmpty(lead.value.ProductCategoryId)) {
        isAssignToLoading.value = true;
        var newobj = LeadAssigneeSearch();
        newobj.ProductLineId = lead.value.ProductCategoryId;
        newobj.CategoryId = lead.value.Category;
        newobj.SubCategoryId = lead.value.SubCategory;
        newobj.StateId = lead.value.State;
        newobj.TerritoryId = lead.value.TerritoryId;
        if (lead.value.Country != null) {
          newobj.CountryId = lead.value.Country;
        } else {
          newobj.CountryId = await localStorage.getItem('LocalCountry');
        }
        newobj.CityId = lead.value.City;
        var response = await appService.SaveData(
            'Lead', 'GetAssigneeByLeadRules', newobj.toJson());

        if (response != null && response.length > 0) {
          var assignToList = <String>[];
          if (!IsNullOrEmpty(lead.value.TerritoryId) &&
              isTerritoryExist.isTrue) {
            if (!loggedInUserIsNotAssignee) {
              assignToList.add(KUserId);
            }
            for (var value in response) {
              var assign = userList.firstWhereOrNull((p0) => p0.Id == value);
              if (assign != null && assign.Id != KUserId) {
                assignToList.add(value.toLowerCase());
              }
            }
            leadAssignees.value = assignToList;
          } else {
            for (var value in response) {
              assignToList[assignToList.length] = value;
            }
            leadAssignees.value = assignToList;
          }
        } else {
          var tempAssignToList = <String>[];
          if (userList.isNotEmpty) {
            var tempAssignTo = <DropdownList>[];
            if (isDealer.isTrue) {
              if (loggedInUserIsNotAssignee) {
                tempAssignTo =
                    userList.where((p0) => p0.Id == KUserId).toList();
              }
            }
            if (isDealer.isTrue) {
              if (dealerAutoAssigned) {
                if (loggedInUserIsNotAssignee) {
                  tempAssignTo =
                      userList.where((p0) => p0.Id == KUserId).toList();
                }
              } else {
                if (userList.length == 1) {
                  tempAssignTo = userList.toList();
                } else {
                  tempAssignTo = [];
                }
              }
            }
            if (tempAssignTo.isNotEmpty) {
              tempAssignToList.add(tempAssignTo[0].Id.toString().toLowerCase());
            }
            if (entityAccountManagerId != '') {
              // ACCOUNT MANAGER ADD IN ASSIGEN TO
              tempAssignToList.add(entityAccountManagerId);
            }
          }

          if (leadAssignees.isEmpty) {
            leadAssignees.value = tempAssignToList;
            leadAssignees.refresh();
          }
        }
        // this code is for just removed leadasignee values from list if do not exist in userlist
        List<String> copyleadAssignees = [];
        copyleadAssignees.addAll(leadAssignees);
        for (String user in copyleadAssignees) {
          var userExist = userList.where((p0) => p0.Id == user).toList();
          if (userExist.isEmpty) {
            leadAssignees.remove(user);
          }
        } //end
        leadAssignees.refresh();
        lead.refresh();
        isAssignToLoading.value = false;
        update();
      }
    } catch (ex) {
      KIsLoading.value = false;
      isAssignToLoading.value = false;
      InsertLog(ex);
      update();
    }
  }

  bool checkDynamicFieldValidaion(String fieldName) {
    for (var item in fieldsToBeValidate) {
      if (item.replaceAll(' ', '').toLowerCase() ==
          fieldName.replaceAll(' ', '').toLowerCase()) {
        return true;
      }
    }

    return false;
  }

  getDynamicValidation(
      {bool convertToQuotation = false, Function? callback}) async {
    try {
      if (!IsNullOrEmpty(lead.value.LeadStatus)) {
        await applyValidations(
          appService,
          (List<String> value) {
            fieldsToBeValidate = value;
            update();
            if (callback != null) {
              callback();
            }
          },
          leadStatus: convertToQuotation ? null : lead.value.LeadStatus,
          productLineId: lead.value.ProductCategoryId,
          convertTo: convertToQuotation ? 'Quotation' : null,
          categoryId: lead.value.Category,
          subCategoryId: lead.value.SubCategory,
        );
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  checkNextActivity({Function? callback}) {
    nextActivity.value = NextActivity();
    final formKey = GlobalKey<FormBuilderState>();
    showAlertDialog('Next Activity', '',
        titleColor: Colors.black,
        content: FormBuilder(
          key: formKey,
          child: SingleChildScrollView(
            child: SizedBox(
              width: double.maxFinite,
              child: Column(children: [
                CommonDateTimePicker(
                  isMandatory: true,
                  label: 'Next Interaction Date',
                  value: nextActivity.value.NextActivityDate,
                  onChanged: (DateTime? newdate) {
                    nextActivity.value.NextActivityDate = newdate;
                  },
                  validator: (DateTime? date) {
                    if (nextActivity.value.NextActivityDate == null) {
                      return 'Next Interaction Date'.tr + 'Is Required'.tr;
                    }
                    return null;
                  },
                ),
                CommonTextField(
                  value: nextActivity.value.Remark ?? '',
                  label: 'Remark'.tr,
                  onChanged: (value) {
                    nextActivity.value.Remark = value;
                  },
                ),
              ]),
            ),
          ),
        ),
        cancelText: 'Close',
        onCancel: () {
          nextActivity.value = NextActivity();
          if (callback != null) {
            callback();
          }
        },
        confirmText: 'Save',
        onConfirm: () async {
          if (formKey.currentState!.validate()) {
            Get.back();
            KIsLoading.value = true;
            await saveNextActivity();
            if (callback != null) {
              await callback();
            }
            KIsLoading.value = false;
          }
        });
  }

  saveNextActivity() async {
    try {
      nextActivity.value.ReferenceId = KBasicInfoId.value;
      nextActivity.value.Module = 'Lead';
      var response = await appService.SaveData(
          'Order', 'SaveNextActivity', nextActivity.toJson());
      if (response == 'ok') {
        showToastMessage('Data Saved successfully.', Type: 1);
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  changeStatuslogic() {
    try {
      lead.value.LeadStatus = '';
      if (statusData.length == 1) {
        lead.value.LeadStatus = statusData[0].Id;
        lead.refresh();
      }
      if (lead.value.LeadStatus == '') {
        var listofStatus = (statusData.where((element) =>
            (element.Name.toString().replaceAll(' ', '').toLowerCase() ==
                    'New'.toLowerCase() ||
                element.Name.toString().replaceAll(' ', '').toLowerCase() ==
                    'Draft'.toLowerCase()))).toList();
        if (listofStatus.isNotEmpty) {
          lead.value.LeadStatus = listofStatus[0].Id;
        } else {
          if (statusData.isNotEmpty) {
            lead.value.LeadStatus = statusData[0].Id;
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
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

      var response = await appService.SaveData(
          'Lead', 'GetCompetitorList', searchCompetitor.toJson());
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

  onCompetitorTap(CompetitorDataListModel? competitor) async {
    try {
      var map = {
        'CompetitorId': competitor == null ? '' : competitor.Id,
        'ReferenceId': lead.value.Id ?? '',
        'ProductLineId': lead.value.ProductCategoryId ?? ''
      };
      await Get.to(() => const AddCompetitorPage(), arguments: map);
      await getCompetetiorList(callBack: (value) {
        competitorList.clear();
        competitorList.addAll(value);
        competitorList.refresh();
      });
    } catch (e) {
      InsertLog(e);
    }
  }

  getStatusRoleRights() async {
    try {
      if (!hasRole('Administrator')) {
        var response = await appService.GetDetailsByFourParam(
            'Common',
            'GetStatusRoleRights',
            lead.value.ProductCategoryId,
            lead.value.Category,
            lead.value.SubCategory,
            kOrderType);
        statusRightsList = List<StatusRoleRights>.from(
            response.map((x) => StatusRoleRights.fromJson(x)));

        await checkStatusRoleRights();
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  checkStatusRoleRights() {
    try {
      isStatusRoleRights.value = true;
      if (lead.value.LeadStatus != null) {
        var rights = statusRightsList
            .where((element) => element.Status == lead.value.LeadStatus)
            .toList();
        if (rights.isEmpty) {
          isStatusRoleRights.value = false;
        }
      }
      isStatusRoleRights.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  Future<bool> validateStatusWiseAssignee() async {
    var flag = true;
    try {
      var roleNameForStatus = '';
      var roleNameForMessage = '';
      var assigntoListWithUserRole = <DropdownList>[];
      var status = statusData
              .firstWhere(
                  (element) => element.Id == (lead.value.LeadStatus ?? ''))
              .Name ??
          '';
      // var productlinename = productLineList
      //     .firstWhere((p0) => p0.Id == (lead.value.ProductCategoryId ?? ''))
      //     .Name;
      String statusWiseAssignee =
          await localStorage.getItem('StatusWiseAssignee');

      for (var item in leadAssignees) {
        var assignee =
            userList.firstWhereOrNull((element) => element.Id == item);
        if (assignee != null) {
          assigntoListWithUserRole.add(assignee);
        }
      }

      if (!IsNullOrEmpty(statusWiseAssignee)) {
        var splitStatusWiseAssignee = <String>[];
        var totalStatusWiseAssignee = statusWiseAssignee.split(',');

        for (var statusRole in totalStatusWiseAssignee) {
          splitStatusWiseAssignee = statusRole.split(':');
          if (splitStatusWiseAssignee.isNotEmpty) {
            if (splitStatusWiseAssignee[0].trim().contains(status)) {
              roleNameForStatus = splitStatusWiseAssignee[1].trim();
              roleNameForMessage = roleNameForStatus.replaceAll(';', ' or ');
              if (leadAssignees.isNotEmpty) {
                for (var i = 0; i < assigntoListWithUserRole.length; i++) {
                  if (roleNameForStatus
                      .contains(assigntoListWithUserRole[i].UserRoles ?? '')) {
                    flag = true;
                    break;
                  } else {
                    flag = false;
                  }
                }
              } else {
                flag = false;
              }
            }
          }
        }
      }
      if (!flag) {
        showToastMessage(
            'Select Atleast One $roleNameForMessage User For Status $status');
      } else {
        flag = true;
      }
    } catch (e) {
      InsertLog(e);
      flag = false;
      showToastMessage('Error While Processing Data', Type: 2);
    }
    return flag;
  }

//for auto fill dealer drpdwn in case of Dealer user
  getDataByRole() async {
    try {
      isDealerUser = false;
      var response = await appService.GetDetailsById(
          'Order', 'GetUserIdByDealer', KUserId);
      if (response != null) {
        isDealer.value = true;
        if (leadReadOnlyForDealerUser) {
          isDealerUser = true;
        }
        await getDealerDetailsById(response);
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getDealerDetailsById(String dealerId) async {
    try {
      dealerData = CsvLead();
      var reponse = await appService.GetDetailsById(
          'Entity', 'GetDealerLoggedInDetailsById', dealerId);

      if (reponse != null) {
        var templist =
            List<CsvLead>.from(reponse.map((e) => CsvLead.fromJson(e)))
                .toList();
        if (templist.isNotEmpty) {
          dealerData = templist.first;
        }
      } else {
        showToastMessage('System did not get dealer data for Logged in User.');
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  checkPLEnable() async {
    try {
      leadEnablePL.value = true;
      String enablePL = await localStorage.getItem('EnablePL');
      if (enablePL != '' &&
          !hasRole('Administrator') &&
          !hasRights('LEAD_BASIC', 'ENABLE_PL')) {
        var splitEnablePL = [];
        var totalEnablePL = enablePL.split('|');
        for (var value in totalEnablePL) {
          splitEnablePL = value.split(':');
          if (splitEnablePL.isNotEmpty) {
            if (splitEnablePL[0].toString().toLowerCase().contains('lead')) {
              if (splitEnablePL.length > 1 && IsNullOrEmpty(splitEnablePL[1])) {
                leadEnablePL.value = true;
              } else {
                List<String> totalEnableStatus =
                    splitEnablePL[1].toString().split(',');
                if (totalEnableStatus.isNotEmpty) {
                  if (totalEnableStatus[0].toString().toLowerCase() == 'none') {
                    leadEnablePL.value = false;
                  } else {
                    leadEnablePL.value = false;
                    for (var item in totalEnableStatus) {
                      if (!leadEnablePL.value) {
                        var checkPL = statusData
                            .where((element) =>
                                element.Id == lead.value.LeadStatus &&
                                element.Name == item)
                            .toList();

                        if (checkPL.isNotEmpty) {
                          leadEnablePL.value = true;
                        }
                      }
                    }
                  }
                } else {
                  leadEnablePL.value = true;
                }
              }
            }
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    leadEnablePL.refresh();
  }

  checkForTrading() async {
    try {
      showProductTabVisible.value = false;
      if (productLineList.isNotEmpty &&
          !IsNullOrEmpty(lead.value.ProductCategoryId)) {
        var productline = productLineList
            .firstWhereOrNull((p0) => p0.Id == lead.value.ProductCategoryId);
        if (productline != null) {
          var check = forTreadingProductLine.contains(productline.Name!);
          if (check) {
            showProductTabVisible.value = true;
          }
          refreshCustomerDetailVisible.value = true;
          refreshCustomerDetailVisible.refresh();
          if (check && isDealer.isTrue) {
            await selectedNewEntity(dealerData.toJson());
            dealerUserProductLine.value = true;
          } else if (isDealer.isTrue &&
              !(dealerData.isBlank ?? false) &&
              lead.value.CompanyId == dealerData.Id) {
            await clearDealerLoggedinData();
            dealerUserProductLine.value = false;
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    refreshCustomerDetailVisible.value = false;
    refreshCustomerDetailVisible.refresh();
    dealerUserProductLine.refresh();
  }

  clearDealerLoggedinData() async {
    try {
      lead.value.ParentEntityId = null;
      lead.value.CompanyId = null;
      lead.value.CompanyName = null;
      lead.value.ContactName = '';
      lead.value.ContactNo = '';
      lead.value.AlternateNo = '';
      lead.value.Country = '';
      lead.value.City = '';
      lead.value.State = '';
      lead.value.Taluka = '';
      lead.value.District = '';
      lead.value.Address1 = '';
      lead.value.Address2 = '';
      lead.value.Zipcode = '';
      cityList.clear();
      talukaList.clear();
      districtList.clear();
      lead.value.Email = '';
      await Future.delayed(const Duration(milliseconds: 100));
      // lead.value.EntityType = '';
    } catch (e) {
      InsertLog(e);
    }
    lead.refresh();
  }

  selectedNewEntity(Map<String, dynamic> result) async {
    try {
      CsvLead item = CsvLead.fromJson(result);
      lead.value.Email = item.EmailId ?? '';
      lead.value.CompanyName = item.CustomerName ?? '';
      lead.value.ContactName = item.ContactName ?? '';
      lead.value.ContactNo = item.ContactNo ?? '';
      lead.value.CompanyId = item.Id ?? '';
      lead.value.Address1 = item.Address1 ?? '';
      lead.value.Address2 = item.Address2 ?? '';
      isSDTCLoading.value = true;
      if (!IsNullOrEmpty(item.CountryId)) {
        lead.value.Country = item.CountryId ?? '';
        await getStateData(lead.value.Country);
      }
      lead.value.State = item.StateId ?? '';
      lead.value.Taluka = item.TalukaId ?? '';
      lead.value.District = item.DistrictId ?? '';
      lead.value.City = item.CityId ?? '';
      if (!IsNullOrEmpty(lead.value.State)) {
        if (!IsNullOrEmpty(lead.value.District)) {
          await getDistrictData(lead.value.State);
        } else {
          await getCityData(lead.value.State);
        }
      }
      if (!IsNullOrEmpty(lead.value.District)) {
        await getTalukaData(lead.value.District);
        await getCityData(lead.value.District);
      }
      if (!IsNullOrEmpty(lead.value.Taluka)) {
        await getCityData(lead.value.Taluka);
      }

      if (isTerritoryReadOnly.isTrue && isTerritoryExist.isTrue) {
        await getTerritoryIdByLocation(
            stateId: lead.value.State, cityId: lead.value.City);
      }
      isSDTCLoading.value = false;
      isSDTCLoading.refresh();
      lead.value.Zipcode = item.Zipcode ?? '';
      lead.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

// #region Shipping addresses related codes
  onShippingCountryChange() async {
    address.value.State = null;
    shippingStateList.clear();
    address.value.District = null;
    shippingDistrictList.clear();
    address.value.Taluka = null;
    shippingTalukaList.clear();
    address.value.City = null;
    shippingCityList.clear();
    await getShippingStateData(address.value.Country.value);
  }

  getShippingCountryData({bool checkStateAndOthersAlso = true}) async {
    shippingCountryList.clear();

    var response =
        await appService.GetDetailsWithoutId('Lookup', 'GetCountryData');

    if (response != null) {
      shippingCountryList.value = List<CountryViewModel>.from(
          response.map((x) => CountryViewModel.fromJson(x)));
    }
    if (IsNullOrEmpty(address.value.Country)) {
      address.value.Country = await localStorage.getItem('LocalCountry');
    }
    shippingCountryList.refresh();
    if (address.value.Country.hasValue && checkStateAndOthersAlso) {
      await getShippingStateData(address.value.Country.value);
    }
    address.refresh();
    update();
  }

  getShippingStateData(String id) async {
    if (id.hasValue) {
      shippingStateList.clear();
      var response =
          await appService.GetDetailsById('Lookup', 'GetStateData', id);

      if (response != null) {
        shippingStateList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (address.value.State.hasValue) {
        if (address.value.District.hasValue) {
          await getShippingCityData(address.value.District.value);
        } else {
          await getShippingCityData(address.value.State.value);
        }
        await getShippingDistrictData(address.value.State.value);
      }
    }
    shippingStateList.refresh();
    update();
  }

  getShippingDistrictData(String id) async {
    if (id.hasValue) {
      shippingDistrictList.clear();

      var response =
          await appService.GetDetailsById('Lookup', 'GetDistrictData', id);

      if (response != null) {
        shippingDistrictList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (address.value.District.hasValue) {
        await getShippingTalukaData(address.value.District.value);
      }
    }
    shippingDistrictList.refresh();
    update();
  }

  getShippingTalukaData(String id) async {
    if (id.hasValue) {
      shippingTalukaList.clear();

      var response =
          await appService.GetDetailsById('Lookup', 'GetTalukaData', id);

      if (response != null) {
        shippingTalukaList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      if (address.value.Taluka.hasValue) {
        await getShippingCityData(address.value.Taluka.value);
      }
    }
    address.refresh();
    shippingTalukaList.refresh();
    update();
  }

  getShippingCityData(String id) async {
    if (id.hasValue) {
      shippingCityList.clear();

      var response =
          await appService.GetDetailsById('Lookup', 'GetCityData', id);

      if (response != null) {
        shippingCityList.value = List<DropdownList>.from(
            response.map((x) => DropdownList.fromJson(x)));
      }
      shippingCityList.refresh();
    }
    shippingCityList.refresh();
    update();
  }

  setCardScannedValue() {
    if (cardScannedResults.isNotEmpty) {
      for (var item in cardScannedResults) {
        if (item.FieldFor == 'Business Name') {
          lead.value.CompanyName = item.FieldName.value;
        } else if (item.FieldFor == 'Customer Name') {
          lead.value.ContactName = item.FieldName.value;
        } else if (item.FieldFor == 'Email') {
          lead.value.Email = item.FieldName.value;
        } else if (item.FieldFor == 'Contact Number') {
          lead.value.ContactNo = item.FieldName.value
              .replaceAll(' ', '')
              .replaceAll('-', '')
              .replaceAll('+91', '');
        } else if (item.FieldFor == 'Alternate Number') {
          lead.value.AlternateNo = item.FieldName.value
              .replaceAll(' ', '')
              .replaceAll('-', '')
              .replaceAll('+91', '');
        } else if (item.FieldFor == 'Address 1') {
          lead.value.Address1 = item.FieldName.value;
        } else if (item.FieldFor == 'Address 2') {
          lead.value.Address2 = item.FieldName.value;
        } else if (item.FieldFor == 'ZipCode') {
          lead.value.Zipcode = item.FieldName.value;
        } else if (item.FieldFor == 'Add To Remarks' &&
            item.FieldName.hasValue) {
          if (!lead.value.Description.hasValue) {
            lead.value.Description = item.FieldName.value;
          } else {
            lead.value.Description =
                '${lead.value.Description.value},\n ${item.FieldName.value}';
          }
        }
      }
    }
  }

// #endregion

  getEntityList() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'Order', 'GetEntityList/?EntityType=Customer&BranchId=$KBranchId');
      if (response != null) {
        entityList.value =
            List<EntityList>.from(response.map((x) => EntityList.fromJson(x)));
        for (var element in entityList) {
          element.Id = element.EntityId;
          element.Name = element.SearchCompanyName;
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      entityList.refresh();
    }
  }

  // Function to hide site address for lead
  checkShippingAddressHideForEditLead() {
    String? nameforProductLine;
    String? nameforCategoryLine;
    String? nameforSubCategoryLine;

    DropdownList? productLineItem = productLineList.firstWhereOrNull(
      (item) => item.Id == lead.value.ProductCategoryId,
    );
    if (productLineItem != null) {
      nameforProductLine = productLineItem.Name;
    }

    DropdownList? categoryItem = categoryList.firstWhereOrNull(
      (item) => item.Id == lead.value.Category,
    );
    if (categoryItem != null) {
      nameforCategoryLine = categoryItem.Name;
    }

    DropdownList? subcategoryItem = subCategoryList.firstWhereOrNull(
      (item) => item.Id == lead.value.SubCategory,
    );
    if (subcategoryItem != null) {
      nameforSubCategoryLine = subcategoryItem.Name;
    }

    var productLine = nameforProductLine;
    var category = nameforCategoryLine;
    var subCategory = nameforSubCategoryLine;

    getFlagValue? fetch = shippingAddressHidePLCCAndSCBase.firstWhereOrNull(
        (item) =>
            item.ProductLine == productLine &&
            (item.Category == category || item.Category == '') &&
            (item.SubCategory == subCategory || item.SubCategory == ''));

    if (fetch != null) {
      isHide.value = true;
      return isHideShippingAddress.value =
          false; //if value is false then it hide the shipping address.
    } else {
      return isHideShippingAddress.value = true;
    }
  }

  // function to bind shipping address with customer adddress where shipping address is hide
  bindShippingAddress() async {
    try {
      address.value.ConsigneeName = lead.value.ContactName;
      address.value.ContactNo = lead.value.ContactNo;
      address.value.AddressLine1 = lead.value.Address1;
      address.value.AddressLine2 = lead.value.Address2;
      address.value.ZipCode = lead.value.Zipcode;
      address.value.State = lead.value.State;
      address.value.City = lead.value.City;
      await getCountryData();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  checkLeadDetails() async {
    try {
      isSave.value = true;
      var response = await appService.GetDetailsByEightParam(
          'Lead',
          'CheckLeadDetails',
          KBranchId,
          lead.value.ContactName,
          lead.value.ContactNo,
          lead.value.CompanyName,
          lead.value.Email,
          kOrderType,
          lead.value.ProductCategoryId,
          lead.value.Category,
          lead.value.SubCategory);
      if (response != null) {
        if (response.isNotEmpty) {
          checkList = List<CheckLeadList>.from(response.map(
              (item) => CheckLeadList.fromJson(item as Map<String, dynamic>)));
          var valts = await Get.to(() => CreateLeadItem(items: checkList));

          if (valts != null) {
            showLoading.value = true;
            await clearAllData();
            KBasicInfoId.value = valts;
            await onInitCall();
            showLoading.value = false;
            lead.refresh();
            update();
            return isDuplicateLead.value = true;
          } else {
            return isDuplicateLead.value = true;
          }
        } else {
          return isDuplicateLead.value = false;
        }
      } else {
        return isDuplicateLead.value = false;
      }
    } catch (e) {
      InsertLog(e);
    }
  }
}
