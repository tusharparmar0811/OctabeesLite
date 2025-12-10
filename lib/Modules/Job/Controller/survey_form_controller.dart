import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
// import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:octabees/Modules/Job/Controller/quick_task_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../Services/common_services.dart';
import '../../../Services/storage_service.dart';
import '../../../Services/sync_service.dart';
import '../../../all_models.dart';
import '../../Others/app_constants.dart' as _const;

class SurveyFormController extends GetxController {
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  File? img;
  RxList<File> imagees = <File>[].obs;
  final picker = ImagePicker();
  String ans = '';
  RxList<SurveyAnswer> surveyAnswer = <SurveyAnswer>[].obs;
  RxList<QuestionDetails> questionDetail = <QuestionDetails>[].obs;
  var localStorage = Storage();
  RxBool showLoading = false.obs;

  var surveyInformations = SurveyInformation().obs;
  var surveyId = ''; //Id in GetSurveyDetailsBasedonSurveyId
  var taskId = ''; //TaskId or JobId in GetSurveyDetailsBasedonSurveyId
  var referenceId = ''; //ReferenceId  in GetSurveyDetailsBasedonSurveyId
  var latitude = 'Getting Latitude..'.obs;
  var longitude = 'Getting Longitude..'.obs;
  var address = ''.obs;
  var finalPosition;
  String long = '', lat = '';
  RxString itemDescription = ''.obs;
  RxString documentTypeId = ''.obs;
  RxString location = ''.obs;
  RxBool isForCustomer = false.obs, dynamicFormSaveOnTaskCompletion = false.obs;
  var image = Images();
  RxList<documentList> imageList = <documentList>[].obs;
  var questionDetails = QuestionDetails();
  bool isTaskCompleted = false;
  late QuickTaskController quickTaskCTRL;

  @override
  void onInit() async {
    showLoading.value = true;
    var arguments = Get.arguments;
    quickTaskCTRL = Get.put(QuickTaskController());
    if (arguments != null && arguments.isNotEmpty && arguments is Map) {
      surveyId = arguments['surveyId'] ?? '';
      taskId = arguments['taskId'] ?? '';
      referenceId =
          arguments['referenceId'] ?? ''; //connected task's order/referenceId
      isTaskCompleted = arguments['isTaskCompleted'] as bool;
    }
    await setValuefromlocalStorage();
    await getSurveyDetailsBasedonSurveyId();
    // await GetImageList();
    showLoading.value = false;
    super.onInit();
  }

  void onDispose() async {
    _const.KIsLoading.value = false;
    Get.delete<SurveyFormController>();
    super.onDelete();
  }

  getSurveyDetailsBasedonSurveyId() async {
    showLoading.value = true;
    try {
      APIRepository http = APIRepository();
      var response = await http.GetDetailsWithoutId('SurveyList',
          'GetSurveyDetailsBasedonSurveyId?Id=$surveyId&TaskId=$taskId');
      if (response != null) {
        surveyInformations.value = SurveyInformation.fromJson(response);
        for (var item in surveyInformations.value.GroupList ?? []) {
          if (item.QuestionList != null) {
            for (var question in item.QuestionList ?? []) {
              await showDropdownBasedDependentQuestion(question, false);
            }
          }
        }

        update();
        showLoading.value = false;
      }
    } catch (ex) {
      InsertLog(ex);
      showLoading.value = false;
      rethrow;
    }
  }

