// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../CommonModules/Model/common_models.dart';

class APIRepository {
  Dio dio = Dio();

  APIRepository() {
    var headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'TenantId': KTenantId,
      'Authorization': KToken,
      'timezoneid': KTimezoneId,
      'userId': KUserId,
      'IsFromMobileApp': true,
    };
    if (KLoginHistoryId != '0') {
      headers.addAll({'LoginHistoryID': KLoginHistoryId});
    }

    BaseOptions options = BaseOptions(
        baseUrl: KURL,
        receiveDataWhenStatusError: true,
        // connectTimeout: 60 * 1000,
        // receiveTimeout: 60 * 1000,
        headers: headers);

    dio = Dio(options)
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest:
              (RequestOptions options, RequestInterceptorHandler handler) {
            // Log the cURL equivalent before making the request
            _logRequest(options);
            return handler.next(options); // Proceed with the request
          },
          onResponse: (Response response, ResponseInterceptorHandler handler) =>
              responseInterceptor(response, handler),
          onError:
              (DioException DioException, ErrorInterceptorHandler handler) =>
                  errorInterceptor(DioException, handler),
        ),
      );
  }

  void _logRequest(RequestOptions options) {
    // Build the cURL command string
    StringBuffer curlCommand = StringBuffer();
    curlCommand
        .write('curl -X ${options.method} ${options.baseUrl}${options.path}');

    // Add headers
    options.headers.forEach((key, value) {
      curlCommand.write(' -H "$key: $value"');
    });

    // If there is data (like in POST/PUT requests), add it to the cURL command
    if (options.data != null) {
      curlCommand.write(' -d \'${options.data.toString()}\'');
    }

    // Print the cURL command to the log
    log(curlCommand.toString());
  }

  SaveData(
    Controller,
    MethodName,
    Data, {
    ProgressCallback? onSendProgress,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      //printCURL(Data);
      var response = await dio.post('api/$Controller/$MethodName',
          queryParameters: queryParameters,
          data: Data,
          onSendProgress: onSendProgress);
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        KIsLoading.value = false;
        return;
      }
    } on DioException {
      KIsLoading.value = false;
      rethrow;
    }
  }

  Future<dynamic> SaveData_Multipart(
    Controller,
    MethodName,
    Data, {
    List<String>? filePaths, // Add filePath if file is to be uploaded
    ProgressCallback? onSendProgress,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      // Create FormData for multipart request
      FormData formData = FormData();

      // Add file if filePath is provided
      if (filePaths != null && filePaths.isNotEmpty) {
        for (var filePath in filePaths) {
          formData.files.add(MapEntry(
              'file',
              await MultipartFile.fromFile(filePath,
                  filename: filePath.split('/').last)));
        }
      }
      // Use jsonEncode to serialize the Data map into a JSON string
      String jsonData = jsonEncode(Data);

      // Add other data (JSON data) to the FormData
      formData.fields.add(MapEntry('data', jsonData));

      // Build cURL command string
      String curlCommand = _generateCurlCommand(
        'api/$Controller/$MethodName',
        queryParameters,
        formData,
      );

      // Print the cURL command
      print('Generated cURL command:');
      print(curlCommand);

      // Make the POST request
      var response = await dio.post(
        'api/$Controller/$MethodName',
        queryParameters: queryParameters,
        data: formData,
        onSendProgress: onSendProgress,
      );
      if (response.statusCode == STATUS_OK) {
        return response;
      } else {
        return;
      }
    } on DioException catch (ex) {
      // Log error if necessary
      print('Error: ${ex.message}');
      rethrow;
    }
  }

  GetDetailsWithoutId(Controller, MethodName) async {
    try {
      var response = await dio.get(
        'api/$Controller/$MethodName',
      );
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return;
      }
    } catch (ex) {
      log(ex.toString());
      InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsById(Controller, MethodName, Id) async {
    try {
      var response = await dio.get(
        'api/$Controller/$MethodName/$Id',
      );
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  PostWithQueryString(Controller, ActionName, Data, queryStringParam) async {
    try {
      var response = await dio
          .post('api/$Controller/$ActionName/?$queryStringParam', data: Data);
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetAdditionalFields(Id, PageName, CategoryId, SubCategoryId) async {
    try {
      var response = await dio.get(
        'api/AdditionalField/GetAdditionalField?Id=$Id&PageName=$PageName&CategoryId=$CategoryId&SubCategoryId=$SubCategoryId',
      );
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsByFiveParam(
      Controller, MethodName, Id_1, Id_2, Id_3, Id_4, Id_5) async {
    try {
      var response = await dio.get(
          'api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3&param_3=$Id_4&param_4=$Id_5');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsBySixParam(
      Controller, MethodName, Id_1, Id_2, Id_3, Id_4, Id_5, Id_6) async {
    try {
      var response = await dio.get(
          'api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3&param_3=$Id_4&param_4=$Id_5&param_5= $Id_6');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsByExtraParam(Controller, MethodName, Id_1, Id_2, Id_3) async {
    try {
      var response = await dio
          .get('api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsByThreeParam(Controller, MethodName, Id_1, Id_2, Id_3) async {
    try {
      var response = await dio
          .get('api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsByFourParam(Controller, MethodName, Id_1, Id_2, Id_3, Id_4) async {
    try {
      var response = await dio.get(
          'api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3&param_3=$Id_4');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsByTwoParam(Controller, MethodName, Id_1, Id_2) async {
    try {
      var response =
          await dio.get('api/$Controller/$MethodName/$Id_1?param_1=$Id_2');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  AsyncSaveData(Controller, MethodName, Data,
      {ProgressCallback? onSendProgress,
      Map<String, dynamic>? queryParameters,
      Response<dynamic>? successCallBack,
      Function? onError}) async {
    try {
      dio
          .post(
            'api/$Controller/$MethodName',
            queryParameters: queryParameters,
            data: Data,
            onSendProgress: onSendProgress,
          )
          .then((value) => successCallBack, onError: onError);
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsBySevenParam(
      Controller, MethodName, Id_1, Id_2, Id_3, Id_4, Id_5, Id_6, Id_7) async {
    try {
      var response = await dio.get(
          'api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3&param_3=$Id_4&param_4=$Id_5&param_5= $Id_6&param_6= $Id_7');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }

  GetDetailsByEightParam(Controller, MethodName, Id_1, Id_2, Id_3, Id_4, Id_5,
      Id_6, Id_7, Id_8, Id_9) async {
    try {
      var response = await dio.get(
          'api/$Controller/$MethodName/$Id_1?param_1=$Id_2&param_2=$Id_3&param_3=$Id_4&param_4=$Id_5&param_5=$Id_6&param_6=$Id_7&param_7=$Id_8&param_8=$Id_9');
      if (response.statusCode == STATUS_OK) {
        return response.data;
      } else {
        return null;
      }
    } on DioException {
      // InsertLog(ex);
      rethrow;
    }
  }
}

InsertLog(e) async {
  log(e.toString());

  if (KURL != '' && !kDebugMode) {
    ErrorLogViewModel error = ErrorLogViewModel();
    error.Message = 'OBL $kVersion:$KUserId:${e.message}';
    if (e is DioException) {
      error.InnerException = e.response.toString();
      error.StackTrace = e.stackTrace.toString();
    }
    var response = await APIRepository()
        .SaveData('common', 'InsertLogforMobileApp', error.toJson());
    if (response != 1) {
      showToastMessage('Error In Saving Data', Type: 5);
    }
  }
}

requestInterceptor(
    RequestOptions options, RequestInterceptorHandler handler) async {
  bool checkPath = !options.path.contains('UpdateLoginHistory');
  if (KUserId.isEmpty && checkPath) {
    KUserId = (await Storage().getItem('userId')).toLowerCase();
    if (KUserId.isEmpty && !isProcessStarted) {
      isProcessStarted = true;
      await doReLogin();
      isProcessStarted = false;
      Fluttertoast.showToast(
        msg: 'Something went wrong! \n Please Re-Login!!!',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.SNACKBAR,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.red,
        fontSize: 20,
      );
    } else {
      return handler.next(options);
    }
  } else {
    return handler.next(options);
  }
}

responseInterceptor(
    Response response, ResponseInterceptorHandler handler) async {
  if (kDebugMode) {
    String colorCode = '\x1B[37m'; // white color
    if (response.statusCode == 200) {
      colorCode = '\x1B[32m';
    }
    log('$colorCode ${response.realUri.path} => ${response.statusCode} $colorCode');
  }
  await handleLogoutResponse(response);
  return handler.next(response);
}

errorInterceptor(
    DioException dioException, ErrorInterceptorHandler handler) async {
  KIsLoading.value = false;
  if (dioException.response != null) {
    if (kDebugMode) {
      log('\x1B[31mError : ${dioException.response!.realUri} => ${dioException.response!.statusCode} => ${dioException.response!.toString()} \x1B[0m');
    }
    if (dioException.response!.statusCode == 400 &&
            dioException.response!.toString().contains('deadlock') ||
        dioException.response!.statusCode == 500 &&
            dioException.response!.toString().contains('transient failure')) {
      showToastMessage(
          'Process did not completed, Please try again in 5-10 seconds',
          Type: 2);
    }
    await handleLogoutResponse(dioException.response);
  }
}

handleLogoutResponse(Response<dynamic>? response) {
  if (response != null) {
    if (response.statusCode == 409 ||
        response.statusCode == -1 ||
        response.statusCode == 401) {
      if (Get.isDialogOpen.isFalse) {
        Get.defaultDialog(
            barrierDismissible: false,
            confirm: TextButton(
              style: const ButtonStyle(
                  backgroundColor: MaterialStatePropertyAll(Colors.blue)),
              child: const Text(
                'Ok',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () async {
                Get.back();
                await doReLogin();
              },
            ),
            title: 'Session Changed',
            middleText: 'Same user session was created from another device!');
      }
    } else if(response.statusCode == 400){
      showToastMessage(response.data ?? 'Something went wrong!', Type: 4);
    }
  }
}

// Function to generate cURL command from FormData
String _generateCurlCommand(
    String url, Map<String, dynamic>? queryParameters, FormData formData) {
  StringBuffer curlCommand = StringBuffer();

  // Basic curl command with HTTP method and URL
  curlCommand.write('curl -X POST ');

  // Add query parameters to the URL if any
  if (queryParameters != null && queryParameters.isNotEmpty) {
    url += '?${Uri(queryParameters: queryParameters).query}';
  }

  curlCommand.write("'$url' ");

  // Add headers (you can customize it based on the headers used in your Dio request)
  curlCommand.write('-H "Content-Type: multipart/form-data" ');

  // Add files to the cURL (iterate over formData.files)
  for (var file in formData.files) {
    file.value.filename;
  }

  // Add JSON data to the cURL
  if (formData.fields.isNotEmpty) {
    formData.fields.forEach((entry) {
      curlCommand.write('-F "${entry.key}=${entry.value}" ');
    });
  }

  return curlCommand.toString();
}

void printFormDataAsJson(FormData formData) {
  final fields = formData.fields.map((e) => '"${e.key}": "${e.value}"').toList();

  final files = formData.files.map((e) {
    final file = e.value;
    return '"${e.key}": {'
        '"filename": "${file.filename}", '
        '"contentType": "${file.contentType}", '
        '"length": ${file.length}'
        '}';
  }).toList();

  log('{\n'
      '  "fields": {\n    ${fields.join(',\n    ')}\n  },\n'
      '  "files": {\n    ${files.join(',\n    ')}\n  }\n'
      '}');
}

void printCURL(FormData formData) {
    final buffer = StringBuffer();

  buffer.write('curl -X POST');

  // Add headers
  // headers?.forEach((key, value) {
  //   buffer.write(' -H "$key: $value"');
  // });

  // Add form fields
  for (var field in formData.fields) {
    buffer.write(' -F "${field.key}=${field.value}"');
  }

  // Add files
  for (var fileEntry in formData.files) {
    final multipartFile = fileEntry.value;

    // Get real file path and name
    final filePath = multipartFile.filename ?? '<unknown-path>';
    final fileName = multipartFile.filename ?? filePath.split('/').last;

    buffer.write(' -F "${fileEntry.key}=@$filePath;filename=$fileName"');
  }

  // Add URL
  //buffer.write(' "$url"');

  // Print it
  log('\n--- cURL Command ---\n${buffer.toString()}\n');
}