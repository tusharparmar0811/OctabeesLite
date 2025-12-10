import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../all_models.dart';

class CustomerPopupController extends GetxController {
  var leadSearch = LeadSearch();
  var draw = 0;
  var start = 0;
  int totalRecords = 0;

  RxList<CsvLead> customerList = <CsvLead>[].obs;
  RxBool showLoading = false.obs;
  var search = '';
  var plId = '';

  @override
  void onInit() async {
    search = Get.arguments?['search'] ?? '';
    plId = Get.arguments?['productLineId'] ?? '';
    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    showLoading.value = true;
    await searchBusinessName();
    showLoading.value = false;
    KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    KIsLoading.value = false;
    Get.delete<CustomerPopupController>();
    super.onDelete();
  }

  searchBusinessName() async {
    APIRepository http = APIRepository();
    try {
      draw += 1;
      leadSearch.BranchId = KBranchId;
      leadSearch.LeadType = 0;
      leadSearch.IsFromMobileAPP = true;
      leadSearch.draw = draw.toString();
      leadSearch.start = start;
      leadSearch.length = kLength;
      leadSearch.CompanyName = search;
      leadSearch.OrderType = kOrderType.toString();
      leadSearch.ProductLineId = plId;

      var response = await http.SaveData(
          'Lead', 'GetCustomerDetailsForMobileAPP', leadSearch.toJson());
      if (response != null) {
        start += kLength;
        totalRecords = response['recordsFiltered'];

        var addToList = List<CsvLead>.from(
            response['data'].map((x) => CsvLead.fromJson(x)));

        customerList.addAll(addToList);
      }
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Fetching Data', Type: 2);
      KIsLoading.value = false;
    }
  }

  onLazyLoad() async {
    KIsLoading.value = true;
    if (start < totalRecords) {
      await searchBusinessName();
    }
    KIsLoading.value = false;
  }
}
