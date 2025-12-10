import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';

import '../../../all_models.dart';

class DRPListController extends GetxController {
  RxBool showLoading = false.obs;
  var searchDPR = DPRSearch().obs;
  late APIRepository appServices;
  RxList<DPRList> listOfDPR = <DPRList>[].obs;
  var searchDPRList = DPRList();
  RxList<UserList> searchUserList = <UserList>[].obs;
  RxList<OrderNoList> searchProjectList = <OrderNoList>[].obs;
  int start = 0;
  int totalRecords = 0;
  int draw = 0;

  @override
  void onInit() {
    appServices = APIRepository();
    getUserList();
    getOrderNoListForDPR();
    super.onInit();
  }

  @override
  void onReady() async {
    try {
      await getDPRList((output) {
        listOfDPR.clear();
        listOfDPR.addAll(output);
      });
    } catch (ex) {
      InsertLog(ex);
    }

    super.onReady();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<DRPListController>();
    super.onDelete();
  }

  search() async {
    start = 0;
    totalRecords = 0;

    await getDPRList((output) {
      listOfDPR.clear();
      listOfDPR.addAll(output);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getDPRList((output) {
        listOfDPR.addAll(output);
      });
    }
  }

  getDPRList(Function(List<DPRList> value) callback) async {
    try {
      _const.KIsLoading.value = true;

      searchDPR.value.IsFromMobileAPP = true;
      searchDPR.value.BranchId = _const.KBranchId;
      searchDPR.value.draw = draw.toString();
      searchDPR.value.length = _const.kLength;
      searchDPR.value.start = start;
      searchDPR.value.AdditionalField = [];
      var response = await appServices.SaveData(
          'DPR', 'GetDPRList?userrole=' + _const.KUserRole, searchDPR.toJson());
      if (response != null) {
        start += _const.kLength;
        draw += 1;
        totalRecords = response['recordsFiltered'];
        var output = List<DPRList>.from(
            response['data'].map((x) => DPRList.fromJson(x)));
        // Const.KIsLoading.value = false;
        for (var item in output) {
          if (IsNullOrEmpty(item.orderNoForMobile)) {
            item.orderNoForMobile = item.OrderNo;
          }
        }
        callback(output);
        // listOfDPR.addAll(output);
      }
    } catch (ex) {
      InsertLog(ex);
    }
    _const.KIsLoading.value = false;
  }

  onListItemTap(id) async {
    await Get.toNamed(Routes.Edit_DPR, arguments: [id]);
    await search();
  }

  clearSearch() async {
    searchDPR.value = DPRSearch();
    await search();
  }

  getUserList() async {
    try {
      var _response =
          await appServices.GetDetailsWithoutId('User', 'GetUserList');
      if (_response != null) {
        searchUserList.value =
            List<UserList>.from(_response.map((x) => UserList.fromJson(x)));
        for (var element in searchUserList) {
          element.Name = element.UserName;
          element.Id = element.UserId;
        }
        searchUserList.refresh();
        searchDPR.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getOrderNoListForDPR() async {
    try {
      var _response = await appServices.GetDetailsByThreeParam(
          'Order',
          'GetOrderNoListForDPR',
          null,
          _const.KBranchId,
          'CustomerOrder,SubOrder,CustomerOrderNew,Lead,SubProject');
      if (_response != null) {
        searchProjectList.value = List<OrderNoList>.from(
            _response.map((x) => OrderNoList.fromJson(x)));
        for (var element in searchProjectList) {
          element.Name = element.OrderNo;
        }
        searchProjectList.refresh();
        searchDPR.refresh();
      }
    } catch (e) {
      InsertLog(e);
    }
  }
}
