import 'dart:convert';
import 'dart:developer';

import 'package:async/async.dart';
import 'package:device_calendar/device_calendar.dart';
import 'package:dio/dio.dart' as dio;
import 'package:file_picker/file_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as new_http;
import 'package:image_picker/image_picker.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:universal_io/io.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Modules/Others/app.dart';
import '../Modules/Others/common.dart';
import '../Modules/Others/common_widgets.dart';
import '../all_models.dart';
import 'push_notification_service.dart';

/// Method is multi functional and used in uploading file to Server
uploadFileService({
  required bool? isForCustomer,
  String? itemDescription,
  String? documentTypeId,
  String? questionId = 'null',
  String? offlineId = 'null',
  String? parentId,
  String? jobId,
  String? referenceId,
  required bool isDocument,
  List<DocumentListVM>? documentList,
  dio.ProgressCallback? onSendProgress,
}) async {
  try {
    var localStorage = Storage();
    String allowedext = '';
    var documetApplicableExtensions =
        await localStorage.getItem('DocumetApplicableExtensions');
    var mediaApplicableExtensions =
        await localStorage.getItem('MediaApplicableExtensions');
    if (isDocument) {
      allowedext = documetApplicableExtensions;
    } else {
      allowedext = mediaApplicableExtensions;
    }
    allowedext = allowedext.replaceAll('.', '').replaceAll(' ', '');
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: allowedext.split(','),
      allowCompression: true,
    );
    if (result == null) return null;

    var mapping = {
      'ReferenceId': referenceId ??
          (kOrderType == 'Task'
              ? 'null'
              : checkNullAndReturnNullOrValue(KBasicInfoId.string)),
      'JobId': jobId ?? checkNullAndReturnNullOrValue(KJobId.string),
      'QuestionId': questionId,
      'OfflineId': offlineId,
      'Latitude': 'null',
      'ProcessStatusId': checkNullAndReturnNullOrValue(kProcessId),
      'Longitude': 'null',
      'IsForCustomer': isForCustomer,
      'IsDocument': 'null',
      'ParentId': checkNullAndReturnNullOrValue(parentId),
      'ImageDescription': checkNullAndReturnNullOrValue(itemDescription),
      'DocumentTypeId': checkNullAndReturnNullOrValue(documentTypeId),
      'IsFromNewApp': true,
    };

    var formData = dio.FormData.fromMap(mapping);
    bool preventDocToSave = false;
    List<String> existedDocList = [];
    for (var item in result.files) {
      var name = item.name.replaceAll('.${item.extension}', '');
      if (documentList != null) {
        for (var existedDoc in documentList) {
          var checkname = (existedDoc.DocumentName ??
                  existedDoc.ImageName ??
                  '')
              .replaceAll(
                  (existedDoc.DocumentType ?? existedDoc.ImageType ?? ''), '');
          if (checkname == name) {
            preventDocToSave = true;
            existedDocList.addIf(!existedDocList.contains(name), name);
          }
        }
      }
      formData.files.add(MapEntry(
        item.name,
        await dio.MultipartFile.fromFile(item.path ?? '', filename: item.name),
      ));
    }
    if (preventDocToSave) {
      showToastMessage('Document Existed Named: ${existedDocList.join(',')}');
      return;
    }
    String apiName = 'SaveImagesApp';
    if (isDocument) {
      apiName = 'SaveDocumentApp';
    }

    var response = await APIRepository()
        .SaveData('Lead', apiName, formData, onSendProgress: onSendProgress);
    showToastMessage(Type: 1, 'saveSuccessfully'.tr);
    return response;
  } catch (ex) {
    KIsLoading.value = false;
    showToastMessage('errorWhileSavingData'.tr);
    InsertLog(ex);
  }
}

