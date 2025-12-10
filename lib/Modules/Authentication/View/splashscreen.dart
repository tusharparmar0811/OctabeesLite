import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Authentication/Controller/login_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Services/common_services.dart';

import '../../../Services/storage_service.dart';
import '../../../Services/translation_service.dart';
import '../../Others/app_routes.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  // Timer? _timer;
  int _second = 3; // set timer for 3 second and then direct to next page

  void _startTimer() {
    const period = Duration(milliseconds: 300);

    // _timer =
    Timer.periodic(period, (timer) async {
      setState(() {
        _second--;
      });
      if (_second == 0) {
        timer.cancel();
        try {
          var storage = Storage();
          String tenantId = await storage.getItem('TenantId');
          String tenantCode = await storage.getItem('TenantCode');
          String userId = await storage.getItem('userId');

          var localeString = await storage.getItem('CurrentLocale');
          Locale? locale = localeString != ''
              ? Locale(localeString)
              : TranslationService.locale;
          if (locale != null) {
            Get.updateLocale(locale);
          }

          if (userId != '' && tenantCode != '' && tenantId != '') {
            // if (!Platform.isWindows) {
            //   await FirebaseMessaging.instance.setAutoInitEnabled(true);
            // }
            await refreshToken(storage, tenantId);
            // await checkLogin();
          } else if (tenantCode == '') {
            Get.offAndToNamed(Routes.COMPANYCODE);
          } else if (tenantId == '') {
            // await setVariables();
            Get.offAndToNamed(Routes.COMPANYCODE);
          } else if (userId == '') {
            // await setVariables();
            Get.offAndToNamed(Routes.COMPANYCODE);
          } else {
            await checkLogin();
          }
        } catch (ex) {
          InsertLog(ex);
        }
        // if you use this splash Authentication on the very first time when you open the page, use below code
      }
    });
  }

  // void _cancelFlashsaleTimer() {
  //   if (_timer != null) {
  //     _timer!.cancel();
  //     _timer = null;
  //   }
  // }

  @override
  void initState() {
    // set status bar color to transparent and navigation bottom color to black21
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
    );

    if (_second != 0) {
      _startTimer();
    }
    super.initState();
  }

  @override
  void dispose() {
    // _cancelFlashsaleTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: Container(
          height: kBottomNavigationBarHeight,
          alignment: Alignment.center,
          child: const Text(
            'v. $kVersion',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        body: WillPopScope(
          onWillPop: () {
            return Future.value(false);
          },
          child: Container(
            // margin: const EdgeInsets.only(top: 75),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/Octabeesfinal.png',
                  width: 300,
                  height: 200,
                ),
                const SizedBox(height: 10),
                const Hero(
                  tag: 'loading',
                  child: CircularProgressIndicator(
                    color: Colors.orange,
                  ),
                )
              ],
            ),
          ),
        ));
  }

  checkLogin() async {
    var localStorage = Storage();
    try {
      var timeExpire = await localStorage.getItem('TokenExpire');
      var url = await localStorage.getItem('TenantAPIURL');
      var username = await localStorage.getItem('UserName');
      var password = await localStorage.getItem('Password');
      if (timeExpire != '' && username != '' && password != '') {
        var formatter = DateFormat('EEE, dd MMM yyyy HH:mm:ss ' 'Z');
        var expiredDate = formatter.parse(timeExpire);
        String stringED = DateFormat('dd-MM-yyyy').format(expiredDate);
        String stringCD = DateFormat('dd-MM-yyyy').format(DateTime.now());

        if (DateTime.now().isAfter(expiredDate) || stringED == stringCD) {
          var controller = Get.put(LogInController());
          var type = false;
          if (url.contains('https')) {
            type = true;
          }

          await controller.login(type, username, password,
              fromSplashscreen: true);
          Get.delete<LogInController>();
        } else {
          await setVariablesForInitiateApp();
          Get.offAndToNamed(Routes.LAYOUT);
        }
      } else {
        throw 'route to company';
      }
    } catch (ex) {
      Get.delete<LogInController>();
      await localStorage.RemoveOtherAllCookies();
      Get.offAndToNamed(Routes.LOGIN);
    }
  }

  refreshToken(Storage localStorage, String tenantId) async {
    try {
      String email = await localStorage.getItem('UserName');
      String password = await localStorage.getItem('Password');
      String apiURL = await localStorage.getItem('TenantAPIURL');
      String token = await localStorage.getItem('refresh_token');
      if (tenantId.isEmpty) {
        tenantId = await localStorage.getItem('TenantId');
      }
      var dio = Dio();
      dio.options.receiveDataWhenStatusError = true;
      dio.options.connectTimeout = const Duration(seconds: 5);
      dio.options.followRedirects = false;
      dio.options.maxRedirects = 0;
      dio.options = BaseOptions(
          receiveDataWhenStatusError: true,
          receiveTimeout: const Duration(minutes: 1),
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
            'TenantId': tenantId,
          });
      final Map<String, String> bodyParams = {
        'UserName': email,
        'Password': password,
        'refresh_token': token,
        'grant_type': 'refresh_token',
      };
      var response = await dio.post(
        '${apiURL}Token',
        data: bodyParams,
      );
      if (response.data != null) {
        await setLocalStorageToMobile(response.data, localStorage, apiURL,
            checkRight: false);
        Get.offAndToNamed(Routes.LAYOUT);
      }
    } on DioException catch (ex) {
      log(ex.toString());
      if (ex.response?.statusCode == 500) {
        Fluttertoast.showToast(
          msg: 'Logged Out due to invalid session',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.grey,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        await doReLogin();
      } else {
        await checkLogin();
      }
    }
  }
}
