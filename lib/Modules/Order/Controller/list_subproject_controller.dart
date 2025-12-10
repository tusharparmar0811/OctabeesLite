import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../all_models.dart';

class SubProjectListController extends GetxController {
  // #region Define Variables here
  late Storage localStorage;
  late APIRepository appService;
  var isLoading = false.obs;
  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  var subProjectList = <SubProjectList>[].obs;
  var orderSearch = SearchSubProject().obs;
  RxList<IDValuePair> subcategoryList = <IDValuePair>[].obs;
  String? customerCategoryId;

  // #endregion
  // #region Controller Specific Code
  @override
  void onInit() async {
    localStorage = Storage();
    appService = APIRepository();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      customerCategoryId = arguments['CustomerCategoryId'];
    }
    getDropDownData();
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    _const.kOrderType = 'SubProject';
    await getSubProjectList();
    super.onReady();
  }

  void onDispose() async {
    Get.delete<SubProjectListController>();
    super.onDelete();
  }

  // #endregion

  // #region Listing Related Code
  search() async {
    start = 0;
    totalRecords = 0;
    subProjectList.clear();

    await getSubProjectList(callback: (addToList) {
      subProjectList.clear();
      subProjectList.addAll(addToList);
    });
  }

  onLazyLoad() async {
    draw++;
    if (start < totalRecords) {
      await getSubProjectList();
    }
  }

  getSubProjectList({Function? callback}) async {
    try {
      _const.KIsLoading.value = true;
      update();
      orderSearch.value.start = start;
      orderSearch.value.length = _const.kLength;
      orderSearch.value.draw = draw.toString();
      orderSearch.value.OrderId = _const.KBasicInfoId.value;
      var _response = await appService.SaveData(
        'Order',
        'GetSubProjectList',
        orderSearch.value.toJson(),
      );

      if (_response != null) {
        totalRecords = _response['recordsFiltered'];
        start += _const.kLength;
        var addToList = List<SubProjectList>.from(
          _response['data'].map((x) => SubProjectList.fromJson(x)),
        );

        if (callback != null) {
          callback(addToList);
        } else {
          subProjectList.addAll(addToList);
        }
      }
      _const.KIsLoading.value = false;
      update();
    } catch (ex) {
      _const.KIsLoading.value = false;
      update();
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
    update();
  }

  onListItemTap(id) async {
    // await Get.toNamed(Routes.VIEW_LEAD, arguments: [id]);
    // await search();
  }
  // #endregion

  // #region Searching Related Code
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
                      Get.back();
                      orderSearch.value = SearchSubProject();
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
                    CommonTextField(
                      value: orderSearch.value.OrderNumber ?? '',
                      label: 'Order # :',
                      onChanged: (value) {
                        orderSearch.value.OrderNumber = value;
                      },
                    ),
                    CommonTextField(
                      value: orderSearch.value.Name ?? '',
                      label: 'Name :',
                      // icons: const Icon(Icons.cancel),
                      // onIconTap: () => leadSearch.value.Name = '',
                      onChanged: (value) {
                        orderSearch.value.Name = value;
                      },
                    ),
                    CommonTextField(
                      value: orderSearch.value.ContactNo ?? '',
                      label: 'Contact No :',
                      onChanged: (value) {
                        orderSearch.value.ContactNo = value;
                      },
                    ),
                    CommonTextField(
                      value: orderSearch.value.ProjectTitle ?? '',
                      label: 'Survey No :',
                      onChanged: (value) {
                        orderSearch.value.ProjectTitle = value;
                      },
                    ),
                    CommonDropDown(
                      value: orderSearch.value.SubCategory,
                      label: 'Customer Sub Category',
                      dropDownElements: subcategoryList,
                      onChanged: (dynamic newSelectedValue) async {
                        orderSearch.value.SubCategory = newSelectedValue.Id;

                        update();
                      },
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

  getDropDownData() async {
    try {
      APIRepository http = APIRepository();

      DropdownSearch dropdownSearch = DropdownSearch();
      dropdownSearch.BranchId = _const.KBranchId;
      dropdownSearch.OrderId = _const.KBasicInfoId.value;
      dropdownSearch.Type = _const.kOrderType;
      dropdownSearch.UserRole = await localStorage.getItem('userRole');

      var _response = await http.SaveData(
          'Lead', 'LoadDropDownData', dropdownSearch.toJson());
      if (_response != null) {
        var allDropdownList = DropDownDataList.fromJson(_response);
        var customerSubCategoryList = allDropdownList.SubCategoryList ?? [];
        subcategoryList.value = List<IDValuePair>.from(customerSubCategoryList
            .where((element) => element.ParentId == customerCategoryId)
            .toList()
            .map((e) => IDValuePair.fromJson(e.toJson())));
        subcategoryList.refresh();
      } else {
        throw Exception('Response is null');
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }
  // #endregion

  editSubProject(id) async {
    // await Get.toNamed(Routes.EDIT_LEAD, arguments: [id]);
    // _const.KBasicInfoId.value = '';
    // await getSubProjectList(callback: (addToList) {
    //   subProjectList.clear();
    //   subProjectList.addAll(addToList);
    // });
  }

  // createNew() async {
  //   await Get.toNamed(Routes.EDIT_LEAD, arguments: ['']);
  //   _const.KBasicInfoId.value = '';
  //   await clearSearchData();
  //   await getLeadList(callback: (addToList) {
  //     leadList.clear();
  //     leadList.addAll(addToList);
  //   });
  // }
}