/// Method is used in uploading photo to Server using camera or imagepicker
uploadAPhotoService({
  String? itemDescription,
  String? documentTypeId,
  String? questionId = 'null',
  String? offlineId = 'null',
  String? jobId,
  String? referenceId,
  String? parentId,
  required bool isDocument,
  required bool? isForCustomer,
  dio.ProgressCallback? onSendProgress,
  List<DocumentListVM>? documentList,
}) async {
  try {
    if (!GetPlatform.isAndroid && !GetPlatform.isIOS) {
      showToastMessage('This Platform Is Not Supported Yet', Type: 5);
      return null;
    }
    String? maxHeight = await Storage().getItem('MOBExpensePhotoMaxHeight');
    if (IsNullOrEmpty(maxHeight)) {
      maxHeight = '1280';
    }
    var mapping = {
      'ReferenceId':
          referenceId ?? checkNullAndReturnNullOrValue(KBasicInfoId.string),
      'JobId': jobId ?? checkNullAndReturnNullOrValue(KJobId.string),
      'QuestionId': questionId,
      'OfflineId': offlineId,
      'Latitude': 'null',
      'Longitude': 'null',
      'IsForCustomer': isForCustomer,
      'IsDocument': 'null',
      'ImageDescription': itemDescription,
      'DocumentTypeId': checkNullAndReturnNullOrValue(documentTypeId),
    };
    var formData = dio.FormData.fromMap(mapping);

    final pickedFileList = await ImagePicker().pickMultiImage(
      imageQuality: 100,
      maxHeight: double.tryParse(maxHeight),
      maxWidth: double.tryParse(maxHeight),
    );
    if (pickedFileList.isEmpty) return null;
    bool preventDocToSave = false;
    List<String> existedDocList = [];
    for (var pickedFile in pickedFileList) {
      var stream = new_http.ByteStream(DelegatingStream(pickedFile.openRead()));
      // get file length
      var length = await pickedFile.length();

      // multipart that takes file
      var filename = basename(pickedFile.path)
          .replaceAll('scaled_image_picker', '')
          .replaceAll('image_picker_', '');

      if (documentList != null) {
        for (var existedDoc in documentList) {
          var checkname = (existedDoc.DocumentName ??
                  existedDoc.ImageName ??
                  '')
              .replaceAll(
                  (existedDoc.DocumentType ?? existedDoc.ImageType ?? ''), '');
          if (checkname == filename) {
            preventDocToSave = true;
            existedDocList.addIf(!existedDocList.contains(filename), filename);
          }
        }
      }
      var item =
          new_http.MultipartFile('file', stream, length, filename: filename);
      formData.files.add(MapEntry(
        item.filename ?? '',
        await dio.MultipartFile.fromFile(pickedFile.path,
            filename: item.filename ?? ''),
      ));
    }
    if (preventDocToSave) {
      showToastMessage('Document Existed Named: ${existedDocList.join(',')}');
      return;
    }
    var response = await APIRepository().SaveData(
      'Lead',
      'SaveImagesApp',
      formData,
      onSendProgress: onSendProgress,
    );
    showToastMessage(Type: 1, 'saveSuccessfully'.tr);
    return response;
  } catch (ex) {
    KIsLoading.value = false;
    showToastMessage('errorWhileSavingData'.tr);
    InsertLog(ex);
    return null;
  }
}

