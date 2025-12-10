import 'dart:convert';

import 'package:async/src/delegate/stream.dart';
import 'package:dio/dio.dart' as dio;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as new_http;
import 'package:image_picker/image_picker.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';
import 'package:path/path.dart';

class QCFormController extends GetxController {
  // #region Define Varibale here
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  late APIRepository appServices;
  late Storage storage;
  String? qcFormId = '', inventoryAdjustmentId = '', uom = '';
  double quantity = 0;
  int? uomDecimalPoint = 0;
  RxString title = 'QC Form'.obs;
  Rx<SurveyInformation> qcFormData = SurveyInformation().obs;
  Rx<QcProductDetailsVM> qcProductData = QcProductDetailsVM().obs;
  RxBool showLoading = true.obs;
  var surveyId = '';
  var taskId = '';
  RxBool qcFormReadOnly = false.obs;
  QcInwardDatatableList selectedQCItem = QcInwardDatatableList();
  RxBool updatePassFail = false.obs;

  // #endregion
  // #region controller specific methods
  @override
  void onInit() {
    appServices = APIRepository();
    storage = Storage();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      qcFormId = arguments['QCFormId'] ?? '';
      quantity = arguments['Quantity'] ?? 0;
      if ((arguments['selectedQCItem'] ?? '') != '') {
        selectedQCItem =
            QcInwardDatatableList.fromJson(arguments['selectedQCItem']);
        uom = selectedQCItem.Uom;
        uomDecimalPoint = selectedQCItem.UOMDecimalPoint;
        inventoryAdjustmentId = selectedQCItem.InventoryAdjustmentId;
      }
    }
    uomDecimalPoint ??= 0;
    super.onInit();
  }

  @override
  onReady() async {
    KIsLoading.value = true;
    try {
      await getQCInventoryAdjustmentById();
    } catch (ex) {
      showToastMessage('Error while fetching data', Type: 2);
      Get.back();
    } finally {
      KIsLoading.value = false;
    }

    super.onReady();
  }

  void onDispose() async {
    Get.delete<QCFormController>();
    super.onDelete();
  }

  // #endregion
  getQCInventoryAdjustmentById() async {
    try {
      updatePassFail.value = true;
      var response = await appServices.GetDetailsByTwoParam('Inventory',
          'GetQcInventoryAdjustmentIdById', qcFormId, inventoryAdjustmentId);
      if (response != null) {
        var output = QcFormDetails.fromJson(response);

        qcFormData.value = output.QcFormData ?? SurveyInformation();

        qcProductData.value = output.QcProductDetails ?? QcProductDetailsVM();
        title.value = qcFormData.value.SurveyName.value;
        qcFormReadOnly.value = false;
        if (qcProductData.value.QcCheck == true) {
          qcFormReadOnly.value = true;
        }
        for (var item in qcFormData.value.GroupList ?? []) {
          if (item.QuestionList != null) {
            for (var question in item.QuestionList ?? []) {
              await showDropdownBasedDependentQuestion(question, false);
            }
          }
        }
      }
    } on Exception catch (e) {
      rethrow;
    } finally {
      updatePassFail.value = false;
      qcFormData.refresh();
    }
  }

  showDropdownBasedDependentQuestion(
      QuestionDetails questionWithAnswer, bool isChanged,
      {String? oldAnswer}) async {
    try {
      showLoading.value = true;
      if (qcFormData.value.GroupList != null) {
        for (GroupDetails parent in qcFormData.value.GroupList ?? []) {
          for (QuestionDetails child in parent.QuestionList ?? []) {
            if (questionWithAnswer.QuestionId == child.DependentQuestionId) {
              if (isChanged) {
                child.IsShowOn = true;
                if (oldAnswer.hasValue) {
                  List<String> oldAnsList = (oldAnswer ?? '').split(',');
                  for (String oldAnswer in oldAnsList) {
                    if (!(questionWithAnswer.Answer ?? '')
                        .contains(oldAnswer)) {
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
                  if (ans.hasValue) {
                    if ((child.DependentQuestionAnswers ?? '') == ans) {
                      KIsLoading.value = true;
                      child.IsShowOn = false;
                      KIsLoading.value = false;
                    }
                  }
                }
              } else {
                if (questionWithAnswer.Answer ==
                    child.DependentQuestionAnswers) {
                  KIsLoading.value = true;
                  child.IsShowOn = false;
                  KIsLoading.value = false;
                } else {
                  KIsLoading.value = true;
                  child.Answer = null;
                  child.IsShowOn = true;
                  KIsLoading.value = false;
                }
              }
              // }
            }
          }
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    } finally {
      qcFormData.refresh();
      showLoading.value = false;
      KIsLoading.value = false;
    }
  }

  onLongitudeClick(Function callBack) async {
    try {
      locationServiceModel? finalPosition;
      KIsLoading.value = true;
      finalPosition = await getLocation();

      KIsLoading.value = false;
      if (finalPosition == null) {
        return showToastMessage(
            'Unable To Fetch Location!, Try to Turn on Location Services');
      }
      await callBack(finalPosition.longitude);
    } catch (ex) {
      rethrow;
    } finally {
      KIsLoading.value = false;
    }
  }

  onLatitudeClick(Function callBack) async {
    try {
      locationServiceModel? finalPosition;
      KIsLoading.value = true;
      finalPosition = await getLocation();
      KIsLoading.value = false;
      if (finalPosition == null) {
        return showToastMessage(
            'Unable To Fetch Location!, Try to Turn on Location Services');
      }
      await callBack(finalPosition.latitude);
    } catch (ex) {
      rethrow;
    } finally {
      KIsLoading.value = false;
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
    } catch (ex) {
      InsertLog(ex);
    }
    return barcodeScanRes;
  }

  uploadDocument(QuestionDetails children) async {
    KIsLoading.value = true;
    try {
      var doclist = children.Documents.value
          .map((modelA) => DocumentListVM.fromJson(modelA.toJson()))
          .toList();
      var response = await uploadAFileService(
        questionId: children.QuestionId,
        documentList: doclist,
      );
      if (response != null) {
        var listofdocs = Document.fromJson(response);
        (children.Documents ?? []).add(listofdocs);
      }
    } catch (ex) {
      InsertLog(ex);
    } finally {
      KIsLoading.value = false;
      qcFormData.refresh();
    }
  }

  removeDocument(QuestionDetails children, String id) async {
    KIsLoading.value = true;
    try {
      // showLoading.value = true;

      var response = await appServices.GetDetailsWithoutId(
          'Lead', 'DeleteDocumentById?DocumentId=$id');
      if (response != null) {
        // children.Documents?.removeAt(index);
        Fluttertoast.showToast(
          msg: 'Document Deleted Successfully',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        // showLoading.value = false;
        update();
      } else {
        // showLoading.value = false;

        showToastMessage('Error In Deleting Document ', Type: 2);
      }
    } catch (ex) {
      InsertLog(ex);
    } finally {
      qcFormData.refresh();
      KIsLoading.value = false;
    }
  }

  getImageList(questionId, bool convertToDocument) async {
    try {
      APIRepository http = APIRepository();
      var imageSearch = ImageSearch();
      imageSearch.PageType = 'QcInward';
      imageSearch.ReferenceId = selectedQCItem.InventoryAdjustmentId;
      imageSearch.QuestionId = questionId;

      var response =
          await http.SaveData('Lead', 'GetImageList', imageSearch.toJson());
      var decodedResponse =
          List<Document>.from(response.map((x) => Document.fromJson(x)));

      return decodedResponse;
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  takeAPhoto(QuestionDetails children) async {
    try {
      KIsLoading.value = true;

      String? maxHeight = await Storage().getItem('MOBExpensePhotoMaxHeight');
      if (maxHeight.isEmpty) {
        maxHeight = '1280';
      }
      var mapping = {
        'ReferenceId': inventoryAdjustmentId,
        'JobId': null,
        'QuestionId': checkNullAndReturnNullOrValue(children.QuestionId),
      };
      var formData = dio.FormData.fromMap(mapping);

      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 100,
        maxHeight: double.tryParse(maxHeight),
        maxWidth: double.tryParse(maxHeight),
      );

      if (pickedFile == null) return null;
      var stream = new_http.ByteStream(DelegatingStream(pickedFile.openRead()));
      // get file length
      var length = await pickedFile.length();

      // multipart that takes file
      var item = new_http.MultipartFile('file', stream, length,
          filename: basename(pickedFile.path)
              .replaceAll('scaled_image_picker', '')
              .replaceAll('scaled_', ''));

      formData.files.add(MapEntry(
        item.filename ?? '',
        await dio.MultipartFile.fromFile(pickedFile.path,
            filename: item.filename ?? ''),
      ));
      var response = await appServices.SaveData(
        'Lead',
        'SaveSurveyDocuments',
        formData,
      );
      showToastMessage(Type: 1, 'saveSuccessfully'.tr);

      if (response != null) {
        KIsLoading.value = false;
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }

  uploadPhoto(QuestionDetails children) async {
    try {
      KIsLoading.value = true;
      var response = await uploadAPhotoService(
        isDocument: false,
        isForCustomer: null,
        referenceId: checkNullAndReturnNullOrValue(inventoryAdjustmentId),
        jobId: checkNullAndReturnNullOrValue(taskId),
        questionId: checkNullAndReturnNullOrValue(children.QuestionId),
      );
      KIsLoading.value = false;
      update();
      return response != null ? true : false;
    } catch (ex) {
      KIsLoading.value = false;
      update();
      InsertLog(ex);
    }
  }

  removeImage(QuestionDetails children, String id) async {
    try {
      // showLoading.value = true;
      KIsLoading.value = true;
      var response = await appServices.GetDetailsWithoutId(
          'Lead', 'DeleteOfflineImageById?Id=$id&OfflineId=$id');
      if (response != null) {
        update();

        // GetImageList(children.ReferenceId, false);
        showToastMessage('Image Deleted Successfully', Type: 1);
        // showLoading.value = false;
        KIsLoading.value = false;
        update();
      } else {
        showLoading.value = false;
        KIsLoading.value = false;
        showToastMessage('Error In Deleting Image ', Type: 2);
      }
    } catch (ex) {
      KIsLoading.value = false;
      rethrow;
    }
  }

  String? validatePassFailQty() {
    if (quantity ==
        (qcProductData.value.PassedQty.value +
            qcProductData.value.FailedQty.value)) {
      return null;
    }
    return 'The Passed and Failed Qty\'s total should match with Total QC Qty ';
  }

  saveFeedBack(bool isPassed) async {
    try {
      if (!isPassed) {
        if (qcProductData.value.PassedQty.value > 0) {
          showToastMessage('Please enter Passed Qty ZERO(0) !');
          return false;
        }
      } else {
        if (qcProductData.value.PassedQty.value == 0) {
          showToastMessage('Please enter Passed Qty More than ZERO(0) !');
          return false;
        }
      }

      KIsLoading.value = true;
      QcFormData saveData = QcFormData();
      saveData.QcProductDetails = qcProductData.value;
      saveData.QcInwardType = 1;
      if (saveData.QcProductDetails != null) {
        saveData.QcProductDetails!.QcInwardId = selectedQCItem.Id.value;
        saveData.QcProductDetails!.QcCheck = isPassed;
      }
      List<SurveyAnswer> surveyAnswerList = <SurveyAnswer>[];
      for (var item in qcFormData.value.GroupList!) {
        for (var answerList in item.QuestionList!) {
          var surveyAnswer = SurveyAnswer();
          surveyAnswer.Answer = answerList.Answer;
          surveyAnswer.QuestionId = answerList.QuestionId;
          surveyAnswer.ReferenceId = inventoryAdjustmentId;
          surveyAnswer.FormId = answerList.SurveyId;
          surveyAnswer.SurveyToId = null;
          surveyAnswerList.add(surveyAnswer);
        }
      }
      (saveData.QuestList ??= []).addAll(surveyAnswerList);
      var response = await appServices.SaveData(
          'Inventory', 'SaveQcDynamicFormData', saveData.toJson());
      if (response != null) {
        Get.back();
        showToastMessage('Data Saved Successfully', Type: 1);
      }
    } on Exception catch (e) {
      InsertLog(e);
      showToastMessage('Error While Saving Data!', Type: 2);
    } finally {
      KIsLoading.value = false;
    }
  }

  uploadAFileService({
    String? questionId = 'null',
    List<DocumentListVM>? documentList,
    dio.ProgressCallback? onSendProgress,
  }) async {
    try {
      var localStorage = Storage();
      String allowedext = '';
      var documetApplicableExtensions =
          await localStorage.getItem('DocumetApplicableExtensions');

      allowedext = documetApplicableExtensions;

      allowedext = allowedext.replaceAll('.', '').replaceAll(' ', '');
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: allowedext.split(','),
        allowCompression: true,
      );
      if (result == null) return null;
      SurveyDocumentViewModel itemToJson = SurveyDocumentViewModel();
      itemToJson.ReferenceId = selectedQCItem.Id;
      itemToJson.JobId = selectedQCItem.InventoryAdjustmentId;
      itemToJson.QuestionId = questionId;
      var mapping = {'data': json.encode(itemToJson.toJson())};

      var formData = dio.FormData.fromMap({});
      bool preventDocToSave = false;
      List<String> existedDocList = [];
      for (var item in result.files) {
        var name = item.name.replaceAll('.${item.extension}', '');
        if (documentList != null) {
          for (var existedDoc in documentList) {
            var checkname =
                (existedDoc.DocumentName ?? existedDoc.ImageName ?? '')
                    .replaceAll(
                        (existedDoc.DocumentType ?? existedDoc.ImageType ?? ''),
                        '');
            if (checkname == name) {
              preventDocToSave = true;
              existedDocList.addIf(!existedDocList.contains(name), name);
            }
          }
        }
        formData.files.add(MapEntry(
          item.name,
          await dio.MultipartFile.fromFile(item.path ?? '',
              filename: item.name),
        ));
      }
      if (preventDocToSave) {
        showToastMessage('Document Existed Named: ${existedDocList.join(',')}');
        return;
      }
      String apiName = 'SaveSurveyDocuments';

      var response = await appServices.SaveData('Lead', apiName, formData,
          queryParameters: mapping, onSendProgress: onSendProgress);
      showToastMessage(Type: 1, 'saveSuccessfully'.tr);
      return response;
    } catch (ex) {
      KIsLoading.value = false;
      showToastMessage('errorWhileSavingData'.tr);
      InsertLog(ex);
    }
  }
}