  saveSurveyForm() async {
    double? qcInsPassedQty;
    double? qcInsFailedQty;

    try {
      if (await checkMandatoryAnswers()) {
        APIRepository http = APIRepository();
        RxList<SurveyAnswer> surveyAnswerList = <SurveyAnswer>[].obs;
        for (var item in surveyInformations.value.GroupList!) {
          for (var answerList in item.QuestionList!) {
            var surveyAnswer = SurveyAnswer();
            surveyAnswer.Answer = answerList.Answer;
            surveyAnswer.Id = surveyId;
            surveyAnswer.MappedBy = _const.KUserId;
            surveyAnswer.SurveyToId = answerList.SurveyToId;
            surveyAnswer.QuestionId = answerList.QuestionId;
            surveyAnswer.ReferenceId = answerList.ReferenceId;
            surveyAnswer.IsSubmited = answerList.IsSubmited;
            surveyAnswer.SubmittedId = answerList.SubmittedId;
            surveyAnswer.IsAutoPassFailed = answerList.IsAutoPassFailed;
            surveyAnswer.UserId = _const.KUserId.toLowerCase();
            surveyAnswer.ReferenceId = taskId;
            surveyAnswer.FormId = surveyId;
            surveyAnswerList.add(surveyAnswer);

            if (surveyInformations.value.QcInspectionRequired ?? false) {
              if (answerList.QuestionText == 'Passed Quantity') {
                qcInsPassedQty = double.tryParse(answerList.Answer ?? '');
              } else if (answerList.QuestionText == 'Failed Quantity') {
                qcInsFailedQty = double.tryParse(answerList.Answer ?? '');
              }
            }
          }
        }
        if (surveyInformations.value.QcInspectionRequired ?? false) {
          if ((qcInsPassedQty ?? 0) + (qcInsFailedQty ?? 0) >
              (surveyInformations.value.InspectionQty ?? 0)) {
            showToastMessage(
                'The Passed &  Failed Qty total should not be more than Qc Inspection (${surveyInformations.value.InspectionQty}) !');

            return false;
          }
        }

        await http.SaveData(
            'SurveyList', 'SaveFeedbackData', surveyAnswerList.toJson());
        quickTaskCTRL.feedBackCount.value++;
        Get.back();
        showToastMessage('Form Saved Successfully'.tr, Type: 1);
      } else {
        showToastMessage('Please fill all the required fields', Type: 4);
      }
    } catch (ex) {
      _const.KIsLoading.value = false;
      InsertLog(ex);
    }
  }

