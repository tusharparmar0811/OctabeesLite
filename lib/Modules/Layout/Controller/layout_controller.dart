import 'dart:convert';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Authentication/View/login_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import 'dashboard_controller.dart';

class LayoutController extends GetxController {
  final _storage = Storage();
  RxList<BranchList> branchList = <BranchList>[].obs;
  RxBool layoutLoading = false.obs;
  RxBool enableOctaAIAccessFlag = false.obs;
  List<CategoryModel> _categoryData = [];
  RxList<CategoryModel> visibleModules = <CategoryModel>[].obs;
  RxList<ApproveModel> approvalCountList = <ApproveModel>[].obs;
  RxInt approvalCount = 0.obs;
  RxList<CategoryModel> visibleApprovalModule = <CategoryModel>[].obs;
  RxList<ApproveModel> approvalList = <ApproveModel>[].obs;

  late APIRepository appService;
  @override
  void onInit() async {
    await setValuesFromStorage();
    appService = APIRepository();
    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    layoutLoading.value = true;
    try {
      setDeviceInfo();
      await _getCategoryData();

      await getBranchList();
      setVariables();
      getCommonDropdowns();
      getApprovalCount();
    } on DioException catch (ex) {
      if (ex.message.value.contains('500')) {
        Get.defaultDialog(
            barrierDismissible: false,
            confirm: TextButton(
              style: const ButtonStyle(
                  backgroundColor: MaterialStatePropertyAll(Colors.blue)),
              child: const Text(
                'Ok',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () async {
                Get.back();
                await doReLogin();
              },
            ),
            title: 'Server Error',
            middleText: 'Kindly Re-Login into App!');
      } else if (ex.type == DioExceptionType.badResponse) {
        showToastMessage(
            'Please wait while <b>$KTenantCode</b> is being upgraded.',
            Type: 3);
      }
    } catch (ex) {
      showToastMessage('Error While Fetching Data!', Type: 2);
    } finally {
      layoutLoading.value = false;
      KIsLoading.value = false;
    }

    super.onReady();
  }

  Future<void> setValuesFromStorage() async {
    String? cookiesStringValue =
        await localStorage.getItem('EnableOctaAIAccess');
    var json = jsonDecode(cookiesStringValue != null && cookiesStringValue != ''
        ? cookiesStringValue.toString()
        : '{"IsEnabled":false,"AuthorizedRole":[]}');
    try {
      if (json['AuthorizedRole'] != null &&
          json['AuthorizedRole'] is List &&
          (json['AuthorizedRole'] as List).isNotEmpty) {
        // 🔑 Example: "Store Executive,Project Manager"
        List<String> userRoles =
            KUserRole.split(',').map((role) => role.trim()).toList();

        // 🔑 Check if ANY userRole exists in AuthorizedRole list
        bool hasAccess = userRoles.any((role) {
          return (json['AuthorizedRole'] as List).contains(role);
        });

        if (hasAccess) {
          enableOctaAIAccessFlag.value =
              (json['IsEnabled'].toString().toLowerCase() == 'true');
        }
      }
    } catch (ex) {
      print(ex);
    }
  }

  _getCategoryData() {
    _categoryData = [];
    visibleModules.clear();
    _categoryData.add(
      CategoryModel(
        id: 1,
        name: 'dashboard'.tr,
        icons: (FontAwesome.dashcube_brand),
        screenCode: 'DASH_BASIC',
        color: '#00afe1',
      ),
    ); //dashboard
    _categoryData.add(
      CategoryModel(
        id: 2,
        name: 'Leads'.tr,
        icons: (FontAwesome.people_group_solid),
        screenCode: 'LEAD_BASIC',
        color: 'red',
      ),
    ); //Leads
    _categoryData.add(
      CategoryModel(
        id: 3,
        name: 'tasks'.tr,
        icons: (FontAwesome.list_check_solid),
        screenCode: 'JOB_DETAILS',
        color: 'blue',
      ),
    ); //Task
    _categoryData.add(
      CategoryModel(
        id: 4,
        name: kQuotationName.string,
        icons: (FontAwesome.file_invoice_dollar_solid),
        screenCode: 'QUO_BASIC_INFO',
        color: 'green',
      ),
    );
    _categoryData.add(
      CategoryModel(
        id: 19,
        name: 'Customer'.tr,
        icons: (FontAwesome.user_large_solid),
        screenCode: 'CUSTOMER_DETAILS',
        color: 'green',
      ),
    ); //Quotation
    _categoryData.add(
      CategoryModel(
        id: 5,
        name: 'customerOrders'.tr,
        icons: (FontAwesome.first_order_brand),
        screenCode: 'CUSTNEW_BASIC_INFO',
        color: 'green',
      ),
    ); //Customer Order
    _categoryData.add(
      CategoryModel(
        id: 6,
        name: 'projects'.tr,
        icons: (FontAwesome.buffer_brand),
        screenCode: 'CUST_BASIC_INFO',
        color: '#003a8f',
      ),
    ); //Projects
    _categoryData.add(
      CategoryModel(
        id: 10,
        name: 'Beneficiaries'.tr,
        icons: (FontAwesome.user_large_solid),
        screenCode: 'BENEFICIARY_BASIC',
        color: '#003a8f',
      ),
    ); //Forms
    _categoryData.add(
      CategoryModel(
        id: 20,
        name: 'Purchase Orders'.tr,
        icons: (FontAwesome.cart_shopping_solid),
        screenCode: 'PURC_BASIC',
        color: '#003a8f',
      ),
    ); //Forms
    _categoryData.add(
      CategoryModel(
        id: 7,
        name: 'checkInOut'.tr,
        icons: (FontAwesome.location_dot_solid),
        screenCode: '',
        color: '#febe00',
      ),
    ); //Check In/Out
    _categoryData.add(
      CategoryModel(
        id: 24,
        name: 'Regularization'.tr,
        icons: (FontAwesome.mug_hot_solid),
        screenCode: 'HR_REGULARIZATION_BASIC',
      ),
    ); //WorkerAttendance
    _categoryData.add(
      CategoryModel(
        id: 23,
        name: 'Worker Attendance'.tr,
        icons: (FontAwesome.calendar_check),
        screenCode: 'WORKER_BASIC',
      ),
    ); //WorkerAttendance
    _categoryData.add(
      CategoryModel(
        id: 8,
        name: 'expense'.tr,
        icons: (FontAwesome.money_check_solid),
        screenCode: 'EXP_BASIC',
        color: '#ff0084',
      ),
    ); //Expenses
    _categoryData.add(
      CategoryModel(
        id: 9,
        name: 'leaves'.tr,
        icons: (FontAwesome.calendar_days),
        screenCode: 'HR_LEAVES_BASIC',
        color: '#ff0084',
      ),
    ); //Leaves

    _categoryData.add(
      CategoryModel(
        id: 11,
        name: 'dpr'.tr,
        icons: (FontAwesome.bars_solid),
        screenCode: 'DPR_DETAILS',
        color: 'darkturquoise',
      ),
    ); //DPR
    _categoryData.add(
      CategoryModel(
        id: 12,
        name: 'approvals'.tr,
        icons: (FontAwesome.check_solid),
        screenCode: 'MOBILE_APPROVALS',
        color: '#FF8C00',
      ),
    );
    _categoryData.add(
      CategoryModel(
        id: 13,
        name: 'complaints'.tr,
        icons: (FontAwesome.circle_exclamation_solid),
        screenCode: 'COMPAINT_BASIC',
        color: '#dd4b39',
      ),
    ); //Complaints
    // _categoryData.add(
    //   CategoryModel(
    //     id: 14,
    //     name: 'solarCalc'.tr,
    //     icons: (FontAwesome.calculator),
    //   ),
    // ); //Solar Calc
    _categoryData.add(
      CategoryModel(
        id: 15,
        name: 'materials'.tr,
        icons: (FontAwesome.boxes_stacked_solid),
        screenCode: 'INVEN_BASIC',
        color: 'blueviolet',
      ),
    ); //Material
    _categoryData.add(
      CategoryModel(
        id: 21,
        name: 'Material Requisitions'.tr,
        icons: (FontAwesome.money_check_solid),
        screenCode: 'MATERIALREQ_BASIC',
        color: 'blueviolet',
      ),
    ); //Material
    _categoryData.add(
      CategoryModel(
        id: 16,
        name: 'Track Serials #'.tr,
        icons: (FontAwesome.barcode_solid),
        screenCode: 'TRACKPRODUCTSERIAL_DETAILS',
      ),
    ); //Track#
    _categoryData.add(
      CategoryModel(
        id: 17,
        name: 'reports'.tr,
        icons: (FontAwesome.chart_column_solid),
        screenCode: 'REPO_BASIC',
        color: 'crimson',
      ),
    ); //Reports
    // //Reports
    _categoryData.add(
      CategoryModel(
        id: 18,
        name: 'manufacturingOrders'.tr,
        icons: (FontAwesome.industry_solid),
        screenCode: 'MANUFACTURINGORDER_BASIC',
      ),
    ); //manufacturingOrder
    _categoryData.add(
      CategoryModel(
        id: 22,
        name: 'Document Libraries'.tr,
        icons: (FontAwesome.folder_open_solid),
        screenCode: 'DOCUMENTLIBRARY_DETAILS',
      ),
    ); //DocumentLibrary

    for (var item in _categoryData) {
      bool check = false;
      if (item.screenCode != '') {
        check =
            (hasRights(item.screenCode, 'VIEW') || hasRole('Administrator')) &&
                isModuleVisible(item.screenCode);
      } else {
        check = true;
      }
      if (check) {
        visibleModules.add(item);
      }
    }
    visibleModules.refresh();
  }

  dynamic onTileClicked(int index) async {
    KIsLoading.value = true;
    switch (index) {
      case 1:
        await Get.toNamed(Routes.DASHBOARD);
        break;
      case 2:
        await Get.toNamed(Routes.LEAD);
        break;
      case 3:
        await Get.toNamed(Routes.Task);
        break;
      case 4:
        await Get.toNamed(Routes.Order, arguments: {'OrderType': 'Quotation'});
        break;
      case 5:
        await Get.toNamed(Routes.Order,
            arguments: {'OrderType': 'CustomerOrderNew'});
        break;
      case 6:
        await Get.toNamed(Routes.Order,
            arguments: {'OrderType': 'CustomerOrder'}); //Project
        break;
      case 7:
        await Get.toNamed(Routes.CheckInCheckOut);
        break;
      case 8:
        await Get.toNamed(Routes.Expense);
        break;
      case 9:
        await Get.toNamed(Routes.Leave);
        break;
      case 10:
        await Get.toNamed(Routes.Order,
            arguments: {'OrderType': 'SubOrder'}); //Project
        break;
      case 11:
        await Get.toNamed(Routes.DPR);
        break;
      case 12:
        await Get.toNamed(Routes.Approvals);
        break;
      case 13:
        await Get.toNamed(Routes.Complaint);
        break;
      case 15:
        await Get.toNamed(Routes.Inventory,
            arguments: {'ParentModuleName': 'Inventory'});
        break;
      case 16:
        await Get.toNamed(Routes.TrackSerial);
        break;
      case 17:
        await Get.toNamed(Routes.REPORTS);
        break;
      case 18:
        await Get.toNamed(Routes.ManufacturingOrder);
        break;
      case 19:
        await Get.toNamed(Routes.Customer);
        break;
      case 20:
        await Get.toNamed(Routes.Order,
            arguments: {'OrderType': 'PurchaseOrder'});
        break;
      case 21:
        await Get.toNamed(Routes.MaterialRequisition);
        break;
      case 22:
        await Get.toNamed(Routes.DocumentLibraryMain);
        break;
      case 23:
        await Get.toNamed(Routes.WorkerAttendance);
        break;
      case 24:
        await Get.toNamed(Routes.Regularization);
        break;
      // case 19:
      //   await SyncData();
      //   break;
      default:
        showToastMessage('This Functionality Will Available Soon...', Type: 3);
    }
    await clearAllCommonVariables();
    getApprovalCount();
  }

  setVariables() async {
    try {
      /// this is where the lables for city,state,taluka, district will be set for whole system
      String dynamicLabel = await _storage.getItem('DynamicLabel');
      String hideFields = await _storage.getItem('HideFields');
      var check = await _storage.getItem('LabelForGSTNumber');
      if (check.hasValue) {
        kLabelGSTNumber = check;
      }
      String isInternationBusiness =
          await _storage.getItem('IsInternationBusiness');
      if (isInternationBusiness.replaceAll(' ', '').toLowerCase() == 'true') {
        kIsInternationBusiness = true;
      } else {
        kIsInternationBusiness = false;
      }
      String isTextProductDescriptionEnable =
          await _storage.getItem('IsTextProductDescriptionEnable');
      if (isTextProductDescriptionEnable.replaceAll(' ', '').toLowerCase() ==
          'true') {
        kIsTextProductDescriptionEnable = true;
      } else {
        kIsTextProductDescriptionEnable = false;
      }
      kHideDistrict = false;
      kHideTaluka = false;

      if (hideFields != '') {
        var totalFields = hideFields.toLowerCase().split(',');
        if (totalFields.contains('district')) {
          kHideDistrict = true;
        }
        if (totalFields.contains('taluka')) {
          kHideTaluka = true;
        }
      }

      if (dynamicLabel.replaceAll(' ', '') != '') {
        List<String> dynamicLabelList = dynamicLabel.split(',');
        if (dynamicLabelList.isNotEmpty) {
          for (var label in dynamicLabelList) {
            List<String> splitLabel = label.split(':');
            if (splitLabel.isNotEmpty) {
              if (splitLabel[0].replaceAll(' ', '').toLowerCase() ==
                  'country') {
                kCountryLable = splitLabel[1].trimLeft();
              } else {
                if (splitLabel[0].replaceAll(' ', '').toLowerCase() ==
                    'state') {
                  kStateLable = splitLabel[1].trimLeft();
                } else if (splitLabel[0].replaceAll(' ', '').toLowerCase() ==
                    'taluka') {
                  kTalukaLable = splitLabel[1].trimLeft();
                } else if (splitLabel[0].replaceAll(' ', '').toLowerCase() ==
                    'district') {
                  kDistrictLable = splitLabel[1].trimLeft();
                } else if (splitLabel[0].replaceAll(' ', '').toLowerCase() ==
                    'city') {
                  kCityLable = splitLabel[1].trimLeft();
                } else if (splitLabel[0].replaceAll(' ', '').toLowerCase() ==
                    'zipcode') {
                  kZipCode = splitLabel[1].trimLeft();
                }
              }
            }
          }
        }
      }
      kSalutationList.clear();
      var salutation = IDValuePair();
      salutation.Id = '1';
      salutation.Name = 'Mr.';
      kSalutationList.add(salutation);
      salutation = IDValuePair();
      salutation.Id = '2';
      salutation.Name = 'Mrs.';
      kSalutationList.add(salutation);
      salutation = IDValuePair();
      salutation.Id = '3';
      salutation.Name = 'Ms.';
      kSalutationList.add(salutation);
      var cookiesStringValue = await localStorage.getItem('DecimalPoint');
      if (cookiesStringValue.hasValue) {
        kDecimalPoint = cookiesStringValue.toInt();
      }
      cookiesStringValue = await localStorage.getItem('QtyDecimalPoint');
      if (cookiesStringValue.hasValue) {
        kQtyDecimalPoint = cookiesStringValue.toInt();
      }
    } catch (e) {
      InsertLog(e);
      rethrow;
    }
  }

  getBranchList() async {
    try {
      // KIsLoading.value = true;
      String quotationName = await _storage.getItem('QuotationLabelName');
      if (quotationName.replaceAll(' ', '') != '') {
        kQuotationName.value = quotationName;
      } else {
        kQuotationName.value = 'Quotation'.tr;
      }
      // bool isOnline = await CheckConnectivity();
      List response = [];
      // if (isOnline) {
      response = await appService.GetDetailsWithoutId(
          'Branch', 'GetBranchList?ShowAllBranches=false');
      // await _storage.setItem('BranchListJson', json.encode(response));
      // } else {
      //   var output = await _storage.getItem('BranchListJson');
      //   response = json.encode(output) as List;
      // }
      branchList.value =
          List<BranchList>.from(response.map((x) => BranchList.fromJson(x)));
      for (var i = 0; i < response.length; i++) {
        if (response[i]['IsDefault'] == true) {
          KBranchId = response[i]['id'];
          await _storage.setItem('BranchId', KBranchId);
          checkLogoExistsBranchWise(KBranchId);
          break;
        }
      }
      if (KBranchId.hasValue) {
        showDashboard.value = true;
      }
      showDashboard.refresh();
      branchList.refresh();
      // KIsLoading.value = false;
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  getCommonDropdowns() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'Common', 'GetCommonDropdownList');
      if (response != null) {
        kCurrencyList = List<DropdownList>.from(
            response['CurrencyList'].map((x) => DropdownList.fromJson(x)));
        kBillingCompanyList = List<BillingCompanyListModel>.from(
            response['BillingCompanyList']
                .map((x) => BillingCompanyListModel.fromJson(x)));
        kUnitOfMeasurementList = List<IDValuePair>.from(
            response['UnitOfMeasurementList']
                .map((x) => IDValuePair.fromJson(x)));
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  getApprovalCount() async {
    try {
      var right =
          (hasRights('MOBILE_APPROVALS', 'VIEW') || hasRole('Administrator')) &&
              isModuleVisible('MOBILE_APPROVALS');
      if (right) {
        visibleApprovalModule.value = getApprovalVisibleModules();

        approvalCountList.clear();
        approvalList.clear();
        if (KBranchId.isEmpty) {
          KBranchId = await _storage.getItem('BranchId');
        }
        if (KUserId.isEmpty) {
          KUserId = await _storage.getItem('userId');
        }
        if (KUserRole.isEmpty) {
          var tempRole = await _storage.getItem('userRole');
          List<dynamic> userRole = jsonDecode(tempRole);
          KUserRole = userRole.join(',');
        }
        var response = await appService.GetDetailsWithoutId('Approval',
            'GetApprovalList?UserId=$KUserId&userRole=$KUserRole&BranchId=$KBranchId');
        for (var item in response) {
          if (item != null && item['ApprovalTypeName'] != null) {
            approvalList.add(ApproveModel.fromJson(item));
          }
        }
        for (var module in visibleApprovalModule) {
          ApproveModel item = ApproveModel();
          item.ApprovalTypeName = module.name;
          for (var element in approvalList) {
            if (element.ApprovalTypeName == item.ApprovalTypeName) {
              item.TotalApprovals = element.TotalApprovals;
              break;
            }
          }
          approvalCountList.add(item);
        }
        approvalCount.value = 0;
        for (var item in approvalCountList) {
          approvalCount.value += item.TotalApprovals ?? 0;
        }
      }
      approvalCount.refresh();
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Fetching Data', Type: 2);
    }

    visibleModules.refresh();
    approvalCount.refresh();
    update();
  }

  setDeviceInfo() async {
    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    if (GetPlatform.isAndroid) {
      var androidData = await deviceInfoPlugin.androidInfo;
      await localStorage.setItem('DeviceInfo', androidData.toString());
      var deviceinfo = {
        'Brand': androidData.brand,
        'Manufacturer': androidData.manufacturer,
        'Model': androidData.model,
        'Device': androidData.device,
        'CPU': androidData.hardware,
        'BaseOS': androidData.version.baseOS ?? '',
        'Version': androidData.version.release,
        'BuildNo': androidData.version.incremental,
        // 'DisplayResolution':
        //     '${androidData.displayMetrics.heightPx} X ${androidData.displayMetrics.widthPx}',
        // 'DisplaySizeInInch':
        //     '${androidData.displayMetrics.heightInches.toStringAsFixed(2)} X ${androidData.displayMetrics.widthInches.toStringAsFixed(2)}',
      };
      await localStorage.setItem('DeviceInfoDataMap', jsonEncode(deviceinfo));
    } else if (GetPlatform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
      await localStorage.setItem('DeviceInfo', iosInfo.toString());
      var deviceinfo = {
        'Brand': 'Apple',
        'Manufacturer': iosInfo.systemName,
        'Model': iosInfo.model,
        'Device': iosInfo.name,
        'CPU': iosInfo.utsname.machine,
        'BaseOS': iosInfo.systemVersion,
        'Version': iosInfo.systemVersion,
        'BuildNo': iosInfo.systemVersion,
      };
      await localStorage.setItem('DeviceInfoDataMap', jsonEncode(deviceinfo));
    }
  }

// #region this method is called form Drawer

  onBranchChange(String branchId) async {
    setTimezoneOfSet(branchId);
    setDefaultCurrency(branchId);
    setDefaultCurrencyFormatBranchWise(branchId);
    refreshDashboard();
  }

  setTimezoneOfSet(id) async {
    try {
      var response =
          await appService.GetDetailsById('Common', 'GetTimezoneOffset', id);
      if (response != null) {
        localStorage.setItem('TimezoneId', response);
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  setDefaultCurrency(id) async {
    try {
      var response = await appService.GetDetailsById(
          'Order', 'GetDefaultBranchCurrency', id);

      if (response != null) {
        localStorage.setItem('DefaultBranchCurrency', response);
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  setDefaultCurrencyFormatBranchWise(id) async {
    var response = await appService.GetDetailsById(
        'Order', 'GetDefaultBranchCurrencyFormat', id);

    if (response != null) {
      localStorage.setItem('CurrencyFormat', response);
      kCurrentBranchCurrencyName = response;
    }
  }

  checkLogoExistsBranchWise(String branchId) async {
    try {
      var response = await appService.GetDetailsById(
          'Common', 'CheckLogoExists', branchId);

      if (response != null) {
        localStorage.setItem('LogoPath', response);
        return response;
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

// #endregion
  updatelayout() async {
    await _getCategoryData();
    visibleModules.refresh();
  }

  refreshDashboard() async {
    late MobileDashboardController _mobileDashboardController =
        Get.put(MobileDashboardController());
    await _mobileDashboardController.getMobileDashboard();
  }
}
