import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/Controller/call_log_controller.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/CommonModules/View/competitor_tab_view.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../all_models.dart';
import '../../CommonModules/View/send_letter_view.dart';

class LeadViewController extends GetxController {
  final localStorage = Storage();
  RxBool isAddNoteVisible = false.obs;
  RxBool isGeoLocationAvailable = false.obs;
  Rx<ViewLeadDetailsModel> leadView = ViewLeadDetailsModel().obs;
  List<BillingProductListModel> editBillingProductList = [];
  List<CompetitorDataListModel> competitorListing = [];
  String? Latitude;
  String? Longitude;
  // List<ViewAdditionalFieldDetails> additionalFieldList = [];
  RxList<DateWiseNoteList> noteViewList = <DateWiseNoteList>[].obs;
  bool openCallLog = false, showProductTabVisible = false;
  RxBool isOnline = false.obs;
  int taskStart = 10;
  int taskDraw = 0;
  int taskTotalRecords = 0;
  var taskSearch = TaskSearch();
  RxBool initLoading = false.obs;
  String forTreadingProductLine = '';
  late APIRepository appService;
  RxList<CallLogList> CALL = <CallLogList>[].obs;
  Rx<CallLogSearch> _callLogSearch = CallLogSearch().obs;
  var calllogsearch = CallLogSearch().obs;
  int draw = 0;
  int start = 0;
  var callLog = CallLog().obs;
  late CallLogController _controller;

  @override
  void onInit() async {
    appService = APIRepository();
    super.onInit();
    _controller = Get.put(CallLogController());
    kIsApprovalPending.value = false;
    kOrderType = 'Lead';
    openCallLog = checkRightWithVisibility('Lead', 'LEAD_CALL_LOG', 'VIEW');
    var arguments = Get.arguments;
    if (arguments != null && arguments is List) {
      KBasicInfoId.value = Get.arguments[0] ?? '';
    }
    getCallLog();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    kShowAddMedia.value = true;
    kOrderType = 'Lead';
    forTreadingProductLine = await localStorage.getItem('ForTreading');
    try {
      await refreshLead();
    } catch (ex) {
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
    }
    KIsLoading.value = false;

    // isOnline.value = await CheckConnectivity();
    super.onReady();
  }

  void onDispose() async {
    kShowAddMedia.value = true;
    KBasicInfoId.value = '';
    KJobId.value = '';
    kProductline = ''; //USED IN MEDIAGALLARY
    kOrderType = '';
    kIsApprovalPending.value = false;
    Get.delete<LeadViewController>();
    super.onDelete();
  }

