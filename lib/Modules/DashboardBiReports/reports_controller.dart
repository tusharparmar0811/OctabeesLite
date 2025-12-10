import 'dart:async';

import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/all_models.dart';

class ReportsController extends GetxController {
  late APIRepository appService;
  RxList<GroupList> reportGroupList = <GroupList>[].obs;
  RxList<ReportList> reportList = <ReportList>[].obs;

  GroupList selectedItem = GroupList();
  int start = 0, totalRecords = 0, draw = 1;
  String? searchReport;
  @override
  void onInit() async {
    appService = APIRepository();
    super.onInit();
  }

  @override
  void onReady() async {
    await getReportGroupList();
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    reportGroupList.clear();
    Get.delete<ReportsController>();
    super.onDelete();
  }

  getReportGroupList() async {
    KIsLoading.value = true;
    try {
      GroupList fav = GroupList();
      fav.GroupName = 'FAVOURITE REPORTS';

      var _response = await appService.GetDetailsWithoutId(
          'ReportGroup', 'GetReportGroupList');
      if (_response != null) {
        var list =
            List<GroupList>.from(_response.map((x) => GroupList.fromJson(x)));
        reportGroupList.add(fav);
        reportGroupList.addAll(list);
        reportGroupList.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
    KIsLoading.refresh();
  }

  getReportList() async {
    KIsLoading.value = true;
    try {
      var searchData = ReportGroupSearch();
      searchData.length = kLength + 5;
      searchData.start = start;
      searchData.draw = draw.toString();
      searchData.Search = null;
      searchData.ReportName = searchReport;
      if (IsNullOrEmpty(searchReport)) {
        if ((selectedItem.GroupName ?? '')
            .toLowerCase()
            .contains('favourite')) {
          searchData.IsFavourite = true;
        } else {
          searchData.DataReportGroupId = selectedItem.DataGroupId;
          searchData.IsFavourite = null;
        }
      } else {
        searchData.DataReportGroupId = null;
        searchData.IsFavourite = null;
      }
      searchData.TenantId = KTenantId;
      var _response =
          await appService.SaveData('ReportGroup', 'GetReportList', searchData);
      if (_response != null) {
        var itemToAdd = List<ReportList>.from(
            _response['data'].map((x) => ReportList.fromJson(x)));
        if (itemToAdd.isNotEmpty) {
          draw++;
          start = start + kLength + 5;
          totalRecords = _response['recordsFiltered'];
          reportList.addAll(itemToAdd);
          reportList.refresh();
        }
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Fetching Data!', Type: 2);
    }
    Timer sessionTimer = Timer(Duration.zero, () {});
    sessionTimer = Timer(const Duration(seconds: 3), () {
      KIsLoading.value = false;
      KIsLoading.refresh();
      sessionTimer.cancel();
    });
  }

  clearListParam() {
    draw = 1;
    start = 0;
    totalRecords = 0;
    reportList.clear();
  }

  refreshList() async {
    await clearListParam();
    await getReportList();
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getReportList();
    }
  }

  addFavourites(id) async {
    try {
      var data = {
        'Id': null,
        'DataReportId': id,
        'UserId': KUserId,
      };
      await appService.SaveData('ReportGroup', 'AddFavourites', data);
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Saving Data!', Type: 2);
    }
  }

  removeFavourites(id) async {
    try {
      var data = {
        'Id': null,
        'DataReportId': id,
        'UserId': KUserId,
      };
      await appService.SaveData('ReportGroup', 'RemoveFavourites', data);
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Saving Data!', Type: 2);
    }
  }
}
