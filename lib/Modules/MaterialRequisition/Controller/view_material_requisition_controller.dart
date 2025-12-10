import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/all_models.dart';

class MaterialRequisitionViewController extends GetxController {
  late APIRepository appServices;
  var kBasicInfoId = ''; //this is a  temp variable
  Rx<MaterialRequisitionList> materialrequisition =
      MaterialRequisitionList().obs;
  RxList<RequestedProductList> productList = <RequestedProductList>[].obs;
  LastApprovalDetailsModel approvalDetails = LastApprovalDetailsModel();
  String? showCheckMark = '';

  // #region Controller specific methods
  @override
  void onInit() {
    appServices = APIRepository();
    var arguments = Get.arguments;

    if (arguments != null && arguments is Map) {
      kBasicInfoId = arguments['Id'];
    }
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    try {
      KBasicInfoId.value = kBasicInfoId;
      await getRequestedProducts();
    } catch (ex) {
      showToastMessage('Error while fetching data', Type: 2);
      Get.back();
    }
    super.onReady();
  }

  void onDispose() async {
    Get.delete<MaterialRequisitionViewController>();
    KBasicInfoId.value = '';
    super.onDelete();
  }
  // #endregion

  getRequestedProducts() async {
    KIsLoading.value = true;
    try {
      var response = await appServices.GetDetailsByTwoParam(
          'MaterialRequisition',
          'GetRequestedProducts',
          KBasicInfoId.toString(),
          'MaterialRequisition');
      if (response != null) {
        var decodedJson = GetRequestedProducts.fromJson(response);
        materialrequisition.value = decodedJson.MaterialRequest!;
        productList.value = decodedJson.RequestedProduct ?? [];
        approvalDetails = decodedJson.LastApprovalDetails!;
        showCheckMark = decodedJson.SelectedCheckBox;
      }
    } on Exception catch (e) {
      InsertLog(e);
      rethrow;
    } finally {
      materialrequisition.refresh();
      productList.refresh();
      KIsLoading.value = false;
    }
  }
}
