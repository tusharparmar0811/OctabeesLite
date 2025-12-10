// ignore_for_file: non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/storage_service.dart' as _str;

import '../Others/app_constants.dart' as _const;

final CookieManager _cookieManager = CookieManager.instance();
var ReportDashboardList;

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late Timer sessionTimer = Timer(Duration.zero, () {});
  late InAppWebViewController webView;
  // String htmlfilecontent = '';

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    // var size = Get.size;
    // log(size.toString());
    // oninit();
    if (GetPlatform.isAndroid) {
      InAppWebViewController.setWebContentsDebuggingEnabled(true);
    }
    super.initState();
  }

  // late UserScript userScript;
  // late UserScript loadSCRMjs;
  // var biURL = '${_const.KURL}BI/js/SBCRMReport';
  // oninit() async {
  //   _const.KIsLoading.value = true;
  //   if (_const.KTenantCode == 'jay') {
  //     biURL = 'http://192.168.29.125:8080/js/SBCRMReport';
  //   }

  //   userScript = UserScript(
  //       injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START, source: '''
  //                   var my_awesome_script = document.createElement('script');
  //                   my_awesome_script.setAttribute('src', $biURL);
  //                   document.head.appendChild(my_awesome_script);
  //           ''');
  //   // downloadjsfile();
  //   setState(() {});
  // }

  // downloadjsfile({Function? callback}) async {
  //   await downloadFile(biURL, 'JSFile.js', callback: (_jsFileName1) async {
  //     var check = await File(_jsFileName1).readAsString();
  //     loadSCRMjs = UserScript(
  //         injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
  //         source: check);
  //     webView.addUserScript(userScript: loadSCRMjs);
  //     if (callback != null) callback();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Dashboard'),
      body: LoadingModel(
        child: InAppWebView(
          initialFile: 'assets/webViewPlus/index.html',
          initialSettings: InAppWebViewSettings(
            useShouldOverrideUrlLoading: GetPlatform.isAndroid ? true : false,
            allowsBackForwardNavigationGestures: false,
            cacheMode: CacheMode.LOAD_NO_CACHE,
          ),
          onWebViewCreated: (InAppWebViewController controller) {
            webView = controller;
            controller.addJavaScriptHandler(
                handlerName: 'showLoading',
                callback: (args) {
                  if (args[0] == 'true' || args[0] == true) {
                    _const.KIsLoading.value = true;
                  } else {
                    _const.KIsLoading.value = false;
                  }
                });
          },
          onJsAlert: (InAppWebViewController controller,
              JsAlertRequest request) async {
            log(request.message.toString());
            return null;
          },
          onLoadStart:
              (InAppWebViewController controller, WebUri? url) async {},
          onReceivedError: (InAppWebViewController controller,
              WebResourceRequest request, WebResourceError error) {},
          onLoadStop: (InAppWebViewController controller, WebUri? url) async {
            // controller.addUserScript(userScript: userScript);
            await setVariables(url);
          },
          onConsoleMessage: (InAppWebViewController controller,
              ConsoleMessage message) async {
            if (message.message.contains('Generate')) {
              // await downloadjsfile(callback: () {
              //   webView.addUserScript(
              //       userScript: UserScript(
              //           injectionTime:
              //               UserScriptInjectionTime.AT_DOCUMENT_START,
              //           source: 'getReports();'));
              // });
            }
          },
        ),
      ),
    );
  }

  setVariables(url) async {
    var values = await GetCookiesToSetInJs(url);
    await webView.callAsyncJavaScript(
        functionBody: 'SetCookie(' + jsonEncode(values) + ');');

    sessionTimer.cancel();
    // duration reset's to a specific time
    sessionTimer = Timer(const Duration(seconds: 5), () {
      _const.KIsLoading.value = false;
      _const.KIsLoading.refresh();
      sessionTimer.cancel();
    });
  }
}

Future<Object> GetCookiesToSetInJs(url) async {
  var localStorage = _str.Storage();
  // from this function all the data from dart to html is happening
  var JsonDataToPass = {};
  String TenantId = await localStorage.getItem('TenantId');
  String TenantCode = await localStorage.getItem('TenantCode');
  String Token = await localStorage.getItem('token');
  String UserRole = await localStorage.getItem('userRole');
  String BranchId = await localStorage.getItem('BranchId');
  String UserId = await localStorage.getItem('userId');
  String URL = await localStorage.getItem('TenantAPIURL');
  String UserProductLines = await localStorage.getItem('UserProductLines');
  String TimezoneId = await localStorage.getItem('TimezoneId');
  String TenantBIURL = await localStorage.getItem('TenantBIURL');
  String CurrencyFormat = await localStorage.getItem('CurrencyFormat');

  // await _cookieManager.setCookie(url: url, name: 'TenantId', value: TenantId);
  // await _cookieManager.setCookie(
  //     url: url, name: 'TenantCode', value: TenantCode);
  // await _cookieManager.setCookie(url: url, name: 'token', value: Token);
  // await _cookieManager.setCookie(url: url, name: 'userRole', value: UserRole);
  // await _cookieManager.setCookie(url: url, name: 'BranchId', value: BranchId);
  // await _cookieManager.setCookie(url: url, name: 'userId', value: UserId);
  // await _cookieManager.setCookie(
  //     url: url, name: 'UserProductLines', value: UserProductLines);
  // await _cookieManager.setCookie(
  //     url: url, name: 'TimezoneId', value: TimezoneId);
  // await _cookieManager.setCookie(
  //     url: url, name: 'CurrencyFormat', value: CurrencyFormat);
  var size = Get.size;
  JsonDataToPass = {
    'TenantId': TenantId,
    'TenantCode': TenantCode,
    'URL': URL,
    'UserRole': UserRole,
    'BranchId': BranchId,
    'UserId': UserId,
    'token': Token,
    'UserProductLines': UserProductLines,
    'ReportDashboardList': await GetProjectReportDashboard(),
    'TenantBIURL': TenantBIURL,
    'TimezoneId': TimezoneId,
    'CurrencyFormat': CurrencyFormat,
    'Width': size.width,
    'Height': size.height,
  };

  return JsonDataToPass;
}

GetProjectReportDashboard() async {
  var data = {
    'UserRole': _const.KUserRole,
  };
  var _response = await APIRepository()
      .SaveData('Dashboard', 'GetProjectReportDashboard', data);
  return _response;
}

// downloadFile(String url, String filename, {required Function callback}) async {
//   try {
//     var dir = await getApplicationDocumentsDirectory();
//     var jsfilepath = '${dir.path}/$filename';
//     // var isExisted = await io.File(jsfilepath).exists();
//     // if (isExisted) {
//     //   await io.File(jsfilepath).delete();
//     // }
//     Dio().delete(jsfilepath);
//     await Dio().download(url, jsfilepath, deleteOnError: true,
//         onReceiveProgress: (rec, total) {
//       log('Rec: $rec, Total: $total');
//       if (rec == total || total == -1) {}
//     });
//     callback(jsfilepath);
//   } catch (e) {
//     log(e.toString());
//   }
// }
