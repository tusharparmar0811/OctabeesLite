import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/all_models.dart';

import '../../Others/app.dart';
import '../../Others/app_routes.dart';
import '../../Others/common_widgets.dart';

class ManufacturingorderListingController extends GetxController {
  late APIRepository appService;

  RxList<ManufacturingOrderViewModel> manufacturingOrderViewModelList =
      <ManufacturingOrderViewModel>[].obs;
  var manufacturingOrderSearch = ManufacturingOrderSearch().obs;
  RxList<LeadStatusViewModel> processStatusList = <LeadStatusViewModel>[].obs;
  RxList<String> statusList = <String>[].obs;

  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  var isLoading = false.obs;
  RxBool clearQuickSearch = false.obs;
  var pendingQty = 0.0;
  @override
  void onInit() async {
    _const.kOrderType = 'ManufacturingOrder';
    isLoading.value = true;
    appService = APIRepository();
    isLoading.value = false;
    super.onInit();
  }

  @override
  void onReady() async {
    _const.KIsLoading.value = true;
    await getStatusData();

    await getManufacturingOrderList();
    _const.KIsLoading.value = false;

    super.onReady();
  }

  void onDispose() async {
    Get.delete<ManufacturingorderListingController>();
    super.onDelete();
  }

  getManufacturingOrderList({Function? callback}) async {
    _const.KIsLoading.value = true;
    try {
      draw++;
      manufacturingOrderSearch.value.BranchId = _const.KBranchId;
      manufacturingOrderSearch.value.draw = draw.toString();
      manufacturingOrderSearch.value.start = start;
      manufacturingOrderSearch.value.length = _const.kLength;
      var _response = await appService.SaveData('ManufacturingOrder',
          'GetManufacturingOrderList', manufacturingOrderSearch.value.toJson());
      if (_response != null) {
        start += _const.kLength;

        totalRecords = _response['recordsFiltered'];
        var addToList = List<ManufacturingOrderViewModel>.from(
          _response['data'].map((x) => ManufacturingOrderViewModel.fromJson(x)),
        );

        if (callback != null) {
          callback(addToList);
        } else {
          manufacturingOrderViewModelList.addAll(addToList);
        }
      }
      manufacturingOrderViewModelList.refresh();
      update();
    } catch (ex) {
      _const.KIsLoading.value = false;
      update();
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
      InsertLog(ex);
    }
    update();
    _const.KIsLoading.value = false;
  }

  getStatusData() async {
    try {
      var _response = await appService.GetDetailsWithoutId(
          'Lead',
          'GetLeadStatusById?ProcessLineId=null'
              '&ProcessFor=${_const.kOrderType}'
              '&OrderId=null'
              '&ProcessStatusType=Status'
              '&CategoryId=undefined'
              '&SubCategoryId=undefined'
              '&IsFromList=undefined');
      if (_response != null) {
        statusList.clear();

        processStatusList.value = List<LeadStatusViewModel>.from(
            _response.map((x) => LeadStatusViewModel.fromJson(x)));
        for (var item in processStatusList) {
          statusList.add(item.Name.toString());
        }
      }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
    statusList.refresh();
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getManufacturingOrderList();
    }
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
                      manufacturingOrderSearch.value.OrderNo = null;
                      manufacturingOrderSearch.value.ProcessStatus = null;
                      draw = 0;
                      start = 0;
                      clearSearchData();
                      Get.back();
                      await getManufacturingOrderList(callback: (addToList) {
                        manufacturingOrderViewModelList.clear();
                        manufacturingOrderViewModelList.addAll(addToList);
                      });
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
                      totalRecords = 0;
                      start = 0;
                      Get.back();
                      await getManufacturingOrderList(callback: (addToList) {
                        manufacturingOrderViewModelList.clear();
                        manufacturingOrderViewModelList.addAll(addToList);
                      });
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
                      value: manufacturingOrderSearch.value.OrderNo,
                      label: 'OrderNo' ':',
                      onChanged: (value) {
                        manufacturingOrderSearch.value.OrderNo = value;
                      },
                    ),
                    CommonDropDownUsingStringList(
                      value: manufacturingOrderSearch.value.ProcessStatus,
                      label: 'Status',
                      dropDownElements: statusList,
                      onChanged: (dynamic newSelectedValue) async {
                        manufacturingOrderSearch.value.ProcessStatus =
                            newSelectedValue;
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

  clearSearchData() async {
    clearQuickSearch.value = false;
    update();
  }

  onListItemTap(id) async {
    _const.KBasicInfoId.value = '';
    await Get.toNamed(Routes.ManufacturingOrderView, arguments: [id]);
    _const.KBasicInfoId.value = '';
  }
}
