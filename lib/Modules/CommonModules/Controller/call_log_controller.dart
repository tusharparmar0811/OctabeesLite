import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../Model/common_models.dart';

class CallLogController extends GetxController {
  late APIRepository appService;
  RxList<CallStatusModel> callStatusList = <CallStatusModel>[].obs;
  String referenceId = '';
  var callLog = CallLog().obs;
  @override
  void onInit() {
    appService = APIRepository();
    callLog.value.CallDateTime = DateTime.now();

    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    referenceId = Get.arguments != null ? Get.arguments[0] : '';
    await getCallStatusData();
    callLog.refresh();
    KIsLoading.value = false;

    super.onReady();
  }

  getCallStatusData() async {
    try {
      var response =
          await appService.GetDetailsWithoutId('Lead', 'GetCallStatusData');
      if (response != null) {
        callStatusList.value = List<CallStatusModel>.from(
            response.map((x) => CallStatusModel.fromJson(x)));
      }
      callStatusList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
  }

  saveCallLog() async {
    try {
      KIsLoading.value = true;
      update();
      callLog.value.ReferenceId = referenceId;
      var response =
          await appService.SaveData('Lead', 'CreateCallLog', callLog.toJson());
      if (response != null) {
        if (!IsNullOrEmpty(callLog.value.CallDescription)) {
          var note = Note();
          note.ReferenceId = referenceId;
          note.NoteContent = callLog.value.CallDescription;
          response =
              await appService.SaveData('Lead', 'CreateNote', note.toJson());
        }
        KIsLoading.value = false;
        Get.back();
        showToastMessage('Save Successfully'.tr, Type: 1);
        update();
      }
    } catch (ex) {
      KIsLoading.value = false;
      showToastMessage('Error While Saving Data'.tr, Type: 2);
      update();
      InsertLog(ex);
    }
  }
}
