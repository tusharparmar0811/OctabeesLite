import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Layout/Controller/layout_controller.dart';
import 'package:octabees/Modules/Layout/View/ai_chat_view.dart';
import 'package:octabees/Modules/Layout/View/dashboard_view.dart';
import 'package:octabees/Modules/Layout/View/drawer.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:universal_io/io.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Services/connectivity_controller.dart';
import '../../Others/common.dart';

late LayoutController layoutController;
int itemInARow = 3;
// GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
const Color _color1 = Color(0xFF005288);

class LayoutPage extends StatefulWidget {
  const LayoutPage({super.key});

  @override
  State<LayoutPage> createState() => _LayoutPageState();
}

class _LayoutPageState extends State<LayoutPage> {
  ScrollController scrollController = ScrollController();
  @override
  void initState() {
    layoutController = Get.find<LayoutController>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () => showExitPopup(context),
        child: Obx(() {
          final isOffline = Get.find<ConnectivityController>().isOffline.value;
          return Scaffold(
            // key: scaffoldKey,
            appBar: AppBar(
              centerTitle: true,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              // title: kReleaseMode == false
              //     ? Text(KTenantCode, style: const TextStyle(color: Colors.white))
              //     : null,
              backgroundColor: isOffline ? Colors.red : _color1,
            ),

            drawer: const SideDrawer(),
            // body: FadingScroller(
            //     builder: (context, scrollController) =>
            //         TilesMaker(scrollController: scrollController)),
            body: GeneralLayout(scrollController: scrollController),
            floatingActionButton: layoutController.enableOctaAIAccessFlag.value
                ? FloatingActionButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 500),
                          pageBuilder: (_, __, ___) => const AIChat(),
                          transitionsBuilder: (_, animation, __, child) {
                            return ScaleTransition(
                              scale: CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                              child: child,
                            );
                          },
                        ),
                      );
                    },
                    backgroundColor: Colors.white,
                    tooltip: 'Start AI Assistant',
                    // child: const Icon(Icons.auto_awesome),
                    child: Image.asset(
                      'assets/images/octa_ai_logo.png', // Make sure the image is placed in the 'assets' folder
                      width:
                          30.0, // Adjust the size of the image inside the button
                      height: 30.0,
                    ),
                  )
                : const SizedBox.shrink(),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.endDocked,
            bottomNavigationBar: BottomAppBar(
              shape: layoutController.enableOctaAIAccessFlag.value
                  ? const CircularNotchedRectangle()
                  : null,
              notchMargin: 8,
              elevation: 8,
              color: Colors.grey[50],
              child: const SizedBox(
                height: 60,
                child: PoweredByOctabees(),
              ),
            ),
          );
        }));
  }
}

class PoweredByOctabees extends StatelessWidget {
  const PoweredByOctabees({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          try {
            launchUrl(
              Uri.parse('https://octabees.com/'),
              mode: LaunchMode.externalApplication,
            );
          } catch (ex) {
            showToastMessage('Unable to Open');
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Powered by ',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            Image.asset(
              'assets/images/Octabeesfinal.png',
              height: 24,
            ),
          ],
        ),
      ),
    );
  }
}

class GeneralLayout extends StatelessWidget {
  const GeneralLayout({super.key, required this.scrollController});
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        controller: scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            if (showDashboard.isTrue)
              DashboradMaker(
                scrollController: scrollController,
              ),
            const GridMaker(),
          ],
        ),
      );
    });
  }
}

class GridMaker extends StatelessWidget {
  const GridMaker({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 45),
      child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        double width = constraints.maxWidth;
        if (GetPlatform.isAndroid ||
            GetPlatform.isIOS ||
            GetPlatform.isMobile) {
          itemInARow = 3;
        } else if (width >= 1140) {
          itemInARow = 7;
        } else if (width >= 960) {
          itemInARow = 6;
        } else if (width >= 720) {
          itemInARow = 5;
        } else if (width >= 540) {
          itemInARow = 4;
        } else if (width >= 360) {
          itemInARow = 3;
        } else if (width >= 240) {
          itemInARow = 2;
        } else {
          itemInARow = 1;
        }
        return RefreshIndicator(
          onRefresh: () async {
            return await layoutController.getApprovalCount();
          },
          child: Obx(
            () => Skeletonizer(
              enabled: layoutController.layoutLoading.isTrue,
              child: GridView.count(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                childAspectRatio: 1.1,
                shrinkWrap: true,
                crossAxisSpacing: 0,
                mainAxisSpacing: 0,
                crossAxisCount: itemInARow,
                physics: const NeverScrollableScrollPhysics(),
                children: layoutController.visibleModules
                    .map(
                      (item) => GestureDetector(
                        onTap: () async {
                          if (KIsLoading.value) {
                            return;
                          }
                          await layoutController.onTileClicked(item.id);
                          KIsLoading.value = false;
                        },
                        child: TileWidget(
                            item: item,
                            approvalCount:
                                layoutController.approvalCount.value),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class TileWidget extends StatelessWidget {
  const TileWidget({
    super.key,
    required this.item,
    required this.approvalCount,
  });
  final CategoryModel item;
  final int approvalCount;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Card(
          elevation: 5,
          shape: stCardShape,
          child: Container(
            padding: const EdgeInsets.all(8),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icons,
                    size: 30, //Icon Size
                    color: Colors.blue, //Color Of Icon
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      item.name,
                      style: const TextStyle(fontSize: 15, color: _color1),
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        if (item.name == 'Approvals' && approvalCount != 0)
          Positioned(
            top: -5,
            right: -5,
            child: CircleAvatar(
              maxRadius: 20,
              child: FittedBox(
                fit: BoxFit.cover,
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Text(
                    '${approvalCount.value}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 25,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

Future<bool> showExitPopup(context) async {
  return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: SizedBox(
            height: 90,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Do you want to exit?'),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          exit(0);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade800),
                        child: const Text('Yes'),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                        child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text('No',
                          style: TextStyle(color: Colors.black)),
                    ))
                  ],
                )
              ],
            ),
          ),
        );
      });
}
