import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/View/popup_customer_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

class EditCustomerController extends GetxController {
  // #region Decalre Variables
  final customerInfoKey = GlobalKey<FormBuilderState>();
  bool isFromListing = true,
      isCustomerPopup = true,
      isAutoGenerateCode = false,
      getNSetCurrentLocation = false;
  Rx<entity> customer = entity().obs;
  RxBool isCustomerSDTCLoading = false.obs,
      isCustomerLoading = false.obs,
      isPLCCSCLoading = false.obs,
      saveButtonRight = false.obs;

  bool validateContactNo = false, bussinessNameNotValidateBySV = false;
  late APIRepository appService;
  late Storage localStorage;
  String zipCodeValidationCountryWise = '',
      stCountry = '',
      stState = '',
      stTaluka = '',
      stDistrict = '',
      stCity = '';
  RxList<DropdownList> customerStateList = <DropdownList>[].obs,
      customerDistrictList = <DropdownList>[].obs,
      customerTalukaList = <DropdownList>[].obs,
      customerCityList = <DropdownList>[].obs,
      productLineList = <DropdownList>[].obs;
  RxList<CountryViewModel> customerCountryList = <CountryViewModel>[].obs;
  RxList<IDValuePair> groupNameList = <IDValuePair>[].obs,
      salesCommissionList = <IDValuePair>[].obs,
      accountManagerList = <IDValuePair>[].obs,
      subCategoryList = <IDValuePair>[].obs,
      categoryList = <IDValuePair>[].obs;
  List<IDValuePair> allCategoryList = [];
  List<String> alreadyExistedFields = [];

