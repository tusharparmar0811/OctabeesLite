import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:ui';

import 'package:battery_plus/battery_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';
import 'package:octabees/all_models.dart';
import 'package:permission_handler/permission_handler.dart';

int hit = 0;
late Timer timer;
late Timer timer1;
Duration kTimeLimit = const Duration(minutes: 1, seconds: 30);
initializeUserTracking(APIRepository appservice) async {
//service init and start with config
  final service = FlutterBackgroundService();
  try {
    await Permission.notification.isDenied.then((value) {
      if (value) {
        Permission.notification.request();
      }
    });
    if (await service.isRunning()) {
      service.invoke('stopService');
    }
    await service.configure(
        iosConfiguration: IosConfiguration(
          autoStart: true,
          onForeground: onStart,
          onBackground: onIOSBackground,
        ),
        androidConfiguration: AndroidConfiguration(
          onStart: onStart,
          isForegroundMode: true,
          autoStart: true,
        ));
  } catch (ex) {
    InsertLog(ex);
  }
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();
  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      log('-------------------Foreground---------------------');
      service.setAsForegroundService();
    });
    service.on('setAsBackground').listen((event) {
      log('-------------------Background---------------------');
      service.setAsBackgroundService();
    });
  }
  service.on('stopService').listen((event) {
    try {
      saveUserTrackingData();
      timer.cancel();
      timer1.cancel();
      service.stopSelf();
      service.stopSelf();
    } catch (ex) {
      log(ex.toString());
    }
  });
  await getUsersLocation();
  saveUserTrackingData();
  if (service is AndroidServiceInstance) {
    if (await service.isForegroundService()) {
      service.setForegroundNotificationInfo(
        title: 'OBLite Tracker',
        content: 'User Tracking Is On $hit ${DateTime.now()}',
      );
    }
  }
  timer1 = Timer.periodic(const Duration(seconds: 10), (timer) async {
    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        service.setForegroundNotificationInfo(
          title: 'OBLite Tracker',
          content: 'User Tracking Is On! $hit ${DateTime.now().second}',
        );
      }
    }
    getUsersLocation();
    service.invoke('update');
  });
  timer = Timer.periodic(kTimeLimit, (timer) {
    saveUserTrackingData();
    service.invoke('update');
  });
}

@pragma('vm:entry-point')
Future<bool> onIOSBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}

getUsersLocation() async {
  try {
    var position = await getLocation(getaddress: false);
    var battery = Battery();
    var storage = Storage();
    var userId = await storage.getItem('userId');
    var jsonEncodedData = await storage.getItem('UserTrackingList');
    List<UserTrackingViewModel> jsonUserTracking = [];
    if (jsonEncodedData != '') {
      var temp = jsonDecode(jsonEncodedData);
      jsonUserTracking = List<UserTrackingViewModel>.from(
          temp.map((t) => UserTrackingViewModel.fromJson(t)));
    }
    var androidDataMap = await storage.getItem('DeviceInfoDataMap');
    if (androidDataMap != '') {
      var deviceInfo = jsonDecode(androidDataMap);
      try {
        deviceInfo['BatteryLevel'] = await battery.batteryLevel;
      } catch (ex) {
        log(ex.toString());
      }

      if (position != null) {
        deviceInfo['Accuracy'] = '${position.accuracy}';
        var data = UserTrackingViewModel();
        data.Latitude = position.latitude;
        data.Longitude = position.longitude;
        data.UserId = userId;
        data.Type = 1;
        data.Address = position.address;
        data.DeviceInfo = jsonEncode(deviceInfo);
        jsonUserTracking.add(data);
      }
    }

    jsonEncodedData = jsonEncode(jsonUserTracking);
    await storage.setItem('UserTrackingList', jsonEncodedData);
  } catch (e) {
    InsertLog(e);
  }
}

saveUserTrackingData() async {
  try {
    var storage = Storage();
    var baseUrl = await storage.getItem('TenantAPIURL');
    var tenantId = await storage.getItem('TenantId');
    var authorization = await storage.getItem('token');
    var timezoneid = await storage.getItem('TimezoneId');
    var userId = await storage.getItem('userId');
    var jsonUserTracking = await storage.getItem('UserTrackingList');
    // #region get last location and add address to it
    if (jsonUserTracking != '') {
      var modelList = <UserTrackingViewModel>[];
      var temp = jsonDecode(jsonUserTracking);
      modelList = List<UserTrackingViewModel>.from(
          temp.map((t) => UserTrackingViewModel.fromJson(t)));
      if (modelList.isNotEmpty) {
        var last = modelList.last;
        modelList.last.Address = await getAddressFromGoogleApi(
            latitude: last.Latitude ?? 00, longitude: last.Longitude ?? 00);
      }
      jsonUserTracking = jsonEncode(modelList);
      // #endregion
      Dio dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          receiveDataWhenStatusError: true,
          headers: {
            'Content-type': 'application/json',
            'Accept': 'application/json',
            'TenantId': tenantId,
            'Authorization': authorization,
            'timezoneid': timezoneid,
            'userId': userId
          },
        ),
      );

      if (!IsNullOrEmpty(userId)) {
        var _response = await dio.post(
          'api/TimeSheet/SaveUserTrackingByList',
          data: jsonDecode(jsonUserTracking),
        );
        if (_response.data == true) {
          await storage.setItem('UserTrackingList', '');
        }
        hit++;
        log(hit.toString());
      }
    }
  } catch (ex) {
    log('Errror in SaveNewUserTracking');
    InsertLog(ex);
  }
}
