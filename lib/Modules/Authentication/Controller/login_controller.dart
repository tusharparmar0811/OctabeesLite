// ignore_for_file: file_names

import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';

class LogInController extends GetxController {
  int httpTypeCheck = 0;
  var apiURL = '';
  var biURL = '';
  RxString tenantCode = ''.obs;
  var changedTenant = '';
  var storage = Storage();
  bool autoFillValues = false;
  TextEditingController userNameController = TextEditingController();

  RxString imagePath =
      'https://test.octabees.com/Content/Images/Test/logo.png'.obs;

  @override
  void onInit() {
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      autoFillValues = arguments['AutoFillValues'] ?? false;
    }
    super.onInit();
  }

  @override
  void onReady() {
    doAutoFillForLogin();
    super.onReady();
  }

  void onDispose() async {
    apiURL = '';
    biURL = '';
    tenantCode = ''.obs;
    changedTenant = '';
    super.dispose();
  }

  doAutoFillForLogin() async {
    if (autoFillValues) {
      //checking the Companycode is set if isnt then do it for automatic login
      if (KTenantCode.isEmpty) {
        KTenantCode = await storage.getItem('TenantCode');
        tenantCode.value = KTenantCode;
      }
      if (KURL.isEmpty) {
        KURL = await storage.getItem('TenantAPIURL');
      }
      if (KTenantId.isEmpty) {
        KURL = await storage.getItem('TenantId');
      }
      var userName = await storage.getItem('UserName');
      userNameController.text = userName;
    }
  }

  setLogo() async {
    //this method is used for the set logo's path
    imagePath.value = await storage.getItem('LogoPath');
    if (KURL.isEmpty) {
      KURL = await storage.getItem('TenantAPIURL');
    }
    imagePath.value = KURL + imagePath.toString();
    KIsLoading.value = false;
    update();
  }

  checkTenantAvailability(bool flag, String tenantCode) {
    if (tenantCode.isEmpty) {
      throw ErrorDescription('TenantCode not found');
    }
    if (flag != true) {
      httpTypeCheck = 2;
    } else {
      httpTypeCheck = 1;
    }
    // var tenantCodeList = ['redington', 'crmtest', 'devcrm', 'sample'];
    // if (tenantCodeList.contains(tenantCode.toLowerCase())) {
    //   httpTypeCheck = 2;
    // }

    apiURL = '$tenantCode.octabees.com/';
    if (tenantCode.toLowerCase() == 'sample') {
      changedTenant = 'Redington';
    } else if (tenantCode.toLowerCase() == 'jaksontest') {
      changedTenant = 'jakson';
    } else if (tenantCode.toLowerCase() == 'everrenewmaster') {
      changedTenant = 'everrenew';
    } else if (tenantCode.toLowerCase() == 'crmtestjakson') {
      changedTenant = 'jakson';
      apiURL = 'crmtest.jakson.com/';
    } else if (tenantCode.toLowerCase() == 'jakson') {
      changedTenant = 'jakson';
      apiURL = 'crm.jakson.com/';
    } else if (tenantCode.toLowerCase() == 'jakson8086') {
      changedTenant = 'jakson';
      apiURL = 'devcrm.jakson.com:8086/';
    } else {
      if (tenantCode.replaceAll(' ', '').contains('192.168.29')) {
        changedTenant = 'localhost';
        httpTypeCheck = 1;
        apiURL = '$tenantCode:80/';
      } else if (kReleaseMode == false) {
        if (tenantCode.toLowerCase() == 'niraj') {
          changedTenant = 'localhost';
          httpTypeCheck = 1;
          apiURL = '192.168.29.31:8086/';
        }
        
        if (tenantCode.toLowerCase() == 'localhost') {
          httpTypeCheck = 1;
          apiURL = '192.168.29.33:57786/';
        }

        if (tenantCode.toLowerCase() == 'iis') {
          changedTenant = 'localhost';
          httpTypeCheck = 1;
          apiURL = '192.168.1.5:8085/';
        }
      }
    }
  }

  Future<String?> getTenantURL(tenantCode) async {
    try {
      var dio = Dio();
      dio.options.headers['Content-Type'] = 'application/json; charset=utf-8';
      dio.options.headers['IsFromMobileApp'] = true;
      dio.options.receiveDataWhenStatusError = true;
      dio.options.connectTimeout = const Duration(seconds: 5);
      dio.options.followRedirects = false;
      dio.options.maxRedirects = 0;

      var response = await dio.get(
        'https://notification.octabees.com/api/Common/GetTenantURL?TenantCode=$tenantCode',
        options: Options(
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      if (response.statusCode == STATUS_OK && response.data != null) {
        return response.data.toString();
      } else {
        return null;
      }
    } catch (e) {
      showToastMessage('Error While Connecting Server');
    }
    return null;
  }

  checkTenant(flag, tenantCode) async {
    try {
      tenantCode = tenantCode.toString().trim();
      String? checkURL = await getTenantURL(tenantCode);
      changedTenant = tenantCode;
      if (checkURL.isEmpty) {
        await checkTenantAvailability(flag, tenantCode);
        apiURL = '${httpTypeCheck == 1 ? "http://" : 'https://'}$apiURL';
      } else {
        apiURL = checkURL.value.trim();
      }
      if (apiURL[apiURL.length - 1] != '/') {
        apiURL = '$apiURL/';
      }
      var url =
          '${apiURL}api/Common/CheckTenantAvailable?TenantCode=$changedTenant';
      var dio = Dio();
      dio.options.headers['Content-Type'] = 'application/json; charset=utf-8';
      dio.options.headers['IsFromMobileApp'] = true;
      dio.options.receiveDataWhenStatusError = true;
      dio.options.connectTimeout = const Duration(seconds: 5);
      dio.options.followRedirects = false;
      dio.options.maxRedirects = 0;

      var response = await dio.get(
        url,
        options: Options(
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      if (response.statusCode != STATUS_OK) {
        if (httpTypeCheck == 2) {
          httpTypeCheck = 1;
          await checkTenant(true, tenantCode);
        } else {
          showToastMessage(
            'You are unauthorized to access the system. Please make sure that you have entered correct Company Code.',
            Type: 2,
          );
        }
      }
      if (response.statusCode == STATUS_OK) {
        if (response.data != null) {
          var res = LoginResponseViewModel.fromJson(response.data);
          var storage = Storage();
          // storage.setLocalStorage('TenantId', res.TenantId ?? '');
          await storage.setItem('LogoPath', res.LogoPath ?? '');

          await storage.setItem('TenantAPIURL', apiURL.toString());
          storage.setItem('TenantBIURL', biURL.toString());
          await storage.setItem('TenantCode', changedTenant);
          KTenantId = res.TenantId ?? '';
          KTenantCode = changedTenant;
          KIsLoading.value = false;
          Get.toNamed(Routes.UserLocationMessage);
          // Get.toNamed(Routes.LOGIN);
        } else {
          showToastMessage(
            'Opps! Please try again',
            Type: 2,
          );
          // Get.offAndToNamed('/CompanyCode');
        }
      }
    } on DioException catch (ex) {
      if (ex.message.value.contains('Failed host lookup')) {
        showToastMessage(
          'Company Code <b>$tenantCode</b> is incorrect',
          Type: 3,
        );
      } else {
        if (httpTypeCheck == 2) {
          httpTypeCheck = 1;
          await checkTenant(true, tenantCode.toString().trim());
        } else {
          if (ex.type == DioExceptionType.connectionTimeout) {
            showToastMessage(
                'Currently, <b>$tenantCode</b> is unavailable or it is being upgraded.',
                Type: 3);
          } else {
            log(ex.toString());

            showToastMessage(
              'You are unauthorized to access the system. Please make sure that you have entered correct Company Code.',
              Type: 2,
            );
          }
          KIsLoading.value = false;
        }
      }
    } catch (ex) {
      showToastMessage('Error while fetching data from server');
      KIsLoading.value = false;
    }
  }

  login(
    bool flag,
    String email,
    String password, {
    bool fromSplashscreen = false,
  }) async {
    try {
      var storage = Storage();
      if (apiURL == '') {
        apiURL = await storage.getItem('TenantAPIURL');
      }
      if (tenantCode.isEmpty) {
        tenantCode.value = await storage.getItem('TenantCode');
      }
      if (apiURL == '') {
        await checkTenantAvailability(flag, tenantCode.string);
      }
      if (KTenantId == '') {
        KTenantId = await storage.getItem('TenantId');
      }

      var dio = Dio();
      dio.options.receiveDataWhenStatusError = true;
      dio.options.connectTimeout = const Duration(seconds: 5);
      dio.options.followRedirects = false;
      dio.options.maxRedirects = 0;
      dio.options = BaseOptions(
          receiveDataWhenStatusError: true,
          receiveTimeout: const Duration(minutes: 1),
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
            'TenantId': KTenantId,
            'IsFromMobileApp': true,
          });
      email = email.toString().trim();
      final Map<String, String> bodyParams = {
        'UserName': email,
        'Password': password,
        'grant_type': 'password',
      };
      var response = await dio.post(
        '${apiURL}Token',
        data: bodyParams,
      );

      if (response.statusCode != STATUS_OK) {
        if (httpTypeCheck == 1) {
          httpTypeCheck = 2;
          await login(true, email, password);
        } else {
          // response.data.printError();
          throw Exception(DioException);
        }
      }
      if (response.statusCode == STATUS_OK) {
        await storage.setItem('UserName', email);
        await storage.setItem('Password', password);
        TextInput.finishAutofillContext();
        var decodedResponse = response.data;
        log(decodedResponse.toString());
        await setLocalStorageToMobile(decodedResponse, storage, apiURL);
        await saveNotificationToken(islogin: true);
        KIsLoading.value = false;
        Get.toNamed(Routes.LAYOUT);
      }
    } on DioException catch (ex) {
      log(ex.response.toString());
      if (ex.response != null) {
        if (ex.response!.data is! String &&
            ex.response!.data['error_description'] != null &&
            ex.response!.data['error_description'] != '') {
          if (!fromSplashscreen) {
            showToastMessage(
              ex.response!.data['error_description'],
              Type: 2,
            );
          } else {
            throw ex.response!.data['error_description'];
          }
          return false;
        }
      }
      if (httpTypeCheck == 1) {
        httpTypeCheck = 2;
        await login(true, email, password);
      } else {
        if (!fromSplashscreen) {
          showToastMessage(
            'User Name or Password Is Incorrect',
            Type: 2,
          );
        } else {
          throw 'User Name or Password Is Incorrect';
        }
      }
      KIsLoading.value = false;
    }
    // on Exception catch (ex) {
    //   InsertLog(ex);
    // }
  }
}

// set all tokens from here
setLocalStorageToMobile(kJSON, Storage storage, String apiURL,
    {bool checkRight = true}) async {
  // #region set params for API call and then get the Rights
  try {
    KLoginHistoryId = kJSON['LoginHistoryId'] ?? '';
    KToken = "${kJSON["token_type"] ?? ''} ${kJSON["access_token"] ?? ''}";
    KTimezoneId = kJSON['TimezoneId'] ?? '';
    KUserRole = kJSON['userRole'] ?? '';
    List<dynamic> userRole = jsonDecode(KUserRole);
    KUserRole = userRole.join(',');
    KUserId = kJSON['userId'] ?? '';
    KUserId = KUserId.toLowerCase();
    KURL = apiURL.toString();
    KTenantId = kJSON['TenantId'] ?? '';
    KDefaultProductLineId = kJSON['DefaultProductLineId'] ?? '';
    KDefaultCategoryId = kJSON['DefaultCategoryId'] ?? '';
    await checkAndUpdatePath(kJSON);
    if (checkRight) {
      await getRightsByUserRole();
      await getModuleDetails();
    } else {
      await setModuleHideAndRoleRights(storage);
    }
    // #endregion
    kDisplayName = kJSON['displayName'] ?? '';
    await storage.setItem('jsonFlags', json.encode(kJSON));
    await storage.setItem('TenantAPIURL', apiURL.toString());
    await storage.setItem('TenantId', KTenantId);
    await storage.setItem('token', KToken);
    await storage.setItem('refresh_token', "${kJSON["refresh_token"] ?? ''}");
    await storage.setItem('TokenExpire', kJSON['.expires']);
    await storage.setItem('userRole', kJSON['userRole'] ?? '');
    await storage.setItem('userId', kJSON['userId'] ?? '');
    await storage.setItem('LoginHistoryId', kJSON['LoginHistoryId'] ?? '');
    await storage.setItem('UserActivityLog', kJSON['UserActivityLog'] ?? '');
    await storage.setItem('TimezoneId', kJSON['TimezoneId'] ?? '');
    await storage.setItem('DynamicLabel', kJSON['DynamicLabel'] ?? '');
    await storage.setItem('UserProductLines', kJSON['UserProductLines'] ?? '');
    await storage.setItem('LocalCountry', kJSON['LocalCountry'] ?? '');
    await storage.setItem(
        'GoogleAPIKeyForMobileAPP', kJSON['GoogleAPIKeyForMobileAPP'] ?? '');
    await storage.setItem(
        'IsInternationBusiness', kJSON['SystemSettings'] ?? '');
    await storage.setItem(
        'MediaApplicableExtensions', kJSON['MediaApplicableExtensions'] ?? '');
    await storage.setItem('DocumetApplicableExtensions',
        kJSON['DocumetApplicableExtensions'] ?? '');
    await storage.setItem(
        'MOBExpensePhotoMaxHeight', kJSON['MOBExpensePhotoMaxHeight'] ?? '');
    await storage.setItem('IsTerritoryExist', kJSON['IsTerritoryExist'] ?? '');
    await storage.setItem('AllowBillingLocationWiseLead',
        kJSON['AllowBillingLocationWiseLead'] ?? '');
    await storage.setItem(
        'ValidateContactNo', kJSON['ValidateContactNo'] ?? '');
    await storage.setItem('HideFields', kJSON['HideFields'] ?? '');
    await storage.setItem(
        'ValidateCompetitor', kJSON['ValidateCompetitor'] ?? '');
    await storage.setItem(
        'EnableNextActivityPopup', kJSON['EnableNextActivityPopup'] ?? '');
    await storage.setItem('ZipCodeValidationCountryWise',
        kJSON['ZipCodeValidationCountryWise'] ?? '');
    await storage.setItem(
        'IsTerritoryReadOnly', kJSON['IsTerritoryReadOnly'] ?? '');
    await storage.setItem(
        'QuotationLabelName', kJSON['QuotationLabelName'] ?? '');
    await storage.setItem(
        'OnlySingleAssignTo', kJSON['OnlySingleAssignTo'] ?? '');
    await storage.setItem('QtyDecimalPoint', kJSON['QtyDecimalPoint'] ?? '');
    await storage.setItem('DecimalPoint', kJSON['DecimalPoint'] ?? '');
    await storage.setItem('CustomerSubCategoryMandatory',
        kJSON['CustomerSubCategoryMandatory'] ?? '');
    await storage.setItem('IsDiscountApply', kJSON['IsDiscountApply'] ?? '');
    await storage.setItem(
        'IsIncTaxCalculation', kJSON['IsIncTaxCalculation'] ?? '');
    await storage.setItem('CustomProductFieldNamesWithTokens',
        kJSON['CustomProductFieldNamesWithTokens'] ?? '');
    await storage.setItem(
        'LabelForGSTNumber', kJSON['LabelForGSTNumber'] ?? '');
    await storage.setItem('ShowTDSAndTCS', kJSON['ShowTDSAndTCS'] ?? '');
    await storage.setItem(
        'ExtraChargeMandatory', kJSON['ExtraChargeMandatory'] ?? '');
    await storage.setItem(
        'StatusForCloseComplaint', kJSON['StatusForCloseComplaint'] ?? '');
    await storage.setItem('ExpiryDate', kJSON['ExpiryDate'] ?? '');
    await storage.setItem(
        'CheckExpensePOwithCOAmt', kJSON['CheckExpensePOwithCOAmt'] ?? '');
    await storage.setItem(
        'IsStatusDependencyEnable', kJSON['IsStatusDependencyEnable'] ?? '');
    await storage.setItem(
        'EnableReadonlyScreens', kJSON['EnableReadonlyScreens'] ?? '');
    await storage.setItem('CurrencyFormat', kJSON['CurrencyFormat'] ?? '');
    await storage.setItem(
        'EditableOrderNumber', kJSON['EditableOrderNumber'] ?? '');
    await storage.setItem(
        'IsUserTrackingEnable', kJSON['IsUserTrackingEnable'] ?? '');
    await storage.setItem(
        'IsTrackingEnablefortheUser', kJSON['IsTrackingEnablefortheUser']);
    await storage.setItem(
        'TrackingTimeLimit', kJSON['TrackingTimeLimit'] ?? '');
    await storage.setItem(
        'HideShowSubProject', kJSON['HideShowSubProject'] ?? '');
    await storage.setItem('AutoGenerateCode', kJSON['AutoGenerateCode'] ?? '');
    await storage.setItem(
        'ReadOnlyForDealerUser', kJSON['ReadOnlyForDealerUser'] ?? '');
    await storage.setItem(
        'CreateCOforDealer', kJSON['CreateCOforDealer'] ?? '');
    await storage.setItem('DealerSelectionInComplaints',
        kJSON['DealerSelectionInComplaints'] ?? '');
    await storage.setItem(
        'AllowZeroRateInProducts', kJSON['AllowZeroRateInProducts'] ?? '');
    await storage.setItem('ExpenseUploadBillMandatory',
        kJSON['ExpenseUploadBillMandatory'] ?? '');
    await storage.setItem(
        'DefaultBranchCurrency', kJSON['DefaultBranchCurrency'] ?? '');
    await storage.setItem(
        'DisableExternalUpload', kJSON['DisableExternalUpload'] ?? '');
    await storage.setItem(
        'StatusWiseAssignee', kJSON['StatusWiseAssignee'] ?? '');
    await storage.setItem(
        'StatusWiseAssignee_Order', kJSON['StatusWiseAssignee_Order'] ?? '');
    await storage.setItem('DynamicFormSaveOnTaskCompletion',
        kJSON['DynamicFormSaveOnTaskCompletion'] ?? '');
    await storage.setItem(
        'HideShowTaskComplete', kJSON['HideShowTaskComplete'] ?? '');
    await storage.setItem('ForTreading', kJSON['ForTreading'] ?? '');
    await storage.setItem(
        'LoggedInUserIsNotAssignee', kJSON['LoggedInUserIsNotAssignee'] ?? '');
    await storage.setItem('EnablePL', kJSON['EnablePL'] ?? '');
    await storage.setItem(
        'DealerAutoAssgined', kJSON['DealerAutoAssgined'] ?? '');
    await storage.setItem('BillingInventoryWiseApproval',
        kJSON['BillingInventoryWiseApproval'] ?? '');
    await storage.setItem('ValidateExpenseDescription',
        kJSON['ValidateExpenseDescription'] ?? '');
    await storage.setItem('IsTextProductDescriptionEnable',
        kJSON['IsTextProductDescriptionEnable'] ?? '');
    await storage.setItem(
        'SimplifyOrderSegmentWise', kJSON['SimplifyOrderSegmentWise'] ?? '');
    await storage.setItem('IsMultipleTenant', kJSON['IsMultipleTenant'] ?? '');
    await storage.setItem(
        'DefaultProductLineId', kJSON['DefaultProductLineId'] ?? '');
    await storage.setItem(
        'HideSiteAddressInLead', kJSON['HideSiteAddressInLead'] ?? '');
    await storage.setItem('IsMandatoryStoreDriverNameVehicleNo',
        kJSON['IsMandatoryStoreDriverNameVehicleNo'] ?? '');
    await storage.setItem(
        'DefaultCategoryId', kJSON['DefaultCategoryId'] ?? '');
    await storage.setItem('Dummy', kJSON['dummy'] ?? '');
    await storage.setItem(
        'ChatApplicationDetails', kJSON['ChatApplicationDetails'] ?? '');
    await storage.setItem('CreateNewTaskWhileCompletingCurrentTask',
        kJSON['CreateNewTaskWhileCompletingCurrentTask'] ?? '');
    await storage.setItem('EnableOctaAIAccess',
        kJSON['EnableOctaAIAccess'] ?? '');
  } catch (e) {
    showToastMessage('Error While Seting Up Application');
  }
}
