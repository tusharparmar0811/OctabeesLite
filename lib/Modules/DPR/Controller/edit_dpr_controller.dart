import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/Controller/wbs_activity_controller.dart';
import 'package:octabees/Modules/DPR/View/popup_dpr_project_view.dart';
import 'package:octabees/Modules/MediaGallary/Controller/media_gallary_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';
import '../../CommonModules/Model/common_models.dart';
import '../../Documents/Controller/documents_controller.dart';

class EditDPRController extends GetxController {
  RxBool showLoading = false.obs;
  RxList<UserList> userList = <UserList>[].obs;
  var latitude = 'Getting Latitude..'.obs;
  var longitude = 'Getting Longitude..'.obs;
  String long = '', lat = '';
  var kDPR = DPR().obs;
  var DprOrderName = '';
  final DateTime today = DateTime.now();
  final DateTime dayBeforeYesterday =
      DateTime.now().subtract(const Duration(days: 2));
  late APIRepository http;

  @override
  void onInit() async {
    try {
      _const.kOrderType = 'DPR';
      http = APIRepository();
      _const.KBasicInfoId.value = '';
      // kDPR.value = DPR();
      _const.kIsApprovalPending.value = false;
      var arguments = Get.arguments;
      if (arguments != null) {
        _const.KBasicInfoId.value = arguments[0] ?? '';
      }
    } catch (ex) {
      InsertLog(ex);
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    _const.KIsLoading.value = true;
    showLoading.value = true;
    try {
      if (_const.KBasicInfoId.string == '') {
        kDPR.value.Date = DateTime.now();
        kDPR.value.FilledBy = _const.KUserId.toLowerCase();
        DprOrderName = kDPR.value.OrderNo ?? '';
      }
      await getUserList();
      await getDPRById();
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Fetching Data', Type: 2);
    }
    showLoading.value = false;
    _const.KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    _const.kIsApprovalPending.value = false;
    _const.KIsLoading.value = false;
    _const.KBasicInfoId.value = '';
    // kDPR.value.OrderNo='';
    DprOrderName = '';
    Get.delete<EditDPRController>();
    Get.delete<DocumentLibraryController>();
    Get.delete<MediaGallaryController>();
    super.onDelete();
  }

  getDPRById() async {
    try {
      if (_const.KBasicInfoId.value != '') {
        APIRepository http = APIRepository();
        var response = await http.GetDetailsById(
            'DPR', 'GetDPRById', _const.KBasicInfoId.value);
        if (response != null) {
          kDPR.value = DPR.fromJson(response[0]);
          DprOrderName = kDPR.value.OrderNo ?? '';
          _const.KJobId.value = 'null';
          kDPR.refresh();
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  showProjectPopup() async {
    showLoading.value = true;
    var result = await Get.to(() => const DPRProjectPopUpPageView());
    _const.KIsLoading.value = false;
    if (result != null) {
      ProjectList item = ProjectList.fromJson(result);
      kDPR.value.OrderNo = item.OrderNo ?? '';
      kDPR.value.OrderId = item.Id ?? '';
      DprOrderName = kDPR.value.OrderNo ?? '';
    } else {
      kDPR.value.OrderId = null;
      kDPR.value.OrderNo = null;
    }
    kDPR.refresh();
    showLoading.value = false;
  }

  getUserList() async {
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('User', 'GetUserList');
      if (response != null) {
        userList.value =
            List<UserList>.from(response.map((x) => UserList.fromJson(x)));

        for (var element in userList) {
          element.Name = element.UserName;
          element.Id = element.UserId;
        }
      }
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> saveDPR() async {
    try {
      kDPR.value.BranchId ??= _const.KBranchId;
      final WBSActivityController wbsController =
          Get.find<WBSActivityController>();
      kDPR.value.dPROrderProcessList = wbsController
          .dprOrderProcessModelList
          .where((item) =>
              item.TodaysCompletion != null &&
              item.TodaysCompletion != '' &&
              item.TodaysCompletion != '0')
          .toList();
          
      var response = await http.SaveData('DPR', 'SaveDPR', kDPR.toJson());
      if (response != null) {
        if (IsNullOrEmpty(response['error'])) {
          // kDPR.value = DPR.fromJson(response);
          _const.KBasicInfoId.value = kDPR.value.Id ?? '';
          kDPR.refresh();

          if(kDPR.value.dPROrderProcessList != null && kDPR.value.dPROrderProcessList!.isNotEmpty) {
            wbsController.getOrderProcessForAssignToByOrderId(kDPR.value.OrderId ?? '', dprDate: kDPR.value.Date);
          }
        } else {
          if (IsNullOrEmpty(kDPR.value.OrderId)) {
            showToastMessage('DPR already filled for same date.');
          } else {
            showToastMessage('DPR already filled for same project.');
          }
          return false;
        }
      }
    } catch (ex) {
      rethrow;
    }
    return true;
  }

  checkInDPRActivity() async {
    KIsLoading.value = true;
    try {
      locationServiceModel? locationDetails = await getLocation();
      if (locationDetails != null) {
        kDPR.value.CheckinLatitude = locationDetails.latitude;
        kDPR.value.CheckinLongitude = locationDetails.longitude;
        kDPR.value.CheckInLocation = locationDetails.address;
      } else {
        KIsLoading.value = false;
        showToastMessage('Location Is Required to Continue');
        return;
      }
      kDPR.value.CheckInDate = DateTime.now();
      kDPR.value.checkinfromMobile = true;
      var proceed = await saveDPR();
      if (proceed) {
        Get.back();
        showToastMessage(Type: 1, 'Checked In Successfully');
      }
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
  }

  saveDPRActivity() async {
    _const.KIsLoading.value = true;
    try {
      var proceed = await saveDPR();
      if (proceed) {
        // Get.back();
        showToastMessage(Type: 1, 'Saved Successfully');
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Erorr While Processing', Type: 2);
    }

    _const.KIsLoading.value = false;
  }

  submitDPRActivty() async {
    _const.KIsLoading.value = true;
    try {
      locationServiceModel? locationDetails = await getLocation();
      if (locationDetails != null) {
        kDPR.value.CheckoutLatitude = locationDetails.latitude;
        kDPR.value.CheckoutLongitude = locationDetails.longitude;
        kDPR.value.CheckOutLocation = locationDetails.address;
      } else {
        KIsLoading.value = false;
        showToastMessage('Location Is Required to Continue');
        return;
      }
      kDPR.value.CheckOutDate = DateTime.now();

      var proceed = await saveDPR();
      if (proceed) {
        // Get.back();
        showToastMessage(Type: 1, 'Submitted Successfully');
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Erorr While Processing', Type: 2);
    }
    _const.KIsLoading.value = false;
  }

  deleteDPR() async {
    try {
      var _response = await APIRepository()
          .GetDetailsById('DPR', 'DeleteDPRById', _const.KBasicInfoId.value);
      if (_response != null) {
        Get.back();
        showToastMessage('Deleted Successfully', Type: 1);
      } else {
        showToastMessage('Erorr While Deleting', Type: 2);
      }
    } catch (ex) {
      showToastMessage('Erorr While Deleting', Type: 2);
      InsertLog(ex);
    }
  }
}