/// Method is multi functional and used in uploading file to Server
takaAPhotoService({
  required bool? isForCustomer,
  String? itemDescription,
  String? documentTypeId,
  String questionId = 'null',
  String offlineId = 'null',
  String? referenceId,
  String? jobId,
  required bool isDocument,
  bool multiPickFile = false,
  dio.ProgressCallback? onSendProgress,
}) async {
  try {
    if (!GetPlatform.isAndroid && !GetPlatform.isIOS) {
      showToastMessage('This Platform Is Not Supported Yet', Type: 5);
      return null;
    }
    String? maxHeight = await Storage().getItem('MOBExpensePhotoMaxHeight');
    if (IsNullOrEmpty(maxHeight)) {
      maxHeight = '1280';
    }
    var mapping = {
      'ReferenceId':
          referenceId ?? checkNullAndReturnNullOrValue(KBasicInfoId.string),
      'JobId': jobId ?? checkNullAndReturnNullOrValue(KJobId.string),
      'QuestionId': questionId,
      'OfflineId': offlineId,
      'Latitude': 'null',
      'Longitude': 'null',
      'IsForCustomer': isForCustomer,
      'IsDocument': 'null',
      'ImageDescription': itemDescription,
      'DocumentTypeId': checkNullAndReturnNullOrValue(documentTypeId),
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
    var response = await APIRepository().SaveData(
      'Lead',
      'SaveImagesApp',
      formData,
      onSendProgress: onSendProgress,
    );
    showToastMessage(Type: 1, 'saveSuccessfully'.tr);
    return response;
  } catch (ex) {
    KIsLoading.value = false;
    showToastMessage('errorWhileSavingData'.tr);
    InsertLog(ex);
  }
}

//used to delete image to server
deleteImageById(String id) async {
  try {
    var response = await APIRepository()
        .GetDetailsWithoutId('Lead', 'DeleteImageById/?ImageId=$id');
    if (response != null) {
      showToastMessage('Deleted Successfully', Type: 1);
    } else {
      showToastMessage('Unable To Delete Item', Type: 2);
    }
    return response;
  } catch (ex) {
    KIsLoading.value = false;
    InsertLog(ex);
  }
}

/// this function is used to save Firebase token to system
/// also make sure when user logout then logout date will stored in loginHistory
/// note: firebase token should be generated once per device for notification and used again and again
saveNotificationToken({required bool islogin}) async {
  try {
    if (!GetPlatform.isWindows) {
      var appServices = APIRepository();
      final storage = Storage();
      String token = '';
      final String userId = await storage.getItem('userId');
      if (userId.isNotEmpty) {
        if (islogin) {
          token = await storage.getItem('FirebaseToken');
          if (token == '') {
            await PushNotificationService().setupInteractedMessage();
            String? firebaseToken;
            if (GetPlatform.isAndroid) {
              firebaseToken = await FirebaseMessaging.instance.getToken();
            }
            if (GetPlatform.isIOS) {
              firebaseToken = await FirebaseMessaging.instance.getAPNSToken();
            }
            await storage.setItem('FirebaseToken', firebaseToken ?? '');
            token = firebaseToken ?? '';
          }
          log('FirebaseToken : $token');
        }
        var deviceInfoDataMap = await storage.getItem('DeviceInfoDataMap');
        var data = {
          'token': islogin ? token : null,
          'userId': userId,
          'DeviceType': 'FlutterAndroidApp',
          'IsLogin': islogin ? 1 : 0,
          'DeviceInfo': deviceInfoDataMap,
        };

        appServices.SaveData('User', 'SaveNotificationToken', data);
        if (!islogin) {
          // this method should only call on logout, this API will validate the session
          appServices.GetDetailsById('Common', 'UpdateLoginHistory', KUserId);
        }
      }
    }
  } catch (ex) {
    InsertLog(ex);
  }
}

// #region  this both function used for survey form download only used multiple places
getViewFeedbackbyId({
  String id = '',
  String param_1 = '',
  String param_2 = '',
  String convertId = '',
}) async {
  try {
    KIsLoading.value = true;
    APIRepository appService = APIRepository();
    List<dynamic> response = await appService.GetDetailsById(
        'Job', 'GetViewFeedbackbyId', '$id?param_1=$param_1&param_2=$param_2');
    if (response.isNotEmpty) {
      await convertLeadFormToPDF(response, convertId.value, appService, id);
    } else {
      showToastMessage('The form is not filled. You can not download.',
          Type: 4);
    }
  } catch (ex) {
    InsertLog(ex);
    rethrow;
  } finally {
    KIsLoading.value = false;
  }
}

convertLeadFormToPDF(List<dynamic> res, String surveyId,
    APIRepository appService, String jobId) async {
  for (var element in res) {
    element['OrderType'] = kOrderType;
  }
  KIsLoading.value = true;
  var fileName = 'SurveyForm_${surveyId}_$jobId.pdf';
  try {
    var response =
        await appService.SaveData('Lead', 'ConvertLeadFormToPDF', res);
    if (response != null) {
      String downloadsFolderPath = await getApplicationDownloadDirectory();
      downloadsFolderPath += '/OctaBeesLite/';
      Directory(downloadsFolderPath)
          .create(recursive: true)
          .then((Directory directory) async {
        String filepath =
            '${directory.path}/${fileName.toString().replaceAll('/', "_")}';

        var file = File(filepath);
        final byteData = base64Decode(response);
        try {
          await file.writeAsBytes(byteData);
          showToastMessage('File Downloaded Successfully', Type: 1);
        } catch (ex) {
          showToastMessage('There is some error while downloading', Type: 2);
          KIsLoading.value = false;
        }
      });
    }
    KIsLoading.value = false;
  } catch (ex) {
    KIsLoading.value = false;
    showToastMessage('There is some error while downloading', Type: 2);

    InsertLog(ex);
    rethrow;
  }
}

// #endregion

// #region used for locaion
/// a common method to get location with geocodeing address to all over the system
Future<locationServiceModel?> getLocation(
    {bool getaddress = true, bool checkPermission = true}) async {
  locationServiceModel locationDetails = locationServiceModel();
  if (!Platform.isWindows) {
    try {
      String address = '';
      if (checkPermission) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        } else if (permission == LocationPermission.deniedForever) {
          permission = await Geolocator.checkPermission();
          permission = await Geolocator.requestPermission();
          return Future.error(
              'Location permissions are permanently denied, we cannot request permissions.');
        }
      }
      var finalPosition = await Geolocator.getCurrentPosition(
        // forceAndroidLocationManager: true,
        desiredAccuracy: LocationAccuracy.bestForNavigation,
      );
      if (getaddress) {
        address = await getAddressFromGoogleApi(
          latitude: finalPosition.latitude,
          longitude: finalPosition.longitude,
        );
      }
      locationDetails.latitude = finalPosition.latitude;
      locationDetails.longitude = finalPosition.longitude;
      locationDetails.accuracy = finalPosition.accuracy;
      locationDetails.speed = finalPosition.speed;
      locationDetails.speedAccuracy = finalPosition.speedAccuracy;
      locationDetails.heading = finalPosition.heading;
      locationDetails.isMocked = finalPosition.isMocked;
      locationDetails.timestamp = finalPosition.timestamp;
      locationDetails.address = address;
      return locationDetails;
    } catch (ex) {
      log(ex.toString());
      return null;
    }
  } else {
    return null;
  }
}

