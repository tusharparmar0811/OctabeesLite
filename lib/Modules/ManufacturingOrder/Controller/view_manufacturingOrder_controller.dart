import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/all_models.dart';

import '../../Others/app.dart';

class ManufacturingOrderController extends GetxController {
  late APIRepository appService;
  var manufacturingDataGetAll = ManufacturingDataGetAll().obs;
  RxList<WorkCenterInfo> workCenterInfo = <WorkCenterInfo>[].obs;
  String? manufacturingOrderMaterialCost = '0.0',
      manufacturingOrderLabourCost = '0.0',
      manufacturingOrderManufacturingOverhead = '0.0';
  var modpr = MODRP().obs;
  List<RoutingDRPViewModel>? routingDRPViewModel = <RoutingDRPViewModel>[].obs;

  @override
  void onInit() async {
    try {
      _const.kOrderType = 'ManufacturingOrder';
      appService = APIRepository();
      var arguments = Get.arguments;
      if (arguments != null && arguments is List) {
        _const.KBasicInfoId.value = Get.arguments[0] ?? '';
      }
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    super.onInit();
  }

  @override
  void onReady() async {
    _const.KIsLoading.value = true;
    await getManufacturingOrderById();
    await getWorkcentersByRoutingNo();
    await getProductionCosting();
    await getRoutingData();
    _const.KIsLoading.value = false;

    super.onReady();
  }

  void onDispose() async {
    Get.delete<ManufacturingOrderController>();
    super.onDelete();
  }

  getManufacturingOrderById() async {
    try {
      var _response = await appService.GetDetailsWithoutId(
          'ManufacturingOrder',
          'GetManufacturingOrderById/?Id=' +
              _const.KBasicInfoId.value +
              '&BranchId=' +
              _const.KBranchId);
      if (_response != null) {
        manufacturingDataGetAll.value =
            ManufacturingDataGetAll.fromJson(_response);
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getWorkcentersByRoutingNo() async {
    try {
      var _response = await appService.GetDetailsByExtraParam(
          'JobRecording',
          'GetWorkcentersByRoutingNo',
          manufacturingDataGetAll.value.ManufacturingOrderData!.Id ?? '',
          null,
          _const.KBranchId);
      if (_response != null) {
        workCenterInfo.value = List<WorkCenterInfo>.from(
            _response.map((x) => WorkCenterInfo.fromJson(x)));
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getProductionCosting() async {
    try {
      if (manufacturingDataGetAll.value.ManufacturingOrderData!.RoutingId !=
              null &&
          manufacturingDataGetAll.value.ManufacturingOrderData!.Id != null) {
        var _response = await appService.GetDetailsByExtraParam(
            'ManufacturingOrder',
            'GetProductionCosting',
            manufacturingDataGetAll.value.ManufacturingOrderData!.Id ?? '',
            manufacturingDataGetAll.value.ManufacturingOrderData!.RoutingId ??
                '',
            _const.KBranchId);
        if (_response != null) {
          var cost = _response.split(',');
          manufacturingOrderMaterialCost = cost[0];
          manufacturingOrderLabourCost = cost[1];
          manufacturingOrderManufacturingOverhead = cost[2];
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getRoutingData() async {
    try {
      var _response = await appService.GetDetailsById(
          'ManufacturingOrder', 'GetRoutingData', _const.KBranchId);
      if (_response != null) {
        modpr.value = MODRP.fromJson(_response);
        if (modpr.value.RoutingData != null) {
          routingDRPViewModel = modpr.value.RoutingData
              ?.where((element) =>
                  element.ID ==
                  manufacturingDataGetAll
                      .value.ManufacturingOrderData?.RoutingId)
              .toList();
          return routingDRPViewModel;
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }
}
