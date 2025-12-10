import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

import '../../../all_models.dart';

class SearchProductController extends GetxController {
  RxList<ProductList> popUpItemList = <ProductList>[].obs;
  String productLineId = '';
  String productCategoryId = '', searchProductName = '';
  late APIRepository appServices;
  RxBool showLoading = false.obs;
  List<ProductList> totalResultfromapi = [];
  @override
  void onInit() async {
    appServices = APIRepository();
    var arguments = Get.arguments;
    if (arguments != null && arguments is List) {
      productLineId = arguments.isNotEmpty ? arguments[0] ?? '' : '';
      productCategoryId = arguments.length > 1 ? Get.arguments[1] ?? '' : '';
    } else if (arguments != null && arguments is Map) {
      productLineId = arguments['ProductLineId'] ?? '';
      searchProductName = arguments['ProductName'] ?? '';
    }

    await getProductsPopUp(searchProductName);
    super.onInit();
  }

  getProductsPopUp(String search) async {
    try {
      popUpItemList.clear();

      showLoading.value = true;
      if (kOrderType != 'Complaint') {
        var response = await appServices.GetDetailsById(
            'Common',
            'GetAutoSearchProduct',
            '$productLineId?param_1=IsForSale&param_2=$search');
        if (response != null) {
          popUpItemList.value = List<ProductList>.from(
              response['items'].map((x) => ProductList.fromJson(x)));
        }
      } else {
        var response = await appServices.GetDetailsById(
            'Common',
            'GetProductVariantByIds',
            '$productLineId?param_1=$productCategoryId&param_2=&param_3=IsForSale&param_4=');
        if (response != null) {
          totalResultfromapi = List<ProductList>.from(
              response['items'].map((x) => ProductList.fromJson(x)));
          if (search.length > 2) {
            popUpItemList.value = totalResultfromapi
                .where((element) => (element.Name ?? '')
                    .toLowerCase()
                    .contains(search.toLowerCase()))
                .toList();
          } else {
            popUpItemList.value = totalResultfromapi;
          }
        }
      }

      showLoading.value = false;
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }
}