Future<String> getAddressFromGoogleApi(
    {double latitude = 0.00, double longitude = 0.00}) async {
  try {
    dio.Dio tempDio = dio.Dio();
    var mapApi = await Storage().getItem('GoogleAPIKeyForMobileAPP');
    String url =
        'https://maps.googleapis.com/maps/api/geocode/json?latlng=$latitude,$longitude&key= $mapApi';
    var response = await tempDio.get(url);
    // address.value = _response.toString();
    if (response.statusCode == 200) {
      if (response.data != null) {
        if (response.data['status'] == 'OK') {
          if (response.data['results'] != null &&
              response.data['results'] != '') {
            if (response.data['results'][0] != null) {
              if (response.data['results'][0]['formatted_address'] != null) {
                return response.data['results'][0]['formatted_address'];
              }
            }
          }
        } else if (response.data['status'] == 'REQUEST_DENIED') {
          throw Exception(response.data['error_message'].toString());
        }
      }
    }
    return '';
  } catch (ex) {
    InsertLog(ex);
    return '';
  }
}
// #endregion

/// a Common method to apply dynamic form validation from system
/// also used in  convert case
applyValidations(
  APIRepository appService,
  Function callback, {
  String? convertTo,
  String? leadStatus,
  String? productLineId,
  String? categoryId,
  String? subCategoryId,
}) async {
  bool isNew = false;
  if (IsNullOrEmpty(KBasicInfoId.value)) {
    isNew = true;
  } else {
    isNew = false;
  }
  var response = await appService.GetDetailsBySevenParam(
    'Lead',
    'ApplyValidations',
    leadStatus,
    kOrderType,
    convertTo,
    productLineId,
    isNew,
    categoryId,
    subCategoryId,
  );
  if (response != null) {
    List<String> fieldToBeValidate = [];
    for (var i in response) {
      fieldToBeValidate.add(i.toString());
    }
    callback(fieldToBeValidate);
  }
}

