import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/all_models.dart';

class QCInwardController extends GetxController {
  // #region Define variables
  late APIRepository appService;
  int draw = 0;
  int start = 0;
  int totalRecords = 0;
  RxList<QcInwardDatatableList> qcList = <QcInwardDatatableList>[].obs;
  Rx<QcInwardSearch> searchQCInward = QcInwardSearch().obs;
  RxList<QCHistoryDetails> historyList = <QCHistoryDetails>[].obs;
  QcInwardDatatableList selectedQCitem = QcInwardDatatableList();

  // #endregion
  // #region Controller Specific methods
  @override
  void onInit() {
    appService = APIRepository();
    setRights();
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    await getQCListing();
    super.onReady();
  }

  @override
  void onClose() {
    Get.delete<QCInwardController>();
    super.onClose();
  }

// #endregion
  setRights() {
    // TODO : Set Rights Here
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getQCListing();
    }
  }

  search() async {
    start = 0;
    totalRecords = 0;
    qcList.clear();
    await getQCListing(callback: (addToList) {
      qcList.clear();
      qcList.addAll(addToList);
    });
  }

  clearSearch() async {
    searchQCInward.value = QcInwardSearch();
    await search();
  }

  getQCListing({Function? callback, int? refetchIndex}) async {
    KIsLoading.value = true;
    try {
      if (refetchIndex == null) {
        searchQCInward.value.length = kLength;
        searchQCInward.value.start = start;
        start += kLength;
      } else {
        searchQCInward.value.length = 1;
        searchQCInward.value.start = refetchIndex;
      }
      draw++;
      searchQCInward.value.BranchId = KBranchId;
      searchQCInward.value.draw = draw.toString();

      var response = await appService.SaveData(
          'Inventory', 'GetQcInwardList', searchQCInward.toJson());
      if (response != null) {
        var addToList = List<QcInwardDatatableList>.from(
          response['data'].map((x) => QcInwardDatatableList.fromJson(x)),
        );
        if (refetchIndex == null) {
          totalRecords = response['recordsFiltered'];
          if (callback != null) {
            callback(addToList);
          } else {
            qcList.addAll(addToList);
          }
        } else {
          qcList.fillRange(refetchIndex, refetchIndex + 1, addToList.first);
        }
      }
    } on Exception {
      rethrow;
    } finally {
      KIsLoading.value = false;
      qcList.refresh();
    }
  }

  Future<void> getQcHistoryById(String? id) async {
    KIsLoading.value = true;
    historyList.clear();
    try {
      var response =
          await appService.GetDetailsById('Inventory', 'GetQcHistoryById', id);
      if (response != null) {
        var temp = List<QCHistoryDetails>.from(
          response.map((x) => QCHistoryDetails.fromJson(x)),
        );
        historyList.addAll(temp);
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      KIsLoading.value = false;
      historyList.refresh();
    }
  }
}
