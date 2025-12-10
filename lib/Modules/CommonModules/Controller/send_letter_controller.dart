import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:open_app_file/open_app_file.dart';
import 'package:path_provider/path_provider.dart';

import '../../../all_models.dart';
import '../../Others/common_widgets.dart';
import '../Model/common_models.dart';

class SendLeterController extends GetxController {
  RxString subjectKey = ''.obs
      // ,fromId = ''.obs,
      // documentTemplateId = ''.obs,
      // body = ''.obs,
      // to = ''.obs,
      // CC = ''.obs,
      // BCC = ''.obs,
      // subject = ''.obs,
      // emailTemplateId = ''.obs
      ;
  var emailData = Email().obs;
  late APIRepository appService;
  String pageType = '',
      referenceId = '',
      productLineId = '',
      emailId = '',
      categoryId = '',
      subCategoryId = '',
      orderPrefix = '',
      processStatusId = '';
  RxList<DocumentTemplate> documentTemplateList = <DocumentTemplate>[].obs,
      emailTemplateList = <DocumentTemplate>[].obs;
  RxList<IDValuePair> fromEmailList = <IDValuePair>[].obs;
  Rx<TemplateList> templateData = TemplateList().obs;
  Rx<TemplateList> emailTemplateData = TemplateList().obs;
  RxList<JSFile> attachmentList = <JSFile>[].obs;
  RxBool previewPDF = false.obs;
  RxBool showPDFLoading = false.obs;

  @override
  void onInit() {
    appService = APIRepository();
    var arguments = Get.arguments;

    if (arguments.isNotEmpty && arguments is Map) {
      pageType = arguments['PageType'] ?? '';
      referenceId = arguments['ReferenceId'] ?? '';
      productLineId = arguments['ProductLineId'] ?? '';
      categoryId = arguments['CategorId'] ?? '';
      subCategoryId = arguments['SubCategoryId'] ?? '';
      emailId = arguments['EmailId'] ?? '';
      orderPrefix = arguments['OrderPrefix'] ?? '';
      processStatusId = arguments['ProcessStatusId'] ?? '';
    }
    emailData.value.To = emailId;
    emailData.refresh();
    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;

    if (!IsNullOrEmpty(processStatusId)) {
      await checkPreviewPDFById();
    }
    await getDocumentTemplateList();
    await getEmailTemplateList();
    await getFromEmailList();
    KIsLoading.value = false;
    emailData.refresh();
    super.onReady();
  }

  void onDispose() async {
    subjectKey.value = '';
    pageType = '';
    referenceId = '';
    productLineId = '';
    emailId = '';
    categoryId = '';
    subCategoryId = '';
    orderPrefix = '';
    processStatusId = '';
    Get.delete<SendLeterController>();
    super.onDelete();
  }

