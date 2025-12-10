import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Lead/View/scan_card_lead_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../all_models.dart';
import '../../Others/app_routes.dart';

class LeadListingController extends GetxController {
  final TextEditingController quickSearch = TextEditingController();
  RxList<LeadList> leadList = <LeadList>[].obs;
  RxList<IDValuePair> productLineList = <IDValuePair>[].obs;
  RxList<DropdownList> categoryList = <DropdownList>[].obs;
  RxList<DropdownList> allCategoryList = <DropdownList>[].obs;
  RxList<DropdownList> subcategoryList = <DropdownList>[].obs;
  RxList<DropdownList> allSubcategoryList = <DropdownList>[].obs;
  RxList<String> statusList = <String>[].obs;
  RxList<DropdownList> leadOwnerList = <DropdownList>[].obs;
  var leadSearch = LeadSearch().obs;
  RxBool clearQuickSearch = false.obs;
  RxBool advanceSearchLoading = false.obs;
  var localStorage = Storage();
  var isLoading = false.obs;
  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  bool openCallLog = false,
      isStatusDependencyEnable = false,
      isStatusRoleRights = true,
      enableReadonlyScreens = false,
      readOnlyFlag = false;

  RxList<LeadStatusViewModel> quickStatusList = <LeadStatusViewModel>[].obs;
  Lead lead = Lead();
  late APIRepository appServices;
  bool isStatusChanging = false;

  @override
  void onInit() async {
    appServices = APIRepository();
    openCallLog =
        ((hasRights('LEAD_CALL_LOG', 'VIEW') || hasRole('Administrator')) &&
            isModuleVisible('LEAD_CALL_LOG'));
    super.onInit();
  }

  @override
  void onReady() async {
    isLoading.value = true;
    leadSearch.value.QuickSearch = '';
    clearQuickSearch.value = false;

    await search();
    isLoading.value = false;
    await getValuesFromLocalStorage();
    getDropDownData();
    getProductLineData();
    getStatus();
    super.onReady();
  }

  void onDispose() async {
    Get.delete<LeadListingController>();
    super.onDelete();
  }