  getViewLeadDetails() async {
    try {
      // var kIsOnline = await CheckConnectivity();
      dynamic response;
      // if (!kIsOnline) {
      //   var jsonData = await localStorage
      //       .getItem('ViewLeadDetails_${KBasicInfoId.string}');
      //   response = json.decode(jsonData);
      // } else {
      response = await appService.GetDetailsWithoutId('Lead',
          'ViewLeadDetails?LeadId=${KBasicInfoId.string}&CostingId=null&ExtraData=false');
      // }
      leadView.value = ViewLeadDetailsModel.fromJson(response);
      for (ViewAdditinalFieldDetails item
          in leadView.value.AdditionalFieldList.value
            ..where((element) => (element.AdditionalFieldName == 'Latitude' ||
                element.AdditionalFieldName == 'Longitude'))) {
        if (item.FieldName == 'Latitude') {
          Latitude = item.Answer;
        }
        if (item.FieldName == 'Longitude') {
          Longitude = item.Answer;
        }
      }

      kIsDisableFields.value = leadView.value.IsDisableFields ?? false;
      kIsApprovalPending.value =
          leadView.value.LastApprovalDetails?.IsApprovalPending ?? false;
      kProductline =
          leadView.value.ProductCategoryId ?? ''; //USED IN MEDIAGALLARY
      KBasicInfoId.value = leadView.value.Id ?? '';
      editBillingProductList = leadView.value.BillingProductListing ?? [];
      competitorListing = leadView.value.CompetitorDataList ?? [];
      competitorList.value = leadView.value.CompetitorDataList ?? [];
      competitorList.refresh();
      showProductTabVisible = false;
      if (!IsNullOrEmpty(leadView.value.ProductCategory)) {
        var check =
            forTreadingProductLine.contains(leadView.value.ProductCategory!);
        if (check) {
          showProductTabVisible = true;
        }
      }
      await checkGeoLocationAvailable();
      mediaGalleryController.checkRights();
      leadView.refresh();
      update();
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  onLeadEdit({bool isConvert = false, Function? callback}) async {
    await Get.toNamed(Routes.EDIT_LEAD, arguments: {
      'Id': KBasicInfoId.value,
      'CheckConvertCaseFieldValidation': isConvert
    });
    if (callback == null) {
      await refreshLead();
    } else {
      callback();
    }
  }

  checkGeoLocationAvailable() async {
    var response = await appService.GetDetailsWithoutId('Lead',
        'CheckGeoLocationField?ProductLineId=${leadView.value.ProductCategoryId ?? ''}');
    if (response) {
      isGeoLocationAvailable.value = true;
    } else {
      isGeoLocationAvailable.value = false;
    }
    update();
  }

  saveGeoLocation() async {
    try {
      KIsLoading.value = true;
      update();
      locationServiceModel? result = await getLocation();
      if (result != null) {
        var response = await appService.GetDetailsWithoutId('Lead',
            'SaveGeoLocation?LeadId=$KBasicInfoId&Latitude=${result.latitude}&Longitude=${result.longitude}&ProductLineId=${leadView.value.ProductCategoryId}');
        if (response != null && response != null) {
          showToastMessage('Geo Location Updated Successfully!', Type: 1);
          await refreshLead();
        }
      } else {
        showToastMessage('Location Permission Is Required!');
      }
      update();
    } catch (ex) {
      showToastMessage('There Is Some Error!');
      update();
      InsertLog(ex);
    } finally {
      KIsLoading.value = false;
    }
    KIsLoading.value = false;
  }

  sendLetter() async {
    var map = {
      'PageType': kOrderType,
      'ReferenceId': KBasicInfoId.value,
      'ProductLineId': leadView.value.ProductCategoryId,
      'CategorId': leadView.value.Category,
      'SubCategoryId': leadView.value.SubCategory,
      'EmailId': leadView.value.Email,
      'OrderPrefix': '${leadView.value.LeadPrefix}${leadView.value.LeadNo}',
      'ProcessStatusId': leadView.value.LeadStatus,
    };
    await Get.to(() => const SentLetter(), arguments: map);
    await refreshLead();
  }

  convertToQuotation() async {
    var leadId = KBasicInfoId.value;
    kIsApprovalPending.value = false;
    Map? arguments = {
      'LeadId': leadId,
      'OrderType': 'Quotation',
      'ConvertFromOrderType': 'Lead',
    };
    await Get.toNamed(Routes.EditOrder, arguments: arguments)
        ?.then((value) async {
      kIsDisableFields.value = leadView.value.IsDisableFields ?? false;
      kIsApprovalPending.value =
          leadView.value.LastApprovalDetails?.IsApprovalPending ?? false;
      kProductline =
          leadView.value.ProductCategoryId ?? ''; //USED IN MEDIAGALLARY
      KBasicInfoId.value = leadView.value.Id ?? leadId;
      kOrderType = 'Lead';
      await refreshLead();
    });
  }

  convertLeadToQuotation() async {
    bool validationPassed = await getFormValidations(
      convertOrderFrom: 'Lead',
      convertOrderTo: 'Quotation',
      convertToLabalName: kQuotationName.string,
      categoryId: leadView.value.Category,
      subCategoryId: leadView.value.SubCategory,
      status: leadView.value.LeadStatus,
    );

    if (validationPassed) {
      var response = await appService.GetDetailsByFiveParam(
        'Lead',
        'ValidateModuleById',
        leadView.value.LeadStatus,
        KBasicInfoId.string,
        'Lead',
        'Quotation',
        kProductline,
      );
      if (response == true) {
        if (!kIsApprovalPending.value) {
          onLeadEdit(
              isConvert: true,
              callback: () async {
                await convertLeadToQuotation();
              });
          Future.delayed(const Duration(seconds: 2), () {
            showToastMessage(
                'Please enter the mandatory fields for conversion');
          });
        }
        validationPassed = false;
      }
    }

    if (validationPassed) {
      await convertToQuotation();
    }
  }

  refreshLead() async {
    try {
      KIsLoading.value = true;
      initLoading.value = true;
      await getViewLeadDetails();
      initLoading.value = false;
      KIsLoading.value = false;
      initLoading.refresh();
    } on Exception {
      rethrow;
    }
  }

  getCallLog() async {
      CALL.clear();
      calllogsearch.value.start = start;
      calllogsearch.value.draw = draw.toString();
      calllogsearch.value.length = kLength;
      _callLogSearch.value.ReferenceId = KBasicInfoId.value;
      var response = await appService.SaveData(
          'Lead', 'GetCallList', _callLogSearch.value.toJson());
      if (response != null) {
        CALL.value = List<CallLogList>.from(
          response['data'].map((x) => CallLogList.fromJson(x)),
        );
        update();
      }
  }

  //created for call log edit
  // getCallLogListById() async {
  //   try {
  //     var response = await appService.GetDetailsWithoutId(
  //         'Lead', 'GetCallLogListById?CallLogId=$callLogId');
  //     var data = response;
  //     if (response != null) {
  //       var callLog = _controller.callLog.value;
  //       callLog.CallDateTime = DateTime.parse(response['CallDateTime']);
  //       callLog.NextCallDateTime = DateTime.parse(response['NextCallDateTime']);
  //       callLog.CallStatus = response['CallStatus'];
  //       callLog.CallDescription = response['CallDescription'];
  //     }
  //   } catch (ex) {
  //     showToastMessage('Error in Fetching Data', Type: 2);
  //     InsertLog(ex);
  //   }
  // }
}
