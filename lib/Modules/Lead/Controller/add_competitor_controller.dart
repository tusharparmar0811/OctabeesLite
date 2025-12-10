import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/common.dart';

import '../../../all_models.dart';
import '../../CommonModules/View/popup_competitor_view.dart';
import '../../Others/app.dart';
import '../../Others/app_constants.dart' as _const;
import '../../Others/common_widgets.dart';

class AddCompetitorController extends GetxController {
  Rx<CompetitorDataListModel> competitorDetails = CompetitorDataListModel().obs;
  String referenceId = '';
  String productLineId = '';
  late APIRepository appService;
  String competitorId = '';
  RxBool showCompLoading = false.obs;

  @override
  void onInit() {
    appService = APIRepository();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      competitorId = arguments['CompetitorId'];
      referenceId = arguments['ReferenceId'];
      productLineId = arguments['ProductLineId'];
    }
    super.onInit();
  }

  @override
  void onReady() async {
    showCompLoading.value = true;
    update();
    competitorDetails.value.ReferenceId = referenceId;
    await getCompetitor();
    showCompLoading.value = false;
    update();
    super.onReady();
  }

  getCompetitor() async {
    try {
      if (IsNullOrEmpty(competitorId)) {
        var _reponse = await appService.GetDetailsWithoutId(
            'Lead', 'GetCompetitorDetailsById?ID=' + competitorId);
        if (_reponse != null) {
          competitorDetails.value = CompetitorDataListModel.fromJson(_reponse);
        }
      }
      competitorDetails.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  savecompetitor() async {
    try {
      var _response = await appService.SaveData(
          'Lead', 'SaveCompetitorDetails', competitorDetails.toJson());
      if (_response == 2) {
        showToastMessage('Competitor Already Exist', Type: 4);
      } else {
        showToastMessage('Saved Successfully', Type: 1);
        Navigator.pop(Get.context!);
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  onCompetitorNameTap() async {
    try {
      CompetitorNames result = await Get.to(() => const CompetitorPopUp(),
          arguments: [productLineId]);
      _const.KIsLoading.value = true;
      update();
      competitorDetails.value.CompetitorName = result.CompetitorName;
      competitorDetails.value.CompetitorId = result.Id;
      _const.KIsLoading.value = false;
      competitorDetails.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
    }
  }
}
