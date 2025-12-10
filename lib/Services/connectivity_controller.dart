import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ConnectivityController extends GetxController {
  var isOffline = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkInitialConnectivity();
    _listenToConnectivityChanges();
  }

  void _checkInitialConnectivity() async {
    ConnectivityResult result = await Connectivity().checkConnectivity();
    isOffline.value = result == ConnectivityResult.none;
  }

  void _listenToConnectivityChanges() {
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      bool offline = result == ConnectivityResult.none;

      if (offline != isOffline.value) {
        isOffline.value = offline;

        Get.snackbar(
          'Connectivity Status',
          offline ? 'Internet connection lost!' : 'We\'re back online!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: offline ? Colors.red : Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }
    });
  }
}
