import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app.dart';

import '../../../all_models.dart';

class CompetitorController extends GetxController {
  Rx<TextEditingController> quickSearch = TextEditingController().obs;
  late APIRepository appService;
  String productlineId = '';
  RxList<CompetitorNames> competitorNameList = <CompetitorNames>[].obs;

  @override
  void onInit() {
    var arguments = Get.arguments as List;
    productlineId = arguments.isNotEmpty ? arguments[0].toString() : '';
    appService = APIRepository();
    super.onInit();
  }

  @override
  void onReady() async {
    await getCompetitorNames('');
    super.onReady();
  }

  void onDispose() async {
    competitorNameList.clear();
    Get.delete<CompetitorController>();
    super.onDelete();
  }

  getCompetitorNames(String search) async {
    KIsLoading.value = true;
    update();
    try {
      competitorNameList.clear();
      var response = await appService.GetDetailsWithoutId('Lead',
          'GetCompetitorNames?Seachstr=null&IsFromMobileAPP=true&ProductLineId=$productlineId');
      if (response != null) {
        competitorNameList.value = List<CompetitorNames>.from(
            response['items'].map((x) => CompetitorNames.fromJson(x)));
      }
      competitorNameList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
    update();
  }
}
