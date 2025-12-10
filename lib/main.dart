import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Modules/Others/app_routes.dart';
import 'Services/connectivity_controller.dart';
import 'Services/push_notification_service.dart';
import 'Services/storage_service.dart';
import 'Services/translation_service.dart';
import 'theme.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    if (!GetPlatform.isWindows) {
      var storage = Storage();
      String url = await storage.getItem('TenantAPIURL');
      if (url != '') {
        await PushNotificationService().setupInteractedMessage();
        String? firebaseToken = await FirebaseMessaging.instance.getToken();
        await storage.setItem('FirebaseToken', firebaseToken ?? '');
      }
    }

    // Initialize GetX ConnectivityController globally
    Get.put(ConnectivityController());

    runApp(const MyApp());
  } catch (ex) {
    runApp(const MyApp());
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OctaBees Lite',
      theme: theme(context),
      locale: TranslationService.locale,
      fallbackLocale: TranslationService.fallbackLocale,
      translations: TranslationService(),
      getPages: AppPages.routes,
      initialRoute: AppPages.INITIAL,
      builder: (context, child) {
        return Stack(
          children: [
            child!,
            // Optional: Overlay shown when offline
            // Obx(() {
            //   final isOffline = Get.find<ConnectivityController>().isOffline.value;
            //   return isOffline
            //       ? const Positioned(
            //           top: 10,
            //           left: 0,
            //           right: 0,
            //           child: Material(
            //             color: Colors.red,
            //             child: Padding(
            //               padding: EdgeInsets.all(10.0),
            //               child: Text(
            //                 'No internet connection',
            //                 style: TextStyle(color: Colors.white),
            //                 textAlign: TextAlign.center,
            //               ),
            //             ),
            //           ),
            //         )
            //       : const SizedBox();
            // }),
          ],
        );
      },
    );
  }
}