/// used to download file with just a URL and entension
Future<bool> downloadAFileService(
    String url, String fileNameWithExtension) async {
  try {
    var path = await getApplicationDownloadDirectory();
    path = '$path/OctaBeesLite/';
    var response = await dio.Dio().download(url, path + fileNameWithExtension,
        onReceiveProgress: (received, total) {
      log('${(received / total * 100).toStringAsFixed(0)}%');
    });
    if (response.statusMessage == 'OK') {
      return true;
    }
    return false;
  } catch (e) {
    InsertLog(e);
    return false;
  }
}

/// used for get download path for platform wise
Future<String> getApplicationDownloadDirectory() async {
  String path = '';
  if (await storagePermission()) {
    if (GetPlatform.isAndroid) {
      path = '/storage/emulated/0/Download';
    } else if (GetPlatform.isIOS) {
      path =
          await getApplicationDocumentsDirectory().then((value) => value.path);
    } else if (GetPlatform.isWindows) {
      path = await getApplicationDocumentsDirectory()
          .then((value) => value.path.replaceAll('Documents', 'Downloads'));
    }
  }
  return path;
}

/// a Common method to check dynamic form validation from system
/// also used in  convert case
Future<bool> getFormValidations({
  required String convertToLabalName,
  required String convertOrderFrom,
  required String convertOrderTo,
  String? categoryId,
  String? subCategoryId,
  String? status,
  bool validateMandatoryFields = false,
  int validationType = 1,
}) async {
  bool flag = true;
  if (KBasicInfoId.value.hasValue) {
    var appService = APIRepository();
    var objFormValidation = FormValidation();
    objFormValidation.ValidationType = validationType;
    objFormValidation.ValidationFor = convertOrderFrom;
    objFormValidation.ConversionTo = convertOrderTo;
    objFormValidation.ProductLineId = kProductline;
    objFormValidation.CategoryId = categoryId;
    objFormValidation.SubCategoryId = subCategoryId;
    objFormValidation.StatusId = status;
    objFormValidation.ModuleId = KBasicInfoId.string;

    var reponse = await appService.SaveData(
        'Order', 'GetFormValidations', objFormValidation);

    var result = FormValidtionCount.fromJson(reponse);
    if (result.StatusFormValidation == 1) {
      String statusName = '';
      if (!IsNullOrEmpty(result.requiredStatusName)) {
        statusName = result.requiredStatusName ?? '';
      }
      showToastMessage(
          'You can convert ${objFormValidation.ValidationFor} to $convertToLabalName with$statusName status only.');
      flag = false;
    }

    if (result.DocumentFormValidation.isNotEmpty) {
      showToastMessage('Please upload the ${result.DocumentNames ?? ""}');
      flag = false;
    }
    if (validateMandatoryFields) {
      if (flag) {
        var response = await appService.GetDetailsByFiveParam(
            'Lead',
            'ValidateModuleById',
            status,
            KBasicInfoId.string,
            convertOrderFrom,
            convertOrderTo,
            kProductline);
        if (response == true) {
          showToastMessage('Please enter the mandatory fields');
          flag = false;
        }
      } else {
        flag = false;
      }
    }
  }
  return flag;
}

