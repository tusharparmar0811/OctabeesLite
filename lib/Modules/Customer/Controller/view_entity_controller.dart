import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/all_models.dart';

class ViewEntityController extends GetxController {
  String showEntityName = 'Customer';
  String entityType = 'Customer';
  late APIRepository appService;
  Rx<EntityList> entityDetails = EntityList().obs;
  RxList<ViewAdditinalFieldDetails> additionalfields =
      <ViewAdditinalFieldDetails>[].obs;
  @override
  void onInit() {
    appService = APIRepository();

    var arguments = Get.arguments;
    String basicInfoId = '';
    if (arguments != null && arguments is Map) {
      basicInfoId = arguments['Id'] ?? '';
      entityType = arguments['EntityType'] ?? '';
      var item = arguments['EntityList'];
      entityDetails.value = EntityList.fromJson(item);
      showEntityName = getOrderNameToShow(entityType);
      _const.kOrderType = entityType;
    }
    super.onInit();
    _const.KBasicInfoId.value = basicInfoId;
  }

  @override
  Future<void> onReady() async {
    _const.KIsLoading.value = true;
    // await getEntityDetailsById();
    await getAdditionalFieldsAnswer();
    _const.KIsLoading.value = false;
    super.onReady();
  }

  void onDispose() async {
    Get.delete<ViewEntityController>();
    super.onDelete();
  }

  getAdditionalFieldsAnswer() async {
    try {
      var _response = await appService.GetDetailsById(
          'AdditionalField', 'GetAdditionalFieldsAnswer', _const.KBasicInfoId);
      if (_response != null) {
        additionalfields.value = List<ViewAdditinalFieldDetails>.from(
            _response.map((e) => ViewAdditinalFieldDetails.fromJson(e)));
      }
    } catch (e) {
      InsertLog(e);
    }
  }
}
