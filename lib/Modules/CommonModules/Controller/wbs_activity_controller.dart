import 'package:get/get.dart';
import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/app_constants.dart';
import '../../Others/common.dart';

class WBSActivityController extends GetxController {
  var dprOrderProcessModelList = <DPROrderProcessList>[].obs;
  var taskSearch = TaskSearch();
  late APIRepository appService;
  String orderType = '';
  bool viewRight = false;
  String screenCode = '';
  String remarks = '';
  String? todaysCompletion = '';

  @override
  void onInit() {
    appService = APIRepository();
    setRights();
    checkRight();
    super.onInit();
  }

  setRights() {
    /* set Order wise screencode over here && Right code can be in any case (lower/caps) */
    // TODO: Set Rights Here
    orderType = kOrderType;
    if (kOrderType == 'Lead') {
      screenCode = 'LEAD_JOBS';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'Quotation') {
      screenCode = 'QUO_JOBS';
    } else if (kOrderType == 'Complaint') {
      orderType = 'Ticket';
      screenCode = 'COMPAINT_JOBS';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_JOBS';
    } else if (kOrderType == 'SubOrder') {
      screenCode = 'CUST_JOBS';
    } else if (kOrderType == 'Customer') {
      screenCode = 'CUSTOMER_TASKS';
    } else if (kOrderType == 'PurchaseOrder') {
      screenCode = 'PURC_JOBS';
    }
  }

  checkRight() {
    viewRight = ((hasRights(screenCode, 'VIEW') || hasRole('Administrator')) &&
        isModuleVisible(screenCode));
    viewRight = true;
  }

  getOrderProcessForAssignToByOrderId(String orderId , {DateTime? dprDate, Function? callback}) async {
    try {
      KIsLoading.value = true;
      update();

      var response = await appService.GetDetailsByFourParam(
          'DPR',
          'GetOrderProcessForAssignToByOrderId',
          KUserId,
          orderId,
          dprDate,
          'undefined');
      dprOrderProcessModelList.value = List<DPROrderProcessList>.from(
          response.map((x) => DPROrderProcessList.fromJson(x)));

      KIsLoading.value = false;
      update();
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
    }
  }
}