// #region methods when user re open app
/// this method is called when user reopen the app
setVariablesForInitiateApp() async {
  try {
    var st = Storage();
    String jsonFlags = await st.getItem('jsonFlags');
    if (jsonFlags != '') {
      var decodedResponse = json.decode(jsonFlags);

      // _const.KToken = await st.getItem('token');
      KURL = await st.getItem('TenantAPIURL');
      // _const.KTimezoneId = await st.getItem('TimezoneId');
      KUserRole = await st.getItem('userRole');
      if (KUserRole != '') {
        List<dynamic> userRole = await jsonDecode(KUserRole);
        KUserRole = userRole.join(',');
      }
      KToken = "Bearer ${decodedResponse["access_token"] ?? ''}";
      KTimezoneId = decodedResponse['TimezoneId'] ?? '';
      KLoginHistoryId = decodedResponse['LoginHistoryId'] ?? '';
      kDisplayName = decodedResponse['displayName'] ?? '';
      KUserId = decodedResponse['userId'] ?? '';
      KUserId = KUserId.toLowerCase();
      KTenantId = await st.getItem('TenantId');
      KTenantCode = await st.getItem('TenantCode');
      await checkAndUpdatePath(decodedResponse);
      await setModuleHideAndRoleRights(st);
    }
  } catch (ex) {
    InsertLog(ex);
  }
}

setModuleHideAndRoleRights(Storage st) async {
  var moduleHideList = await st.getItem('ModuleHideList');
  var decodeResponse = jsonDecode(moduleHideList);
  kModuleHideList = List<ModuleSubScreens>.from(
      decodeResponse.map((x) => ModuleSubScreens.fromJson(x)));
  var rolRightList = await st.getItem('RoleRights');
  var decodeResponse1 = jsonDecode(rolRightList);
  kRights = RightsViewModel.fromJson(decodeResponse1);
}
// #endregion

// #region when task is created then calander event should be created
/// code for genetate calander event into mobile application
addTaskEventToCalander(TaskListModel task) async {
  try {
    if (task.EndDate == null && task.StartDate != null) {
      task.EndDate =
          task.StartDate!.add(convertDoubleToDuration(task.TaskTime ?? 0));
    }
    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      DeviceCalendarPlugin deviceCalendarPlugin = DeviceCalendarPlugin();
      PermissionStatus status = await Permission.calendarFullAccess.request();
      var permission1 = await deviceCalendarPlugin.hasPermissions();
      if (permission1.data ?? false || status.isGranted) {
        Calendar calander = await fetchCalendarId(deviceCalendarPlugin);
        final newEvent = Event(calander.id);
        newEvent.eventId = task.Id.value;
        newEvent.title = task.TaskCategory;
        newEvent.description = task.TaskDescription;
        newEvent.availability = Availability.Free;
        newEvent.start = await getTZDateTime(task.StartDate!);
        newEvent.end = await getTZDateTime(task.EndDate!);
        newEvent.url = Uri.dataFromString(task.Id.value);

        final createResult =
            await deviceCalendarPlugin.createOrUpdateEvent(newEvent);
        if ((createResult?.isSuccess ?? false) && kDebugMode) {
          showToastMessage('Event added to calendar.', Type: 1);
        } else {
          InsertLog(createResult?.errors[0].errorMessage);
        }
      }
    }
  } on Exception catch (e) {
    log(e.toString());
    KIsLoading.value = false;
  }
}

Future<TZDateTime> getTZDateTime(DateTime date) async {
  final location = tz.getLocation('Asia/Kolkata');
  date = date
      .subtract(Duration(milliseconds: date.millisecond, seconds: date.second));

  return TZDateTime.from(date, location);
}

fetchCalendarId(DeviceCalendarPlugin deviceCalendarPlugin) async {
  try {
    final calendarsResult = await deviceCalendarPlugin.retrieveCalendars();
    if (calendarsResult.isSuccess && calendarsResult.data != null) {
      for (final calendar in calendarsResult.data!) {
        if (calendar.isDefault == true) {
          return calendar;
        }
      }
    }
    return calendarsResult.data![0];
  } catch (e) {
    print('Error fetching calendars: $e');
  }
}

Duration convertDoubleToDuration(double value) {
  int hours = value.floor();
  int minutes = ((value - hours) * 60).round();

  return Duration(hours: hours, minutes: minutes);
}

  openMap(String? latitude, String? longitude) async {
  String googleMapsUrl =
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
  if (await canLaunch(googleMapsUrl)) {
    var response = await launch(googleMapsUrl);
    if (response == false) {
      showToastMessage('Could not Launch Map', Type: 2);
    }
  } else {
    showToastMessage('Could not Launch Map', Type: 2);
  }
}
// #endregion