  getDocumentTemplateList() async {
    try {
      var response = await appService.GetDetailsWithoutId('Order',
          'GetTemplateList?OrderType=$pageType&ProductLineId=$productLineId&RefrenceId=$referenceId&BranchId=$KBranchId&Category=$categoryId&SubCategory=$subCategoryId');
      if (response != null) {
        documentTemplateList.value = List<DocumentTemplate>.from(
            response.map((x) => DocumentTemplate.fromJson(x)));
        // for (var element in documentTemplateList) {
        //   if (!IsNullOrEmpty(element.RefrenceId)) {
        //     element.DropdownIcon = MyIconData.user;
        //   }
        // }
        documentTemplateList.refresh();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getEmailTemplateList() async {
    try {
      var response = await appService.GetDetailsWithoutId('Order',
          'GetEmailTemplateList?OrderType=$pageType&ProductLineId=$productLineId&BranchId=$KBranchId&Category=$categoryId&SubCategory=$subCategoryId');
      if (response != null) {
        emailTemplateList.value = List<DocumentTemplate>.from(
            response.map((x) => DocumentTemplate.fromJson(x)));
        emailTemplateList.refresh();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getFromEmailList() async {
    var response =
        await appService.GetDetailsById('Order', 'GetEmailById', KUserId);
    if (response != null) {
      fromEmailList.value =
          List<IDValuePair>.from(response.map((x) => IDValuePair.fromJson(x)));
      fromEmailList.refresh();
    }
  }

  getTemplateById(id) async {
    KIsLoading.value = true;
    update();
    try {
      var response = await appService.GetDetailsWithoutId(
          'Order', 'TemplateDataByID?ID=$id');
      if (response != null) {
        templateData.value = TemplateList.fromJson(response);
        attachmentList.clear();
        attachPDF();
        templateData.refresh();
      }
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
    update();
  }

  attachPDF() async {
    try {
      showPDFLoading.value = true;
      attachmentList.clear();
      var OrderPDFData = OrderPDF();
      OrderPDFData.OrderID = referenceId;
      OrderPDFData.OrderType = pageType;
      OrderPDFData.TemplateData = templateData.value.Template;
      OrderPDFData.Termsandconditiondata = '';
      OrderPDFData.ProcessDocuments = false;
      OrderPDFData.Prefix = orderPrefix;
      OrderPDFData.TemplateID = templateData.value.Id;
      var response = await appService.SaveData(
          'Order', 'AttachPDF', OrderPDFData.toJson());
      var lstattchment =
          List<JSFile>.from(response.map((x) => JSFile.fromJson(x)));
      attachmentList.addAll(lstattchment);
      // var status = await getStoragePermission();
      if (GetPlatform.isAndroid) {
        //   if (status.isGranted) {
        Directory appDocDirectory = await getApplicationDocumentsDirectory();
        await appDocDirectory
            .create(recursive: true)
            .then((Directory directory) async {
          for (var item in attachmentList) {
            String filepath =
                '${directory.path}/${item.name.toString().replaceAll('/', "_")}';
            var file = File(filepath);
            final byteData = base64Decode(item.DocumentByteData ?? '');
            try {
              await file.writeAsBytes(byteData);
            } catch (ex) {
              showToastMessage('Error Occured', Type: 2);
              KIsLoading.value = false;
            }
          }
        });
        // }
      }
      attachmentList.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
    showPDFLoading.value = false;
  }

  getEmailTemplateById(id) async {
    KIsLoading.value = true;
    update();
    try {
      var response = await appService.GetDetailsWithoutId(
          'Order', 'TemplateDataByID?ID=$id');
      if (response != null) {
        emailTemplateData.value = TemplateList.fromJson(response);
        var param = OrderPDF();
        param.TemplateID = id;
        param.OrderID = referenceId;
        param.OrderType = pageType;
        param.Subject = emailTemplateData.value.Subject;
        param.TemplateData = emailTemplateData.value.Template;
        var response2 =
            await appService.SaveData('Order', 'EmailSandData', param.toJson());
        if (response2 != null) {
          emailTemplateData.value.Subject = response2['Subject'] ?? '';
          emailTemplateData.value.Template = emailTemplateData.value.Template;
          emailTemplateData.value.Body = response2['Content'] ?? '';
          emailData.value.Body = response2['Content'] ?? '';
          emailData.value.Subject = emailTemplateData.value.Subject.value;
          if (emailTemplateData.value.From.hasValue &&
              (fromEmailList
                  .where((p0) => p0.Id == emailTemplateData.value.From)
                  .isNotEmpty)) {
            emailData.value.FromId = emailTemplateData.value.From.value;
          } else {
            emailData.value.FromId = '';
          }
          emailTemplateData.refresh();
          emailData.refresh();
          subjectKey.value = emailData.value.Subject.toString();
          update();
        }
      }
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
    update();
  }

  deleteAttachment(JSFile item) {
    if (attachmentList.contains(item)) {
      attachmentList.remove(item);
    }
    attachmentList.refresh();
    update();
  }

  previewTemplate(JSFile item, {bool openfile = true}) async {
    KIsLoading.value = true;
    update();
    try {
      // var status = await getStoragePermission();
      // if (status.isGranted) {
      Directory appDocDirectory = await getApplicationSupportDirectory();
      await appDocDirectory
          .create(recursive: true)
          .then((Directory directory) async {
        String filepath =
            '${directory.path}/${item.name.toString().replaceAll('/', "_")}';

        var file = File(filepath);
        final byteData = base64Decode(item.DocumentByteData ?? '');
        try {
          await file.writeAsBytes(byteData);
        } catch (ex) {
          showToastMessage('Error Occured', Type: 2);
          KIsLoading.value = false;
        }
        if (openfile) {
          await OpenAppFile.open(
            filepath,
          );
        }
      });
      // } else {
      //   showToastMessage('Storage permission is required to continue.',
      //       Type: 2);
      // }
    } catch (ex) {
      showToastMessage('There Is Some Error While Downloading', Type: 2);
      InsertLog(ex);
    }
    KIsLoading.value = false;
    update();
  }

  sendLetterEmail() async {
    KIsLoading.value = true;
    update();
    try {
      // if (!IsNullOrEmpty(emailId)) {
      //   if (IsNullOrEmpty(emailData.value.Body)) {
      //     emailData.value.Body = emailTemplateData.value.Template ?? '';
      //   }
      // }

      emailData.value.CCList =
          emailData.value.CC != '' ? emailData.value.CC.split(',') : [];
      emailData.value.BCCList =
          emailData.value.BCC != '' ? emailData.value.BCC.split(',') : [];
      emailData.value.ReferenceId = referenceId;
      emailData.value.PageType = pageType;
      emailData.value.EmailTemplate =
          emailTemplateData.value.TemplateName ?? '';

      emailData.value.ToList = emailData.value.To.split(',');
      emailData.value.UserId = KUserId;
      emailData.value.UserRole = jsonEncode(KUserRole.split(','));

      for (var item in attachmentList) {
        await previewTemplate(item, openfile: false);
      }
      var mapping = {
        'data': jsonEncode(emailData.value),
      };
      var formData = dio.FormData.fromMap(mapping);
      Directory appDocDirectory = await getApplicationSupportDirectory();

      await appDocDirectory.create(recursive: true).then(
        (Directory directory) async {
          try {
            KIsLoading.value = true;
            for (var item in attachmentList) {
              String filepath =
                  '${directory.path}/${item.name.toString().replaceAll('/', "_")}';
              formData.files.add(MapEntry(
                item.name ?? '',
                await dio.MultipartFile.fromFile(filepath,
                    filename: item.name ?? ''),
                // fromBytes(
                //     base64Decode(item.DocumentByteData ?? ''))
              ));
            }
            var response =
                await appService.SaveData('Order', 'SendLetterEmail', formData);
            if (response != null) {
              var response = await appService.GetDetailsById(
                  'Order', 'UpdateMailSentFlag', KBasicInfoId.string);
              if (response == '1' || response == 1) {
                true;
              }
              if (kOrderType == 'Quotation' || kOrderType == 'PurchaseOrder') {
                appService.GetDetailsById(
                    'Order', 'UpdateQuotVersion', KBasicInfoId.string);
              }

              showToastMessage('Email Sent Successfully', Type: 1);
            }
          } catch (ex) {
            InsertLog(ex);
            Get.back();
          }
          KIsLoading.value = false;
        },
      );
    } catch (ex) {
      InsertLog(ex);
      showToastMessage('Error While Sending Email');
    }
    KIsLoading.value = false;
    update();
  }

  checkPreviewPDFById() async {
    try {
      previewPDF.value = false;
      var response = await appService.GetDetailsWithoutId(
          'Order', 'CheckPreviewPDFById?Id=$processStatusId');
      if (response != null && response == true) {
        previewPDF.value = true;
        previewPDF.refresh();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }
}
