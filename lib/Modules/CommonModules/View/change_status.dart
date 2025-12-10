import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

List<LeadStatusViewModel> quickStatusList = [];

onStatusClick({
  String? productLineId,
  String? category,
  String? subCategory,
  String? statusId,
  String? basicInfoId,
  bool? isOpportunity,
  int? isApprovalPending,
  required ValueChanged<IDValuePair> callback,
}) async {
  try {
    KBasicInfoId.value = basicInfoId.value; 
    kProductline = productLineId.value;

    bool isStatusDependencyEnable = false;
    var storage = Storage();
    var cookiesStringValue = await storage.getItem('IsStatusDependencyEnable');
    if (cookiesStringValue.hasValue &&
        cookiesStringValue.replaceAll(' ', '') == 'true') {
      isStatusDependencyEnable = true;
    }
    // $scope.DataInApproval = IsApprovalPending;
    if (isStatusDependencyEnable == true && !hasRole('Administrator')) {
      await changeProductLineStatus(
        productLineId.value,
        '',
        '',
        statusId,
        true,
        isStatusDependencyEnable,
        false,
        isApprovalPending.value,
        callback,
      );
    } else {
      await changeProductLineStatus(
        productLineId.string,
        category.string,
        subCategory.string,
        statusId,
        false,
        isStatusDependencyEnable,
        isOpportunity ?? false,
        isApprovalPending.value,
        callback,
      );
    }
  } on Exception catch (e) {
    InsertLog(e);
    rethrow;
  }
}

changeProductLineStatus(
  String productLineId,
  String categoryId,
  String subCategoryId,
  String? statusId,
  bool isStatusDependent,
  bool? isStatusDependencyEnable,
  bool isOpportunity,
  int isApprovalPending,
  ValueChanged<IDValuePair> callback,
) async {
  try {
    var appServices = APIRepository();
    var orderType = kOrderType;
    if (isOpportunity) {
      orderType = 'Opportunity';
    }
    if (KBasicInfoId.value.hasValue) {
      if (isStatusDependencyEnable == true && !hasRole('Administrator')) {
        isStatusDependent = true;
      }
    }

    if (productLineId.hasValue) {
      if (isStatusDependent && statusId.hasValue) {
        var response = await appServices.GetDetailsById(
            'Lead', 'GetVisibleStatusById', statusId);

        if (response != null) {
          quickStatusList = List<LeadStatusViewModel>.from(
              response.map((x) => LeadStatusViewModel.fromJson(x)));

          if (quickStatusList.length == 1) {
            //for lead a lot of code is in there but did not find relavent
          }
        }
      } else {
        var response = await appServices.GetDetailsWithoutId('Lead',
            'GetLeadStatusById?ProcessLineId=$productLineId&ProcessFor=$orderType&OrderId=&ProcessStatusType=Status&CategoryId=$categoryId&SubCategoryId=$subCategoryId&IsFromList=');

        if (response != null) {
          quickStatusList = List<LeadStatusViewModel>.from(
              response.map((x) => LeadStatusViewModel.fromJson(x)));
        }
      }
      // isStatusRoleRights = true;
    }
    showStatusDropdown(
        quickStatusList, callback, productLineId, statusId, isApprovalPending);
  } on Exception {
    rethrow;
  }
}

void showStatusDropdown(
  List<LeadStatusViewModel> quickStatusList,
  ValueChanged<IDValuePair> callback,
  String? productLineId,
  String? statusId,
  int isApprovalPending,
) {
  List<SelectedListItem> dropdownList = [];
  for (var status in quickStatusList) {
    dropdownList.add(SelectedListItem(
        name: status.Name.string,
        value: status.Id.string,
        isSelected: false,
        colorCode: status.ColorCode));
  }
  DropDownState(
    DropDown(
      // submitButtonChild: const Text(
      //   'Update',
      //   style: TextStyle(
      //     fontSize: 16,
      //     fontWeight: FontWeight.bold,
      //   ),
      // ),
      data: dropdownList,
      selectedItems: (List<SelectedListItem> selectedList) async {
        try {
          KIsLoading.value = true;
          if (selectedList.length == 1) {
            var item = IDValuePair();
            item.Id = selectedList.first.value;
            item.Name = selectedList.first.name;
            item.Value = selectedList.first.colorCode;
            await changeStatus(
                productLineId, statusId, item.Id.value, isApprovalPending,
                (value) {
              if (value == true) {
                callback(item);
              }
            });
          }
        } on Exception {
          KIsLoading.value = false;
          rethrow;
        }
      },
      enableMultipleSelection: false,
    ),
  ).showModal(Get.context);
}

changeStatus(String? productLineId, String? statusId, String changedStatusId,
    int isApprovalPending, ValueChanged<bool> callback) async {
  try {
    if (isApprovalPending == 1) {
      showToastMessage(
          'You can not change status. This data is under Approval.');
      KIsLoading.value = false;
      return false;
    } else {
      await getFormValidations(
          convertToLabalName: '',
          convertOrderFrom: kOrderType,
          convertOrderTo: '',
          status: statusId,
          validationType: 2);
      await saveStatusData(KBasicInfoId.value, changedStatusId, callback);
    }
  } on Exception {
    rethrow;
  }
}

saveStatusData(
    String leadId, String leadStatus, ValueChanged<bool> callback) async {
  try {
    String orderType = kOrderType;
    var appServices = APIRepository();
    if (kOrderType != 'Lead') {
      orderType = 'Order';
    }
    var response = await appServices.GetDetailsByFourParam('Common',
        'ChangeModuleStatus', leadId, leadStatus, orderType, KUserRole);
    if (response != null) {
      callback(response);
    }
  } on Exception {
    rethrow;
  }
}