  search() async {
    start = 0;
    totalRecords = 0;
    leadList.clear();
    await getLeadList(callback: (addToList) {
      leadList.clear();
      leadList.addAll(addToList);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getLeadList();
    }
  }

  getLeadList({Function? callback}) async {
    bool isOnline = await CheckConnectivity();
    try {
      KIsLoading.value = true;
      update();
      draw++;

      leadSearch.value.BranchId = KBranchId;
      leadSearch.value.LeadType = 2;
      leadSearch.value.IsFromMobileAPP = true;
      leadSearch.value.draw = draw.toString();
      leadSearch.value.start = start;
      leadSearch.value.length = kLength;
      var response;
      if (!isOnline) {
        var jsonData = await localStorage.getItem('LeadData');
        response = json.decode(jsonData);
      } else {
        response = await appServices.SaveData(
          'Lead',
          'GetLeadList?userrole=$KUserRole',
          leadSearch.value.toJson(),
        );
      }
      if (response != null) {
        totalRecords = response['recordsFiltered'];
        start += kLength;
        var addToList = List<LeadList>.from(
          response['data'].map((x) => LeadList.fromJson(x)),
        );
        for (var item in addToList) {
          item.LeadAssignees = item.LeadAssignees.value.toLowerCase();
          var readOnlyflg = false;
          var tempAssigntoList = [];
          for (var asignee in item.LeadAssignees.value.split(',')) {
            var temp = asignee.split('//');
            if (temp.length > 1) {
              tempAssigntoList.add(temp[1]);
            }
          }
          if ((tempAssigntoList.contains(KUserId.toLowerCase())) ||
              (item.CreatedBy.hasValue &&
                  item.CreatedBy.value.toLowerCase() ==
                      KUserId.toLowerCase()) ||
              hasRole('Administrator')) {
            readOnlyflg = true;
          }
          if (item.IsDisableFields != true &&
              !readOnlyflg == true &&
              enableReadonlyScreens == true) {
            item.IsDisableFields = true;
          }
        }

        if (callback != null) {
          callback(addToList);
        } else {
          leadList.addAll(addToList);
        }
      }
      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      update();
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
    update();
  }

  onListItemTap(id) async {
    KBasicInfoId.value = '';
    await Get.toNamed(Routes.VIEW_LEAD, arguments: [id]);
    KBasicInfoId.value = '';
    await search();
  }

  openSearchBottomCard() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(5),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      isLoading.value = true;
                      clearSearchData();
                      Get.back();
                      await search();
                      isLoading.value = false;
                      update();
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () async {
                      isLoading.value = true;
                      Get.back();
                      await search();
                      isLoading.value = false;
                      update();
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    FormBuilderCheckbox(
                      initialValue: leadSearch.value.IsSearch,
                      name: 'Converted Lead',
                      title: const Text(
                        'Converted Lead',
                        style: TextStyle(color: Colors.blue),
                      ),
                      onChanged: (value) =>
                          leadSearch.value.IsSearch = value ?? false,
                    ),
                    CommonTextField(
                      value: leadSearch.value.LeadNo ?? '',
                      label: 'Lead #' ':',
                      onChanged: (value) {
                        leadSearch.value.LeadNo = value;
                      },
                    ),
                    CommonTextField(
                      value: leadSearch.value.Name ?? '',
                      label: 'Name' ':',
                      // icons: const Icon(Icons.cancel),
                      // onIconTap: () => leadSearch.value.Name = '',
                      onChanged: (value) {
                        leadSearch.value.Name = value;
                      },
                    ),
                    CommonTextField(
                      value: leadSearch.value.ContactNo ?? '',
                      textInputType: TextInputType.number,
                      label: 'Contact No' ':',
                      onChanged: (value) {
                        leadSearch.value.ContactNo = value;
                      },
                    ),
                    CommonDateTimePicker(
                      label: 'From Date' ':',
                      time: false,
                      value: leadSearch.value.FromDate,
                      onChanged: (DateTime? newdate) {
                        leadSearch.value.FromDate = newdate;
                      },
                    ),
                    CommonDateTimePicker(
                      label: 'To Date' ':',
                      time: false,
                      value: leadSearch.value.ToDate,
                      onChanged: (DateTime? newdate) {
                        leadSearch.value.ToDate = newdate;
                      },
                    ),
                    CommonTextField(
                      value: leadSearch.value.Location ?? '',
                      label: 'Location' ':',
                      onChanged: (value) {
                        leadSearch.value.Location = value;
                      },
                    ),
                    Obx(
                      () => advanceSearchLoading.value
                          ? const CommonDummyDropdown(label: 'Product Line')
                          : CommonDropDown(
                              value: leadSearch.value.ProductCategory,
                              label: 'Product Line',
                              dropDownElements: productLineList,
                              onChanged: (dynamic newSelectedValue) async {
                                advanceSearchLoading.value = true;

                                leadSearch.value.ProductCategory =
                                    newSelectedValue.Id;
                                leadSearch.value.SubCategory = null;
                                leadSearch.value.Category = null;
                                categoryList.clear();
                                await onProductLineChange();
                                advanceSearchLoading.value = false;
                                update();
                              },
                            ),
                    ),
                    Obx(
                      () => advanceSearchLoading.value
                          ? const CommonDummyDropdown(
                              label: 'Customer Category')
                          : CommonDropDown(
                              value: leadSearch.value.Category,
                              label: 'Customer Category',
                              dropDownElements: categoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                advanceSearchLoading.value = true;
                                leadSearch.value.Category = newSelectedValue.Id;
                                leadSearch.value.SubCategory = null;
                                await getSubCategoryList(
                                    leadSearch.value.Category);
                                advanceSearchLoading.value = false;
                                update();
                              },
                            ),
                    ),
                    Obx(
                      () => advanceSearchLoading.value
                          ? const CommonDummyDropdown(
                              label: 'Customer Sub Category')
                          : CommonDropDown(
                              value: leadSearch.value.SubCategory,
                              label: 'Customer Sub Category',
                              dropDownElements: subcategoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                advanceSearchLoading.value = true;
                                leadSearch.value.SubCategory =
                                    newSelectedValue.Id;
                                await getStatus();
                                advanceSearchLoading.value = false;

                                update();
                              },
                            ),
                    ),
                    Obx(
                      () => advanceSearchLoading.value
                          ? const CommonDummyDropdown(label: 'Status')
                          : CommonMultiSelectString(
                              initvalue: (leadSearch.value.LeadStatus ?? '')
                                  .split(',')
                                  .toList(),
                              label: 'Status',
                              listOfItem: statusList,
                              onConfirm: (List<dynamic> newSelectedValue) {
                                leadSearch.value.LeadStatus =
                                    newSelectedValue.join(',');
                              },
                            ),
                    ),
                    Obx(
                      () => CommonDropDown(
                        value: leadSearch.value.LeadOwner,
                        label: 'Lead Owner',
                        dropDownElements: leadOwnerList,
                        onChanged: (dynamic newSelectedValue) {
                          leadSearch.value.LeadOwner = newSelectedValue.Id;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      elevation: 5,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }

  clearSearchData() async {
    leadSearch.value = LeadSearch();
    clearQuickSearch.value = false;
    quickSearch.clear();
    leadSearch.value.IsFromMobileAPP = true;
    await getProductLineData();
    await getStatus();
    update();
  }

  onProductLineChange() async {
    if (!IsNullOrEmpty(leadSearch.value.ProductCategory)) {
      await getStatus();
      await getCategorybyProductLineId(leadSearch.value.ProductCategory);
    }
  }

  getProductLineData() async {
    try {
      advanceSearchLoading.value = true;
      categoryList.clear();
      subcategoryList.clear();
      // var _response = await APIRepository()
      //     .GetDetailsWithoutId('Order', 'GetProductLineByUser');
      // if (_response != null) {
      //   productLineList.value = List<IDValuePair>.from(
      //       _response.map((x) => IDValuePair.fromJson(x)));
      // }
      var productLines =
          json.decode(await localStorage.getItem('UserProductLines'));

      if (productLines != null && productLines.length > 0) {
        productLineList.value = List<IDValuePair>.from(
            productLines.map((x) => IDValuePair.fromJson(x)));
      }
      if (productLineList.length == 1) {
        leadSearch.value.ProductCategory = productLineList.first.Id;
        await onProductLineChange();
      } else {
        await getStatus();
      }
      productLineList.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    advanceSearchLoading.value = false;
  }

  getStatus() async {
    advanceSearchLoading.value = true;
    try {
      statusList.clear();
      var response = await appServices.GetDetailsWithoutId('Lead',
          'GetLeadStatusById?ProcessLineId=${leadSearch.value.ProductCategory}&ProcessFor=Lead&OrderId=null&ProcessStatusType=Status&CategoryId=${leadSearch.value.Category}&SubCategoryId=${leadSearch.value.SubCategory}&IsFromList=${true}');
      if (response != null) {
        var listofStatus = List<LeadStatusViewModel>.from(
            response.map((x) => LeadStatusViewModel.fromJson(x)));
        for (var status in listofStatus) {
          statusList.add(status.Name ?? '');
        }
        statusList.refresh();
      }

      update();
    } catch (ex) {
      InsertLog(ex);
    }
    advanceSearchLoading.value = false;
  }

  // getCategorybyProductLineId(String? productlineid) async {
  //   try {
  //     List<String?> productLineIds = [];
  //     productLineIds.add(productlineid);
  //     var _response = await APIRepository()
  //         .SaveData('Lead', 'GetCategorybyProductLineUser', productLineIds);
  //     if (_response != null) {
  //       categoryList.value = List<DropdownList>.from(
  //           _response.map((x) => DropdownList.fromJson(x)));

  //       // if (categoryList.length == 1) {
  //       //   leadSearch.value.Category = categoryList[0].Id;
  //       // }
  //       if (!IsNullOrEmpty(leadSearch.value.Category)) {
  //         await getSubCategoryList(leadSearch.value.Category);
  //       }
  //       categoryList.refresh();
  //     }
  //     update();
  //   } catch (ex) {
  //     InsertLog(ex);
  //   }
  // }
  getCategorybyProductLineId(String? productlineid) async {
    try {
      categoryList.clear();
      categoryList.value =
          allCategoryList.where((p0) => p0.ParentId == productlineid).toList();
      if (!IsNullOrEmpty(leadSearch.value.Category)) {
        await getSubCategoryList(leadSearch.value.Category);
      }
      categoryList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getSubCategoryList(categoryId) async {
    try {
      subcategoryList.clear();
      subcategoryList.value =
          allSubcategoryList.where((p0) => p0.ParentId == categoryId).toList();
      subcategoryList.refresh();
      await getStatus();
    } catch (e) {
      InsertLog(e);
    }
  }
  // getSubCategoryList(categoryId) async {
  //   try {
  //     if (!IsNullOrEmpty(categoryId)) {
  //       var _response = await APIRepository().GetDetailsWithoutId(
  //           'LookUp', 'GetLookupDataByParentId?Id=' + categoryId);
  //       if (_response != null) {
  //         subcategoryList.value = List<IDValuePair>.from(
  //             _response.map((x) => IDValuePair.fromJson(x)));

  //         // if (subcategoryList.length == 1) {
  //         //   leadSearch.value.SubCategory = subcategoryList[0].Id;
  //         //   getStatus();
  //         // }
  //         subcategoryList.refresh();
  //       }
  //     }
  //     await getStatus();
  //     update();
  //   } catch (ex) {
  //     InsertLog(ex);
  //   }
  // }

  getDropDownData() async {
    try {
      advanceSearchLoading.value = true;

      DropdownSearch dropdownSearch = DropdownSearch();
      dropdownSearch.BranchId = KBranchId;
      dropdownSearch.OrderId = KBasicInfoId.value;
      dropdownSearch.Type = 'Lead';
      dropdownSearch.UserRole = await localStorage.getItem('userRole');

      var response = await appServices.SaveData(
          'Lead', 'LoadDropDownData', dropdownSearch.toJson());
      if (response != null) {
        var allDropdownList = DropDownDataList.fromJson(response);
        leadOwnerList.value = (allDropdownList.OwnerList ?? []);
        allCategoryList.value = (allDropdownList.CategoryList ?? []);
        allSubcategoryList.value = (allDropdownList.SubCategoryList ?? []);
      } else {
        throw Exception('Response is null');
      }
    } catch (ex) {
      InsertLog(ex);
    }
    advanceSearchLoading.value = false;
  }

  editLead(id) async {
    await Get.toNamed(Routes.EDIT_LEAD, arguments: {'Id': id});
    KBasicInfoId.value = '';
    await search();
  }

  createNew() async {
    KBasicInfoId.value = '';
    await Get.toNamed(Routes.EDIT_LEAD);
    KBasicInfoId.value = '';
    await clearSearchData();
    await search();
  }

  scanCard() async {
    KBasicInfoId.value = '';
    await Get.to(() => const ScanCardLead());
    KBasicInfoId.value = '';
    await clearSearchData();
    await search();
  }

  getValuesFromLocalStorage() async {
    try {
      var cookiesStringValue =
          await localStorage.getItem('IsStatusDependencyEnable');
      if (cookiesStringValue.hasValue &&
          cookiesStringValue.replaceAll(' ', '') == 'true') {
        isStatusDependencyEnable = true;
      }
      cookiesStringValue = await localStorage.getItem('EnableReadonlyScreens');
      if (cookiesStringValue.hasValue &&
          cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
        enableReadonlyScreens = true;
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
  }
}
