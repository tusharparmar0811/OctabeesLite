import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';

class ApprovalController extends GetxController {
  late APIRepository appService;
  late Storage localStorage;
  RxList<ApproveModel> approvalCountList = <ApproveModel>[].obs;
  RxList<ApproveModel> approvalList = <ApproveModel>[].obs;

  RxList<CategoryModel> visibleModules = <CategoryModel>[].obs;
  var approvalModel = ApproveModel().obs;
  RxList<ApprovalListApp> listOfOrder = <ApprovalListApp>[].obs;
  @override
  void onInit() {
    appService = APIRepository();
    localStorage = Storage();

    super.onInit();
  }

  @override
  void onReady() async {
    visibleModules.value = getApprovalVisibleModules();
    await getApprovalCount();
    KIsLoading.value = false;
    super.onReady();
  }

  getApprovalCount() async {
    KIsLoading.value = true;

    try {
      approvalCountList.clear();
      approvalList.clear();

      var response = await APIRepository().GetDetailsWithoutId('Approval',
          'GetApprovalList?UserId=$KUserId&userRole=$KUserRole&BranchId=$KBranchId');
      for (var item in response) {
        if (item != null) approvalList.add(ApproveModel.fromJson(item));
      }

      for (var module in visibleModules) {
        ApproveModel item = ApproveModel();
        item.ApprovalTypeName = module.name;
        for (var element in approvalList) {
          if (element.ApprovalTypeName == item.ApprovalTypeName) {
            item.TotalApprovals = element.TotalApprovals;
            item.ApprovalTypes = element.ApprovalTypes;
            break;
          }
        }
        approvalCountList.add(item);
      }

      for (var element in approvalCountList) {
        element.NameToShow = element.ApprovalTypeName;
        if (element.NameToShow == 'PurchaseOrder' ||
            element.NameToShow == 'PO') {
          element.NameToShow = 'Purchase Order';
        } else if (element.NameToShow == 'PaymentRequestForEmployee') {
          element.NameToShow = 'Employee Payment Request';
        } else if (element.NameToShow == 'PaymentRequestForVendor') {
          element.NameToShow = 'Vendor Payment Request';
        } else if (element.NameToShow == 'PurchaseRequisition') {
          element.NameToShow = 'Purchase Requisition';
        } else if (element.NameToShow == 'CustomerOrderNew') {
          element.NameToShow = 'Customer Order';
        } else if (element.NameToShow == 'WorkOrder') {
          element.NameToShow = 'Work Order';
        } else if (element.NameToShow == 'Receive_Stock') {
          element.NameToShow = 'Receive Stock';
        }
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Fetching Data', Type: 2);
    }
    approvalCountList.refresh();
    KIsLoading.value = false;
  }

  getApprovalList(ApproveModel selected) async {
    KIsLoading.value = true;
    try {
      listOfOrder.clear();
      approvalModel.value = selected;
      var response = await appService.GetDetailsWithoutId('Order',
          'GetApprovalList?type=${(selected.ApprovalTypeName ?? "").replaceAll(' ', '')}&BranchId=$KBranchId&userRole=$KUserRole');
      if (response != null) {
        listOfOrder.value = List<ApprovalListApp>.from(
            response.map((x) => ApprovalListApp.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
      showToastMessage('Error While Fetching Data', Type: 2);
    }
    listOfOrder.refresh();
    KIsLoading.value = false;
    update();
  }
}
