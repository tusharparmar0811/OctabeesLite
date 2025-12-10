import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/firebase_options.dart';

import '../Modules/Others/app_routes.dart';

class PushNotificationService {
  Future<void> setupInteractedMessage() async {
    await _firebaseMessagingBackgroundHandler(null);
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }
    await registerNotificationListeners(); // this will show the notifications
  }

  registerNotificationListeners() async {
    log('registerNotificationListeners');
    // onMessage is called when the app is in foreground and a notification is received
    FirebaseMessaging.onMessage.listen((RemoteMessage? message) {
      log('onMessage');
      if (message != null &&
          message.data['message'] != null &&
          GetPlatform.isAndroid) {
        // Future.delayed(const Duration(milliseconds: 300), () {
        debugPrint(message.data['message']);
        Fluttertoast.showToast(
          msg: message.data['message'],
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.grey,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    });
    // This function is called when the app is in the background and user clicks on the notification
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }
}

void _handleMessage(RemoteMessage message) {
  if (message.data.isNotEmpty) {
    log('_handleMessage');
    openTask(json.encode(message.data));
  } else {
    Get.offAndToNamed(Routes.LAYOUT);
  }
}

onDidReceiveNotificationResponse(details) async {
  log('onDidReceiveNotificationResponse');
  openTask(details.payload);
}

onDidReceiveBackgroundNotificationResponse(details) async {
  log('onDidReceiveBackgroundNotificationResponse');
  openTask(details.payload);
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage? message) async {
  try {
    if (Firebase.apps.isEmpty) {
      // await Firebase.initializeApp(options: _const.firebaseOptions);
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } else {
      Firebase.app(); // if already initialized, use that one
    }
    FirebaseMessaging.instance.requestPermission();
    // FirebaseMessaging _message = FirebaseMessaging.instance;
    // _message.requestPermission(
    //   alert: true,`
    //   badge: true,
    //   provisional: false,
    //   sound: true,
    // );
  } catch (ex) {
    log('pushnotificationservice$ex');
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
}

openTask(data) async {
  try {
    var payload = json.decode(data.toString());
    await setVariablesForInitiateApp();
    if (payload['TaskCategory'] != null) {
      if (Get.currentRoute == '') {
        Timer.periodic(const Duration(seconds: 1), (timer) {
          KIsLoading.value = true;
          if (Get.currentRoute == Routes.LAYOUT) {
            log(timer.isActive.toString());
            Get.toNamed(Routes.VIEW_JOB,
                arguments: {'Id': payload['id']}, preventDuplicates: false);
            timer.cancel();
          }
        });
      } else {
        KIsLoading.value = true;
        if (Get.currentRoute == Routes.VIEW_JOB) {
          Get.offAndToNamed(Routes.VIEW_JOB, arguments: {'Id': payload['id']});
        } else {
          Get.toNamed(Routes.VIEW_JOB,
              arguments: {'Id': payload['id']}, preventDuplicates: false);
        }
      }
    } else {
      Get.offAndToNamed(Routes.LAYOUT);
    }
    KIsLoading.value = false;
  } catch (ex) {
    KIsLoading.value = false;
    InsertLog(ex);
  }
}
