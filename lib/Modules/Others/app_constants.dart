// ignore_for_file: non_constant_identifier_names, constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../all_models.dart';

// color for apps
const Color kMandatoryColor = Colors.red;

const int STATUS_OK = 200;
const int STATUS_BAD_REQUEST = 400;
const int STATUS_NOT_AUTHORIZED = 403;
const int STATUS_NOT_FOUND = 404;
const int STATUS_INTERNAL_ERROR = 500;

// #region User based configuration set on time of login as well as reinit the app
String KURL = '';
String KBIURL = '';
String KTenantId = '';
String KTenantCode = '';
String KToken = '';
String KTimezoneId = '';
String KUserRole = '';
String KUserId = '';
String KBranchId = '';
String KDefaultProductLineId = '';
String KDefaultCategoryId = '';
// #endregion

// #region this are the page specific variables changes page to page
RxString KBasicInfoId = ''.obs;
RxString KJobId = ''.obs;
RxString KProjectId = ''.obs; // this is used in materials tab
RxBool KIsLoading = false.obs;
String kProductline = '';
String kOrderType = '';
String kContractorId = '';
// #endregion
// #region this are the commonly defined for whole system it will setup on the layoutcontroller
// #region common defined label for system
RxString kQuotationName = ('Quotation'.tr).obs;
String kCountryLable = 'Country'.tr;
String kStateLable = 'State'.tr;
String kDistrictLable = 'District'.tr;
String kTalukaLable = 'Taluka'.tr;
String kCityLable = 'City'.tr;
String kZipCode = 'Zip Code'.tr;
String kLabelGSTNumber = 'GST Number'.tr;
// #endregion
// #region some config for international clients
bool kHideDistrict = false;
bool kHideTaluka = false;
bool kIsInternationBusiness = false;
bool kIsTextProductDescriptionEnable = false;
// #endregion
// late bool kIsAdmin = false;
bool kFromCustomerPortal = false;
List<DropdownList> kCurrencyList = <DropdownList>[];
List<BillingCompanyListModel> kBillingCompanyList = <BillingCompanyListModel>[];
List<IDValuePair> kUnitOfMeasurementList = <IDValuePair>[],
    kSalutationList = [];
bool kShowCardWiseGroupView = false;
String kCurrentBranchCurrencyName = '';
int kDecimalPoint = 0;
int kQtyDecimalPoint = 0;
// #endregion

// for Drawer page  constants
String kDisplayName = '';
const _versionNo = '1.0.0.56';
const kVersion = _versionNo;

//media Gallry/Documents related variables
String kMediaLocation = '$KURL/Uploads/Images/$KTenantId/';
RxBool kShowAddMedia = true.obs;
RxBool kShowDeleteMedia = true.obs;
RxBool kShowAddDocument = true.obs;
String kProcessId = '';
String kDocumentLocation = '${KURL}Uploads/Documents/$KTenantId/';
String kExpenseLocation = '$KURL/Documents/Expense/$KTenantId/';
//end

// #region this are the variables for the rights
RightsViewModel kRights = RightsViewModel();
List<ModuleSubScreens> kModuleHideList = <ModuleSubScreens>[];
// #endregion

//Defining Fontsize
const double header1 = 18;
const double header2 = 15;
const double header3 = 14;
const double header4 = 13;
const double header5 = 12;
const double header6 = 10;

//Approval Related Variables
RxBool kIsApprovalPending = false.obs;
RxBool kIsDisableFields = false.obs;

//order Related Data
const kGuidEmpty = '00000000-0000-0000-0000-000000000000';
const List<String> kAllowedMasterPriceModules = [
  'customerorder',
  'customerordernew',
  'invoice',
  'quotation'
];
// additional field related variables
bool kSubsidyExtension = true;
bool kadditionalFieldValueChanged = false;
dynamic kSubsidyExtensionValue = 0.00;

// this define all list realted params
const int kLength = 10;
double KBottomLength = GetPlatform.isIOS ? 60 : 40;
bool kIsTrackingStillOn = false;

// Extra parameters for system
TextInputType? kZipCodeTextInput =
    kIsInternationBusiness ? null : TextInputType.number;

//For BI Loading
RxBool showDashboard = false.obs;

//used for Intercepter in app.dart
bool isProcessStarted = false;
String KLoginHistoryId = '';

//used for latitude and longitude
bool isLatitude = false;
bool isLongitude = false;

//used for leadTask
RxBool KisFromLead = false.obs;