  getLocation() async {
    try {
      address.value = '';
      // latitude.value='';
      // longitude.value='';
      lat = '';
      long = '';
      finalPosition = null;
      bool serviceEnabled;
      LocationPermission permission;
      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Location services are not enabled don't continue
        // accessing the position and request users of the
        // App to enable the location services.
        log('Location services are disabled.');
      }
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // Permissions are denied, next time you could try
          // requesting permissions again (this is also where
          // Android's shouldShowRequestPermissionRationale
          // returned true. According to Android guidelines
          // your App should show an explanatory UI now.
          showLoading.value = false;
          log('Location permissions are denied');
          return null;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        permission = await Geolocator.requestPermission();
        showLoading.value = false;
        log('Location permissions are permanently denied, we cannot request permissions.');
        return null;
      }
      showLoading.value = true;
      finalPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.bestForNavigation);
      address.value = await getAddressFromGoogleApi(
          latitude: finalPosition.latitude, longitude: finalPosition.longitude);
      address.refresh();
      showLoading.value = false;

      update();
    } catch (ex) {
      log(ex.toString());
      _const.KIsLoading.value = false;
      showLoading.value = false;
      update();
    }
  }

  getImageList(questionId, bool convertToDocument) async {
    try {
      APIRepository http = APIRepository();
      var imageSearch = ImageSearch();
      imageSearch.PageType = 'Task';
      imageSearch.ReferenceId = taskId;
      imageSearch.QuestionId = questionId;

      var response =
          await http.SaveData('Lead', 'GetImageList', imageSearch.toJson());
      var decodedResponse = List<documentList>.from(
          response.map((x) => documentList.fromJson(x)));

      // if (convertToDocument) {
      //   List<Document> returnList = [];
      //   for (documentList document in decodedResponse) {
      //     Document doc = Document();
      //     doc.Id = document.Id;
      //     doc.UniqueDocumentName = document.UniqueImageName;
      //     doc.ReferenceId = document.ReferenceId;
      //     doc.DocumentType = document.ImageType;
      //     doc.SurveyQuestionId = document.QuestionId;
      //     doc.DocumentName = document.ImageName;
      //     returnList.add(doc);
      //   }
      //   return returnList;
      // }
      update();

      return decodedResponse;
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  uploadPhoto(QuestionDetails children) async {
    try {
      _const.KIsLoading.value = true;
      var response = await uploadAPhotoService(
        isDocument: false,
        isForCustomer: null,
        referenceId: IsNullOrEmpty(referenceId)
            ? checkNullAndReturnNullOrValue(taskId)
            : referenceId,
        jobId: checkNullAndReturnNullOrValue(taskId),
        questionId: checkNullAndReturnNullOrValue(children.QuestionId),
      );
      _const.KIsLoading.value = false;
      update();
      return response != null ? true : false;
    } catch (ex) {
      _const.KIsLoading.value = false;
      update();
      InsertLog(ex);
    }
  }

  uploadDocument(QuestionDetails children) async {
    _const.KIsLoading.value = true;
    try {
      var _response = await uploadFileService(
        isDocument: true,
        isForCustomer: false,
        jobId: checkNullAndReturnNullOrValue(taskId),
        referenceId: IsNullOrEmpty(referenceId)
            ? checkNullAndReturnNullOrValue(taskId)
            : referenceId,
        questionId: children.QuestionId,
      );
      if (_response != null) {
        var _listofdocs =
            List<Document>.from(_response.map((x) => Document.fromJson(x)));
        (children.Documents ?? []).addAll(_listofdocs);
      }
    } catch (ex) {
      InsertLog(ex);
    }
    _const.KIsLoading.value = false;
  }

  Future pickImage() async {
    try {
      String? maxHeight = await Storage().getItem('MOBExpensePhotoMaxHeight');
      if (IsNullOrEmpty(maxHeight)) {
        maxHeight = '1280';
      }
      final img = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 100,
        maxHeight: double.tryParse(maxHeight),
        maxWidth: double.tryParse(maxHeight),
      );
      if (img == null) return;
      final tempImg = File(img.path);
      this.img = tempImg;
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  Future<String> scanCode() async {
    String barcodeScanRes = '';
    try {
      barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
          '#ff6666', 'Cancel', false, ScanMode.BARCODE);
      if (barcodeScanRes == '-1') {
        barcodeScanRes = '';
      }
      print(barcodeScanRes);
      update();
    } catch (ex) {
      InsertLog(ex);
    }
    return barcodeScanRes;
  }

  removeDocument(QuestionDetails children, String id) async {
    _const.KIsLoading.value = true;
    try {
      // showLoading.value = true;

      var response = await http.GetDetailsWithoutId(
          'Lead', 'DeleteDocumentById?DocumentId=$id');
      if (response != null) {
        // children.Documents?.removeAt(index);
        showToastMessage('Document Deleted Successfully', Type: 1);
        // showLoading.value = false;
        update();
      } else {
        // showLoading.value = false;

        showToastMessage('Error In Deleting Document ', Type: 2);
      }
    } catch (ex) {
      InsertLog(ex);
    }
    _const.KIsLoading.value = false;
  }

  onLatitudeClick(Function callBack) async {
    try {
      _const.KIsLoading.value = true;
      await getLocation();
      _const.KIsLoading.value = false;
      if (finalPosition == null) {
        return showToastMessage(
            'Unable To Fetch Location!, Try to Turn on Location Services');
      }
      await callBack(finalPosition.latitude);
      update();
      _const.KIsLoading.value = false;
    } catch (ex) {
      _const.KIsLoading.value = false;
      rethrow;
    }
  }

  onLongitudeClick(Function callBack) async {
    try {
      _const.KIsLoading.value = true;
      await getLocation();

      _const.KIsLoading.value = false;
      if (finalPosition == null) {
        return showToastMessage(
            'Unable To Fetch Location!, Try to Turn on Location Services');
      }
      await callBack(finalPosition.longitude);
      update();
      _const.KIsLoading.value = false;
    } catch (ex) {
      _const.KIsLoading.value = false;
      rethrow;
    }
  }

  removeImage(QuestionDetails children, String id) async {
    try {
      // showLoading.value = true;
      _const.KIsLoading.value = true;
      var response = await http.GetDetailsWithoutId(
          'Lead', 'DeleteOfflineImageById?Id=$id&OfflineId=$id');
      if (response != null) {
        update();

        // GetImageList(children.ReferenceId, false);
        showToastMessage('Image Deleted Successfully', Type: 1);
        // showLoading.value = false;
        _const.KIsLoading.value = false;
        update();
      } else {
        showLoading.value = false;
        _const.KIsLoading.value = false;
        showToastMessage('Error In Deleting Image ', Type: 2);
      }
    } catch (ex) {
      _const.KIsLoading.value = false;
      rethrow;
    }
  }

  takeAPhoto(QuestionDetails children) async {
    try {
      _const.KIsLoading.value = true;
      var response = await takaAPhotoService(
        isForCustomer: null,
        isDocument: false,
        questionId: children.QuestionId ?? '',
        jobId: checkNullAndReturnNullOrValue(taskId),
        referenceId: IsNullOrEmpty(referenceId)
            ? checkNullAndReturnNullOrValue(taskId)
            : referenceId,
      );
      if (response != null) {
        _const.KIsLoading.value = false;
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }

  showDropdownBasedDependentQuestion(
      QuestionDetails questionWithAnswer, bool isChanged,
      {String? oldAnswer}) async {
    showLoading.value = true;
    if (surveyInformations.value.GroupList != null) {
      for (GroupDetails parent in surveyInformations.value.GroupList ?? []) {
        for (QuestionDetails child in parent.QuestionList ?? []) {
          if (questionWithAnswer.QuestionId == child.DependentQuestionId) {
            if (isChanged) {
              child.IsShowOn = true;
              if (!IsNullOrEmpty(oldAnswer)) {
                List<String> oldAnsList = (oldAnswer ?? '').split(',');
                for (String oldAnswer in oldAnsList) {
                  if (!(questionWithAnswer.Answer ?? '').contains(oldAnswer)) {
                    if ((child.DependentQuestionAnswers ?? '') == oldAnswer) {
                      child.Answer = null;
                      await showDropdownBasedDependentQuestion(child, true);
                    }
                  }
                }
              }
              // child.Answer = null;
              // child.IsShowOn = true;
            }
            // if (child.fixedShowOn ?? false) {
            if (questionWithAnswer.QuestionTypeName ==
                'DropdownwithMultiSelect') {
              List<String> childrenAnswerList =
                  (questionWithAnswer.Answer ?? '').split(',');
              for (String ans in childrenAnswerList) {
                if (!IsNullOrEmpty(ans)) {
                  if ((child.DependentQuestionAnswers ?? '') == ans) {
                    _const.KIsLoading.value = true;
                    child.IsShowOn = false;
                    _const.KIsLoading.value = false;
                  }
                  //   else {
                  //   _const.KIsLoading.value = true;
                  //   update();
                  //   child.Answer = null;
                  //   child.IsShowOn = true;
                  //   _const.KIsLoading.value = false;
                  // }
                }
              }
              update();
            } else {
              if (questionWithAnswer.Answer == child.DependentQuestionAnswers) {
                _const.KIsLoading.value = true;
                child.IsShowOn = false;
                _const.KIsLoading.value = false;
              } else {
                _const.KIsLoading.value = true;
                child.Answer = null;
                child.IsShowOn = true;
                _const.KIsLoading.value = false;
              }
            }
            // }
          }
        }
      }
    }
    surveyInformations.refresh();
    showLoading.value = false;
    update();
  }

  Future<bool> checkMandatoryAnswers() async {
    var isValidationPass = true;
    for (var item in surveyInformations.value.GroupList!) {
      for (var ans in item.QuestionList!) {
        if ((ans.IsMandatory ?? false) &&
            (IsNullOrEmpty(ans.DependentQuestionId) ||
                (ans.IsShowOn ?? false))) {
          if (ans.QuestionTypeName?.toLowerCase() == 'Rating'.toLowerCase()) {
            if (IsNullOrEmpty(ans.Answer) || ans.Answer == '0') {
              isValidationPass = false;
              break;
            }
          } else if (ans.QuestionTypeName?.toLowerCase() ==
              'Image'.toLowerCase()) {
            if (ans.DocumentList == null || (ans.DocumentList ?? []).isEmpty) {
              isValidationPass = false;
              break;
            }
          } else if (ans.QuestionTypeName?.toLowerCase() ==
              'FileUpload'.toLowerCase()) {
            if (ans.Documents == null || (ans.Documents ?? []).isEmpty) {
              isValidationPass = false;
              break;
            }
          } else if (ans.QuestionTypeName?.toLowerCase() ==
              'Signature'.toLowerCase()) {
            if (IsNullOrEmpty(ans.Answer)) {
              isValidationPass = false;
              break;
            }
          }
        }
      }
    }

    return isValidationPass;
  }

  String? checkFillAndValidateQC(QuestionDetails childern) {
    if (surveyInformations.value.QcInspectionRequired ?? false) {
      if (childern.QuestionText == 'Passed Quantity') {
        surveyInformations.value.PassedQty =
            double.tryParse(childern.Answer ?? '');
      } else if (childern.QuestionText == 'Failed Quantity') {
        surveyInformations.value.FailedQty =
            double.tryParse(childern.Answer ?? '');
      }
    }
    if (surveyInformations.value.QcInspectionRequired ?? false) {
      if ((surveyInformations.value.PassedQty ?? 0) +
              (surveyInformations.value.FailedQty ?? 0) >
          (surveyInformations.value.InspectionQty ?? 0)) {
        return 'Passed & Failed Qty total > Qc Inspection (${surveyInformations.value.InspectionQty}) !';
      }
    }
    return null;
  }

  setValuefromlocalStorage() async {
    var stringCookie =
        await localStorage.getItem('DynamicFormSaveOnTaskCompletion');
    if (stringCookie != '' &&
        stringCookie.toLowerCase().replaceAll(' ', '') == 'true') {
      dynamicFormSaveOnTaskCompletion.value = true;
    }
  }
}
