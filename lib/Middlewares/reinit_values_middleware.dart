import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Services/storage_service.dart';

class ReInitValuesMiddleware extends GetMiddleware {
  @override
  int? get priority => 1000;
  Storage storage = Storage();
  @override
  RouteSettings? redirect(String? route) {
    // bool isAuthenticated = false;
    return super.redirect(route);
  }

  ///This function will be called  before anything created we can use it to
  @override
  GetPage? onPageCalled(GetPage? page) {
    if (KUserId.isEmpty) {
      storage.getItem('userId').then((value) => KUserId = value);
    }
    if (KLoginHistoryId.isEmpty) {
      storage
          .getItem('LoginHistoryId')
          .then((value) => KLoginHistoryId = value);
    }
    if (KBranchId.isEmpty) {
      storage.getItem('BranchId').then((value) => KBranchId = value);
    }
    if (KToken.isEmpty) {
      storage.getItem('token').then((value) => KToken = value);
    }
    if (KTimezoneId.isEmpty) {
      storage.getItem('TimezoneId').then((value) => KTimezoneId = value);
    }
    if (KURL.isEmpty) {
      storage.getItem('TenantAPIURL').then((value) => KURL = value);
    }
    if (KTenantId.isEmpty) {
      storage.getItem('TenantId').then((value) => KTenantId = value);
    }
    if (KUserRole.isEmpty && !kDebugMode) {
      storage.getItem('userRole').then((value) {
        String temp = value;
        List<dynamic> userRole = jsonDecode(temp);
        KUserRole = userRole.join(',');
      });
    }
    Future.delayed(const Duration(seconds: 1), () {
      if (KUserId.isEmpty ||
          KToken.isEmpty ||
          KTimezoneId.isEmpty ||
          KURL.isEmpty ||
          KTenantId.isEmpty ||
          KUserRole.isEmpty) {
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
            title: 'Error!',
            middleText: 'Kindly Re-LOGIN Into App!');
      }
    });

    return super.onPageCalled(page);
  }

  ///This function will be called right before the Bindings are initialized.
  @override
  List<Bindings>? onBindingsStart(List<Bindings>? bindings) {
    // Here we can change Bindings for this page.
    return super.onBindingsStart(bindings);
  }

  //This function will be called right after the Bindings are initialized.
  @override
  GetPageBuilder? onPageBuildStart(GetPageBuilder? page) {
    // Here we can do something after  bindings created and before creating the page widget.
    return super.onPageBuildStart(page);
  }

  @override
  Widget onPageBuilt(Widget page) {
    // Page build and widgets of page will be shown
    return super.onPageBuilt(page);
  }

  //This function will be called right after disposing all the related objects
  @override
  void onPageDispose() {
    // (Controllers, views, ...) of the page.

    super.onPageDispose();
  }
}
