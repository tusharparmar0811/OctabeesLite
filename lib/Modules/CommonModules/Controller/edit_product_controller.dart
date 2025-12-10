import 'dart:convert';

import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/View/popup_search_product_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as Const;
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../all_models.dart';

class ProductPageController extends GetxController {
  RxBool ShowLoading = false.obs;
  var index = 0;
  var ProductLineId;
  String? ReferenceId;
  Rx<BillingProductModel> billingProduct = BillingProductModel().obs;
  List<BillingProductModel> billingProductList = [];
  RxList<ApplicableUom> listOfUOM = <ApplicableUom>[].obs;
  late APIRepository appService;
  @override
  void onInit() async {
    try {
      appService = APIRepository();
      ShowLoading.value = true;
      ProductLineId = Get.arguments[0] ?? '';
      ReferenceId = Get.arguments[1] ?? '';
      index = Get.arguments[2] ?? '';
      var temp = Get.arguments[3];
      if (temp != null) {
        billingProductList = temp;
      }
      if (billingProductList.isNotEmpty && index != billingProductList.length) {
        billingProduct.value = billingProductList[index];
        await getApplicableUomByProductId(billingProduct.value.ProductId);
      } else {
        billingProductList.add(billingProduct.value);
      }
    } catch (ex) {
      InsertLog(ex);
    }
    ShowLoading.value = false;
    super.onInit();
  }

  void onDispose() async {
    Get.delete<ProductPageController>();
    super.onDelete();
  }

  ShowProductPopup() async {
    ShowLoading.value = true;
    var jsonValue = await Get.to(() => const SearchProductPopUp(),
        arguments: [ProductLineId]);
    if (jsonValue != null) {
      var returnedValues = ProductList.fromJson(jsonValue);
      billingProduct.value.Name = returnedValues.Name;
      // billingProduct.value.ProductCategoryId = returnedValues.ProductCategoryId;
      billingProduct.value.ProductId = returnedValues.Id;
      billingProduct.value.ProductVariantId = returnedValues.ProductVariantId;
      billingProduct.value.NoOfUnit = 1.00;
      billingProduct.value.ItemDescription = returnedValues.Description;
      billingProduct.value.UnitConversionId = returnedValues.UnitConversionId;
      await getApplicableUomByProductId(billingProduct.value.ProductId);
    }
    ShowLoading.value = false;
    update();
  }

  SaveBillingItem() async {
    try {
      billingProductList[index].Name = billingProduct.value.Name;
      billingProductList[index].ReferenceId = Const.KBasicInfoId.value;

      billingProductList[index].ProductId = billingProduct.value.ProductId;
      billingProductList[index].ProductVariantId =
          billingProduct.value.ProductVariantId;
      billingProductList[index].NoOfUnit = billingProduct.value.NoOfUnit;
      billingProductList[index].ItemDescription =
          billingProduct.value.ItemDescription;
      var jsonformat = json.decode(json.encode(billingProductList));
      var MainObject = {'lstBillingProducts': jsonformat};
      await appService.SaveData(
          'BillingProduct', 'SaveBillingItemForMobileApp', MainObject);
      Get.back();
      showToastMessage('saveSuccessfully'.tr, Type: 1);
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Saving Data', Type: 2);
    }
  }

  getApplicableUomByProductId(productId) async {
    if (!IsNullOrEmpty(productId)) {
      var _reponse = await appService.GetDetailsWithoutId(
          'Product', 'GetApplicableUomByProductId?ProductId=' + productId);

      if (_reponse != null) {
        listOfUOM.value = List<ApplicableUom>.from(
            _reponse.map((x) => ApplicableUom.fromJson(x)));
      }
    }
    listOfUOM.refresh();
  }
}
