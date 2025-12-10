import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_routes.dart';

import '../../../all_models.dart';
import '../../Others/app_constants.dart';

class RegularizationListController extends GetxController {
  RxBool showLoading = false.obs;
  var searchRegularization = RegularizationSearch().obs;
  late APIRepository appServices;
  RxList<RegularizationList> listOfRegularization = <RegularizationList>[].obs;

  RxList<IDValuePair> departmentCategoryDropDown = <IDValuePair>[].obs;
  RxList<IDValuePair> designationCategoryDropDown = <IDValuePair>[].obs;
  RxList<IDValuePair> leaveStatusCategoryDropDown = <IDValuePair>[].obs;
  RxList<UserList> searchUserList = <UserList>[].obs;
  RxString departmentId = ''.obs;
  RxString designationId = ''.obs;
  RxString leaveStatusId = ''.obs;
  RxString userId = ''.obs;

  var searchRegularizationList = RegularizationList();
  RxList<OrderNoList> searchProjectList = <OrderNoList>[].obs;
  int start = 0;
  int totalRecords = 0;
  int draw = 0;

  @override
  void onInit() {
    appServices = APIRepository();
    getUserList();
    getCategoryTypeByNameDesignation();
    getCategoryTypeByNameDepartment();
    getCategoryTypeByNameLeaveStatus();
    super.onInit();
  }

  @override
  void onReady() async {
    try {
      await getRegularizationList((output) {
        listOfRegularization.clear();
        listOfRegularization.addAll(output);
      });
    } catch (ex) {
      InsertLog(ex);
    }
    super.onReady();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<RegularizationListController>();
    super.onDelete();
  }

  search() async {
    start = 0;
    totalRecords = 0;

    await getRegularizationList((output) {
      listOfRegularization.clear();
      listOfRegularization.addAll(output);
    });
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getRegularizationList((output) {
        listOfRegularization.addAll(output);
      });
    }
  }

  getRegularizationList(
      Function(List<RegularizationList> value) callback) async {
    try {
      KIsLoading.value = true;

      searchRegularization.value.IsFromMobileAPP = true;
      searchRegularization.value.BranchId = KBranchId;
      searchRegularization.value.draw = draw.toString();
      searchRegularization.value.length = kLength;
      searchRegularization.value.start = start;
      searchRegularization.value.UserRole = [KUserRole];
      var response = await appServices.SaveData('Regularization',
          'GetRegularizationList', searchRegularization.toJson());
      if (response != null) {
        start += kLength;
        draw += 1;
        totalRecords = response['recordsFiltered'];
        var output = List<RegularizationList>.from(
            response['data'].map((x) => RegularizationList.fromJson(x)));
        callback(output);
      }
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  onListItemTap(id) async {
    await Get.toNamed(Routes.EditRegularization, arguments: [id]);
    await search();
  }

  clearSearch() async {
    searchRegularization.value = RegularizationSearch();
    departmentId = ''.obs;
    designationId = ''.obs;
    leaveStatusId = ''.obs;
    userId = ''.obs;
    await search();
  }

  getUserList() async {
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsByThreeParam(
          'AssetUsage',
          'GetEmployeeUserListByShowOwnData',
          KBranchId,
          KUserRole,
          'Regularization');
      if (response != null) {
        searchUserList.value =
            List<UserList>.from(response.map((x) => UserList.fromJson(x)));
      }
    } catch (ex) {
      rethrow;
    }
  }

  getCategoryTypeByNameDesignation() async {
    try {
      var response = await appServices.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Designation');
      if (response != null) {
        designationCategoryDropDown.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    designationCategoryDropDown.refresh();
  }

  getCategoryTypeByNameDepartment() async {
    try {
      var response = await appServices.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=Department');
      if (response != null) {
        departmentCategoryDropDown.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    departmentCategoryDropDown.refresh();
  }

  getCategoryTypeByNameLeaveStatus() async {
    try {
      var response = await appServices.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=LeaveStatus');
      if (response != null) {
        leaveStatusCategoryDropDown.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    leaveStatusCategoryDropDown.refresh();
  }
}
