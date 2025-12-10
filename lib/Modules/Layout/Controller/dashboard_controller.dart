import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/extension.dart';

class MobileDashboardController extends GetxController {
  ExpansionTileController expansionTileController = ExpansionTileController();

  late APIRepository appService;
  var dio = Dio(BaseOptions(
      baseUrl: '$KURL/BI/',
      receiveDataWhenStatusError: true,
      headers: {
        'Content-type': 'application/json',
        'Accept': 'application/json',
        'TenantId': KTenantId,
        'Authorization': KToken,
        'timezoneid': KTimezoneId,
        'userId': KUserId
      }));
  RxList<CounterModel> counterList = <CounterModel>[].obs;
  RxBool dashboardLoading = false.obs;
  @override
  void onInit() {
    appService = APIRepository();
    super.onInit();
  }

  @override
  onReady() async {
    addFakeEntriesforLoading(6);
    await getMobileDashboard();
    super.onReady();
  }

  @override
  void onClose() {
    Get.delete<MobileDashboardController>();
    super.onClose();
  }

  void onDispose() async {
    Get.delete<MobileDashboardController>();
    super.onDelete();
  }

  saveData(
    controller,
    methodName,
    data, {
    ProgressCallback? onSendProgress,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      var response = await dio.post(
        'api/$controller/$methodName',
        queryParameters: queryParameters,
        data: data,
        onSendProgress: onSendProgress,
      );
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return;
      }
    } on DioException catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  getMobileDashboard() async {
    bool isCounterloaded = false;
    try {
      dashboardLoading.value = true;

      if (KBranchId.hasValue) {
        var data = {
          'UserRole': KUserRole,
        };
        var response =
            await appService.SaveData('Dashboard', 'GetMobileDashboard', data);
        if (response != null) {
          var reportList = List<BIDashboardReport>.from(
              response.map((x) => BIDashboardReport.fromJson(x)));
          if (reportList.isNotEmpty) {
            for (var report in reportList) {
              ReqParam data = ReqParam();
              data.BranchId = KBranchId;
              data.TenantId = KTenantId;
              data.UserId = KUserId;
              data.Action = 'GetComponents';
              data.ReportId = report.DataReportId;
              data.UniqueName = report.DataReportId.toString();
              data.IsMobileApp = true;
              data.Filters = {
                'DateFilterName': 'Month',
                'DateFilterValue': '1',
                'UserId': KUserId,
                'TenantId': KTenantId,
                // 'TenantCode': KTenantCode,
                'BranchId': KBranchId,
                'ProductLine': null,
                'IsMobileApp': 'true',
              };
              data.DataProjectName = 'localhost';

              var innerReponse =
                  await saveData('Template', 'GetTemplateData', data.toJson());
              if (innerReponse != null) {
                // log(innerReponse.toString());
                var responseList = List<ComponentsRequest>.from(
                    innerReponse.map((x) => ComponentsRequest.fromJson(x)));

                var componantList = responseList
                    .where((element) => element.ToolType == 'Counter')
                    .toList();
                if (componantList.isNotEmpty) {
                  for (var item in componantList) {
                    if (item.Results['err'] == '3') {
                      throw Exception(item.Results['msg']);
                    }
                    if (item.Results['Data'] != null) {
                      if (item.Results['Data']['counter'] != null) {
                        isCounterloaded = true;
                        counterList.clear();
                        var counters = item.Results['Data']['counter'];
                        var countersInModel = List<CounterModel>.from(
                            counters.map((x) => CounterModel.fromJson(x)));
                        for (var counter in countersInModel) {
                          if (counter.ColumnName.hasValue) {
                            counterList.add(counter);
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          } else {
            counterList.clear();
            showDashboard.value = false;
          }
        }
      }
      counterList.refresh();
    } catch (e) {
      // showToastMessage('Error While Fetchig Dashboard Data', Type: 2);
      log(e.toString());
      showDashboard.value = false;
    } finally {
      if (!isCounterloaded) {
        showDashboard.value = false;
        expansionTileController.collapse();
      } else {
        expansionTileController.expand();
      }
      dashboardLoading.value = false;
      dashboardLoading.refresh();
      showDashboard.refresh();
    }
  }

  void addFakeEntriesforLoading(int count) {
    for (var i = 0; i <= count; i++) {
      var item = CounterModel();
      counterList.add(item);
    }
  }
}