  @override
  // #endregion
  void onInit() {
    appService = APIRepository();
    localStorage = Storage();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      isFromListing = arguments['FromListing'];
      isCustomerPopup = arguments['isPopup'];
      getNSetCurrentLocation = arguments['setLocation'];
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    KIsLoading.value = true;

    customer.value.CustomerType = 'Customer';
    customer.value.EntityType = 'Customer';
    customer.value.BranchId = KBranchId;
    customer.value.IsActive = true;
    customer.value.MSME = false;
    customer.value.Salutation = 1;
    alreadyExistedFields.clear();
    checkRight();
    if (getNSetCurrentLocation) {
      getAllCategoryList();
    } else {
      await getAllCategoryList();
    }
    getCustomerGroupName();
    getProductLine();
    getSalesCommissionList();
    getAccountManagerList();

    setValueFromStorage();
    if (getNSetCurrentLocation) {
      await setLocationDataToCustomer();
    }
    getCustomerCountryData();
    customer.refresh();
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() {
    Get.delete<EditCustomerController>();
    super.onDelete();
  }

  checkRight() {
    saveButtonRight.value =
        hasRights('CUSTOMER_DETAILS', 'EDIT') || hasRole('Administrator');
    saveButtonRight.refresh();
  }

  setValueFromStorage() async {
    var check = await localStorage.getItem('AutoGenerateCode');
    if (check == 'true') {
      isAutoGenerateCode = true;
      customer.value.IsAutogenerateCode = true;
    } else {
      isAutoGenerateCode = false;
      customer.value.IsAutogenerateCode = false;
    }
    zipCodeValidationCountryWise =
        await localStorage.getItem('ZipCodeValidationCountryWise');
    String cookiesStringValue = '';
    cookiesStringValue = await localStorage.getItem('ValidateContactNo');
    validateContactNo = false;
    if (cookiesStringValue.hasValue &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      validateContactNo = true;
    }
  }

  showBusinessPopup(String? search) async {
    try {
      KIsLoading.value = true;
      isCustomerLoading.value = true;
      var result =
          await Get.to(() => const CustomerPopUpPage(), arguments: search);
      if (result != null) {
        CsvLead item = CsvLead.fromJson(result);
        customer.value = entity.fromJson(result);
        customer.value.EntityName = item.CustomerName ?? '';

        customer.value.City = item.CityId ?? '';
        customer.value.District = item.DistrictId ?? '';
        customer.value.Taluka = item.TalukaId ?? '';
        customer.value.Country = item.CountryId ?? '';
        customer.value.State = item.StateId ?? '';
        await getCustomerStateData(item.CountryId);
        kProductline = item.ProductLineId ?? '';
        // checkHasProduct(order.value.ProductLineId, true);
      }
      customer.refresh();
      isCustomerLoading.value = false;
      KIsLoading.value = false;
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

// #region Customer's Location related methods

  setLocationDataToCustomer() async {
    try {
      List<AddressComponent> addressComponents = [];
      var finalPosition = await getLocation(getaddress: false);
      if (finalPosition != null) {
        Dio dio = Dio();
        var mapApi = await localStorage.getItem('GoogleAPIKeyForMobileAPP');
        String url =
            'https://maps.googleapis.com/maps/api/geocode/json?latlng=${finalPosition.latitude},${finalPosition.longitude}&key= $mapApi';
        var response = await dio.get(url);
        if (response.statusCode == 200) {
          if (response.data != null) {
            if (response.data['status'] == 'OK') {
              if (response.data['results'] != null &&
                  response.data['results'] != '') {
                if (response.data['results'][0] != null) {
                  if (response.data['results'][0]['formatted_address'] !=
                      null) {
                    customer.value.Address1 =
                        response.data['results'][0]['formatted_address'];
                    customer.value.FullAddress =
                        response.data['results'][0]['formatted_address'];
                  }
                  addressComponents = List<AddressComponent>.from(response
                      .data['results'][0]['address_components']
                      .map((e) => AddressComponent.fromJson(e)));

                  for (AddressComponent item in addressComponents) {
                    if ((item.types ?? []).contains('country')) {
                      stCountry = item.long_name ?? '';
                    }
                    if ((item.types ?? [])
                        .contains('administrative_area_level_1')) {
                      stState = item.long_name ?? '';
                    }
                    if ((item.types ?? [])
                        .contains('administrative_area_level_3')) {
                      stCity = item.long_name ?? '';
                    }
                    if ((item.types ?? []).contains('postal_code')) {
                      customer.value.Zipcode = item.long_name ?? '';
                    }
                  }
                }
              }
            }
          }
        }
      }
      customer.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  String getNSetValue(List list, String matchStr) {
    String value = '';
    var country = list.firstWhereOrNull(
        (element) => (element.types ?? []).contains(matchStr));
    if (country != null) {
      value = country.longName ?? '';
    }
    return value;
  }

  String treamtheString(String? str) {
    return (str ?? '').toLowerCase().replaceAll(' ', '');
  }

  getCustomerCountryData() async {
    try {
      customerCountryList.clear();

      var response =
          await appService.GetDetailsWithoutId('Lookup', 'GetCountryData');

      if (response != null) {
        customerCountryList.value = List<CountryViewModel>.from(
            response.map((x) => CountryViewModel.fromJson(x)));
      }
      if (stCountry != '') {
        var lst = customerCountryList.firstWhereOrNull((element) =>
            treamtheString(element.Name).contains(treamtheString(stCountry)));
        if (lst != null) customer.value.Country = lst.Id;
      } else {
        customer.value.Country = await localStorage.getItem('LocalCountry');
      }
      customerCountryList.refresh();
      if (customer.value.Country.hasValue) {
        await getCustomerStateData(customer.value.Country);
      }
      customer.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  getCustomerStateData(String? countryId) async {
    try {
      if (countryId.hasValue) {
        var response = await appService.GetDetailsById(
            'Lookup', 'GetStateData', countryId);

        if (response != null) {
          customerStateList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
        if (stState != '') {
          var lst = customerStateList.firstWhereOrNull((element) =>
              treamtheString(element.Name).contains(treamtheString(stState)));
          if (lst != null) customer.value.State = lst.Id;
        }

        if (customer.value.State.hasValue) {
          if (customer.value.District.hasValue) {
            await getCustomerCityData(customer.value.District);
          } else {
            await getCustomerCityData(customer.value.State);
          }
          await getCustomerDistrictData(customer.value.State);
        }
      }
      customerStateList.refresh();
      customer.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  getCustomerDistrictData(String? stateId) async {
    try {
      if (stateId.hasValue) {
        customerDistrictList.clear();

        var response = await appService.GetDetailsById(
            'Lookup', 'GetDistrictData', '$stateId');

        if (response != null) {
          customerDistrictList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
        if (stDistrict != '') {
          var lst = customerDistrictList.firstWhereOrNull((element) =>
              treamtheString(element.Name)
                  .contains(treamtheString(stDistrict)));
          if (lst != null) customer.value.District = lst.Id;
        }
        if (customer.value.District.hasValue) {
          await getCustomerTalukaData(customer.value.District);
        }
      }
      customerDistrictList.refresh();
      customer.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  getCustomerTalukaData(String? districtId) async {
    try {
      if (districtId.hasValue) {
        customerTalukaList.clear();

        var response = await appService.GetDetailsById(
            'Lookup', 'GetTalukaData', '$districtId');

        if (response != null) {
          customerTalukaList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
        if (stTaluka != '') {
          var lst = customerTalukaList.firstWhereOrNull((element) =>
              treamtheString(element.Name).contains(treamtheString(stTaluka)));
          if (lst != null) customer.value.Taluka = lst.Id;
        }
        if (customer.value.Taluka.hasValue) {
          await getCustomerCityData(customer.value.Taluka);
        }
      }
      customerTalukaList.refresh();
      customer.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  getCustomerCityData(String? talukaId) async {
    try {
      if (talukaId.hasValue) {
        customerCityList.clear();

        var response =
            await appService.GetDetailsById('Lookup', 'GetCityData', talukaId);

        if (response != null) {
          customerCityList.value = List<DropdownList>.from(
              response.map((x) => DropdownList.fromJson(x)));
        }
        if (stCity != '') {
          var lst = customerCityList.firstWhereOrNull((element) =>
              treamtheString(element.Name).contains(treamtheString(stCity)));
          if (lst != null) customer.value.City = lst.Id;
        }
      }
      customerCityList.refresh();
      customer.refresh();
      update();
    } catch (e) {
      InsertLog(e);
    }
  }

  onCustomerCountryChange() async {
    try {
      customer.value.State = null;
      customerStateList.clear();
      customer.value.District = null;
      customerDistrictList.clear();
      customer.value.Taluka = null;
      customerTalukaList.clear();
      customer.value.City = null;
      customerCityList.clear();
      await getCustomerStateData(customer.value.Country);
    } catch (e) {
      InsertLog(e);
    }
  }

// #endregion

  getCustomerGroupName() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=CustomerGroupName');
      if (response != null) {
        groupNameList.value = List<IDValuePair>.from(
            response.map((e) => IDValuePair.fromJson(e)));
        groupNameList.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getProductLine() async {
    try {
      var productLines =
          json.decode(await localStorage.getItem('UserProductLines'));

      if (productLines != null && productLines.length > 0) {
        productLineList.value = List<DropdownList>.from(
            productLines.map((x) => DropdownList.fromJson(x)));
      }
      productLineList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getAllCategoryList() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Category');
      if (response != null) {
        allCategoryList = List<IDValuePair>.from(
            response.map((e) => IDValuePair.fromJson(e)));
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  onChangeProductLine() {
    KIsLoading.value = true;
    isPLCCSCLoading.value = true;
    try {
      customer.value.CustomerCategoryId = null;
      categoryList.clear();
      customer.value.CustomerSubCategoryId = null;
      subCategoryList.clear();
      for (var productLineId in customer.value.ProductLineIdList ?? []) {
        categoryList.addAll(allCategoryList
            .where((element) => element.ParentId == productLineId)
            .toList());
      }
    } catch (e) {
      InsertLog(e);
    }

    isPLCCSCLoading.value = false;
    KIsLoading.value = false;
    categoryList.refresh();
    update();
  }

  onCategoryChange(IDValuePair val) {
    subCategoryList.clear();
    KIsLoading.value = true;
    isPLCCSCLoading.value = true;
    try {
      customer.value.CustomerCategoryId = val.Id;
      subCategoryList.addAll(allCategoryList
          .where((element) => element.ParentId == val.Id)
          .toList());
    } catch (e) {
      InsertLog(e);
    }

    isPLCCSCLoading.value = false;
    KIsLoading.value = false;
    subCategoryList.refresh();
    update();
    return null;
  }

  getSalesCommissionList() async {
    try {
      salesCommissionList.clear();
      var response = await appService.GetDetailsWithoutId(
          'SalesCommission', 'GetSalesCommissionList');
      if (response != null) {
        salesCommissionList.value = List<IDValuePair>.from(
            response.map((e) => IDValuePair.fromJson(e)));
        salesCommissionList.refresh();
        if (salesCommissionList.isNotEmpty) {
          var response1 = await appService.GetDetailsById(
              'SalesCommission', 'GetDefaultCommissionId', 'Customer');
          if (response1 != null) {
            customer.value.SalesCommissionId = response1;
          }
        }
      }
      salesCommissionList.refresh();
      customer.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getAccountManagerList() async {
    try {
      var response = await appService.GetDetailsById(
          'User', 'GetCustomerTaskUserList', customer.value.Id);
      accountManagerList.value =
          List<IDValuePair>.from(response.map((e) => IDValuePair.fromJson(e)));
      accountManagerList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  saveEntity() async {
    try {
      KIsLoading.value = true;
      // if (!isAutoGenerateCode) customer.value.EntityCode = null;
      if (customer.value.Id == null && isAutoGenerateCode) {
        customer.value.EntityCode = null;
      }
      if (customer.value.ProductLineIdList != null &&
          customer.value.ProductLineIdList!.isNotEmpty) {
        customer.value.ProductLines ??= [];
        customer.value.ProductLines!.clear();
        for (var id in customer.value.ProductLineIdList ?? []) {
          var item = EntityProductLines();
          item.ProductLineId = id;
          customer.value.ProductLines!.add(item);
        }
      }
      var response = await appService.SaveData(
          'Entity', 'SaveEntityData', customer.toJson());
      if (response != null) {
        if (response['EntityExists']) {
          for (var item
              in '${response['EntityExistsField'] ?? ""}'.split(',')) {
            alreadyExistedFields.add(item);
          }
          customerInfoKey.currentState!.validate();
          showToastMessage(
              '${response['EntityExistsField'] ?? ""} already exists in the system');
        } else {
          customer.value.Id = response['Id'];
          customer.value.EntityCode = response['EntityPrefixNo'];
          customer.refresh();
          alreadyExistedFields.clear();
          if (isFromListing == false) {
            Get.back(result: customer.toJson());
          }
          showToastMessage('Customer Saved Successfully!', Type: 1);
        }
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Saving Data', Type: 2);
    }
    KIsLoading.value = false;
  }
}
