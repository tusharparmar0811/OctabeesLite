import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Layout/View/layout_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/common_services.dart';
import '../../Others/app.dart';
import '../../Others/common_widgets.dart';

var localStorage = Storage();

class SideDrawer extends StatefulWidget {
  const SideDrawer({
    super.key,
  });

  @override
  State<SideDrawer> createState() => _SideDrawerState();
}

class _SideDrawerState extends State<SideDrawer> {
  RxString logoPath = 'Content/Images/$KTenantCode/logo.png'.obs;
  String joinString = '';
  setpath() async {
    logoPath.value = await localStorage.getItem('LogoPath');
    logoPath.refresh();
  }

  double width = Get.width / 1.5;

  @override
  void initState() {
    setpath();
    joinString = '';
    if (kDisplayName.hasValue) {
      List<String> lst = kDisplayName.split(' ');
      for (var name in lst) {
        if (name != '') {
          joinString += name[0];
        }
        if (joinString.length >= 2) {
          break;
        }
      }
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: width,
      backgroundColor: Colors.transparent,
      elevation: 10,
      child: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(
                    () => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: CachedNetworkImage(
                          height: 150,
                          fit: BoxFit.scaleDown,
                          imageUrl: '$KURL/${logoPath.value}',
                          progressIndicatorBuilder:
                              (context, url, downloadProgress) => Center(
                                  child: !GetPlatform.isIOS
                                      ? LinearProgressIndicator(
                                          color: Colors.grey.shade100,
                                          backgroundColor: Colors.transparent,
                                          minHeight: 10,
                                        )
                                      : const CircularProgressIndicator
                                          .adaptive()),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),

                  Container(
                    color: const Color(0xFF005288),
                    width: double.maxFinite,
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          minRadius: 28,
                          backgroundColor: Colors.white,
                          child: Text(joinString,
                              style: const TextStyle(
                                  fontSize: 22.0, fontWeight: FontWeight.bold)),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  kDisplayName,
                                  textAlign: TextAlign.justify,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  KUserRole.split(',').join(', '),
                                  textAlign: TextAlign.justify,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // UserAccountsDrawerHeader(
                  //   arrowColor: Colors.white,
                  //   accountName: null,
                  //   accountEmail: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text(
                  //         'Name : ' + kDisplayName,
                  //         // style: const TextStyle(color: Colors.black),
                  //       ), //userName
                  //       Text(
                  //         'Role : ${KUserRole}',
                  //         // style: const TextStyle(fontWeight: FontWeight.bold),
                  //       ),
                  //     ],
                  //   ),
                  //   // decoration: BoxDecoration(
                  //   //   image: DecorationImage(
                  //   //     image: NetworkImage(
                  //   //       '${KURL}/$logoPath',
                  //   //     ),
                  //   //   ),
                  //   // ),
                  //   currentAccountPicture: CircleAvatar(
                  //     backgroundColor: Colors.white,
                  //     child: Text(joinString,
                  //         style: const TextStyle(
                  //             fontSize: 22.0, fontWeight: FontWeight.bold)),
                  //   ),
                  // ),
                  Obx(
                    () => Visibility(
                      visible: layoutController.branchList.length > 1,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: CommonDropDown(
                          label: 'Branch',
                          value: KBranchId,
                          dropDownElements: layoutController.branchList,
                          onChanged: (dynamic selectedValue) async {
                            // KIsLoading.value = true;
                            KBranchId = selectedValue.Id ?? '';
                            layoutController
                                .checkLogoExistsBranchWise(KBranchId)
                                .then((response) {
                              logoPath.value = response;
                            });
                            await Storage().setItem('BranchId', KBranchId);
                            await layoutController.onBranchChange(KBranchId);
                            await layoutController.getApprovalCount();
                            // KIsLoading.value = false;
                          },
                        ),
                      ),
                    ),
                  ),

                  // ListTile(
                  //   title: Text(
                  //     'profile'.tr,
                  //   ), //profile
                  //   leading: const Icon(FontAwesome.user_large),
                  //   onTap: () {},
                  // ),
                  //       ListTile(
                  //         title: Text(
                  //           'changePassword'.tr,
                  //         ), //changePassword
                  //         leading: const Icon(FontAwesome.key),
                  //         onTap: () {},
                  //       ),
                  //       ListTile(
                  //         title: Text(
                  //           'sync'.tr,
                  //         ), //sync
                  //         leading: const Icon(FontAwesome.reply),
                  //         onTap: () {},
                  //       ),
                  //       ListTile(
                  //         title: Text(
                  //           'Change Language'.tr,
                  //         ), //hindi
                  //         leading: const Icon(FontAwesome.language),
                  //         onTap: () async {
                  //           try {
                  //             if (Get.locale == const Locale('hi', 'IN')) {
                  //               Get.updateLocale(const Locale('en', 'US'));
                  //             } else {
                  //               Get.updateLocale(const Locale('hi', 'IN'));
                  //             }
                  //             localStorage.setItem(
                  //                 'CurrentLocale', Get.locale.toString());
                  //           } catch (ex) {
                  //             InsertLog(ex);
                  //             showToastMessage('Unable to Change Language'.tr, Type: 2);
                  //           }
                  //         },
                  //       ),
                ],
              ),
            ),
            Column(
              children: [
                const Divider(),
                // ListTile(
                //   title: Text(
                //     'settings'.tr,
                //   ), //settings
                //   leading: const Icon(FontAwesome.gear),
                //   onTap: () {},
                // ),
                // Visibility(
                //   visible: kDebugMode,
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(horizontal: 20),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         const Text('Card Wise View'),
                //         Switch(
                //           value: kShowCardWiseGroupView,
                //           onChanged: (v) {
                //             setState(() {
                //               kShowCardWiseGroupView =
                //                   !kShowCardWiseGroupView;
                //             });
                //           },
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                ListTile(
                  title: Text(
                    'Calendar'.tr,
                  ), //Calendar
                  leading:
                      const Icon(FontAwesome.calendar_days),
                  onTap: () async {
                    await Get.toNamed(Routes.Calendar);
                  },
                ),
                Visibility(
                  visible: kDebugMode,
                  child: ListTile(
                    title: const Text(
                      'Settings',
                    ), //signOut
                    leading: const Icon(FontAwesome.gear_solid),
                    onLongPress: () async {
                      await backToCompanyCode();
                    },
                    onTap: () async {
                      await Get.toNamed(Routes.Settings);
                      KIsLoading.value = true;
                      setState(() {
                        layoutController.updatelayout();
                        Get.appUpdate();
                      });

                      KIsLoading.value = false;
                    },
                  ),
                ),
                ListTile(
                  title: Text(
                    'signOut'.tr,
                  ), //signOut
                  leading:
                      const Icon(FontAwesome.arrow_right_from_bracket_solid),
                  onTap: () async {
                    await checkandSignOut();
                  },
                ),
                ListTile(
                  title: Text(
                    '${'version'.tr} $kVersion',
                  ),
                  leading: const Icon(FontAwesome.code_branch_solid),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  signOut() async {
    try {
      await saveNotificationToken(islogin: false);
      await localStorage.RemoveOtherAllCookies();
    } catch (ex) {
      InsertLog(ex);
    }
    // Get.offAllNamed(Routes.UserLocationMessage);
    Get.offAllNamed(Routes.LOGIN);
  }

  checkandSignOut() async {
    if (kIsTrackingStillOn) {
      var stopTrackingOnLogout =
          await localStorage.getItem('StopTrackingOnLogout');
      if (stopTrackingOnLogout.toLowerCase().replaceAll(' ', '') == 'true') {
        WidgetsFlutterBinding.ensureInitialized();
        var isUserTrackingEnable =
            await localStorage.getItem('IsUserTrackingEnable');
        var isTrackingEnablefortheUser =
            await localStorage.getItem('IsTrackingEnablefortheUser');
        if (isUserTrackingEnable.toLowerCase().replaceAll(' ', '') == 'true' &&
            isTrackingEnablefortheUser.toLowerCase().replaceAll(' ', '') ==
                'true') {
          final service = FlutterBackgroundService();
          if (await service.isRunning()) {
            service.invoke('stopService');
            kIsTrackingStillOn = false;
          }
        }
        await signOut();
      } else {
        showMessage();
      }
    } else {
      await signOut();
    }
  }

  showMessage() {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Acknowledgement'),
          content: const Text(
              'User Tracking Is Active! Please End The Day To Sign Out.'),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
