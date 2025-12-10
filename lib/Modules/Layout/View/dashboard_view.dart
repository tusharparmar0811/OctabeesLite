import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:octabees/Modules/Layout/Controller/dashboard_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';

late MobileDashboardController _controller;

class DashboradMaker extends StatefulWidget {
  const DashboradMaker({super.key, required this.scrollController});
  final ScrollController scrollController;
  @override
  State<DashboradMaker> createState() => _DashboradMakerState();
}

class _DashboradMakerState extends State<DashboradMaker> {
  ScrollController scrollController = ScrollController();
  // ScrollController controller1 = ScrollController();
  // ScrollController controller2 = ScrollController();
  @override
  void initState() {
    _controller = Get.put(MobileDashboardController());
    super.initState();
    // controller1.addListener(() {
    //   if (controller1.position.userScrollDirection == ScrollDirection.forward ||
    //       controller1.position.userScrollDirection == ScrollDirection.reverse) {
    //     controller2.jumpTo(controller1.position.pixels);
    //   }
    // });

    // controller2.addListener(() {
    //   if (controller2.position.userScrollDirection == ScrollDirection.forward ||
    //       controller2.position.userScrollDirection == ScrollDirection.reverse) {
    //     controller1.jumpTo(controller2.position.pixels);
    //   }
    // });

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (showDashboard.isFalse) {
        return const SizedBox.shrink();
      } else {
        return ExpansionTile(
          controller: _controller.expansionTileController,
          initiallyExpanded: false,
          title: const Text('DashBoard'),
          onExpansionChanged: (a) async {
            if (a) {
              await _controller.getMobileDashboard();
            }
          },
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // if (_controller.counterList.length <= 4)
            if (_controller.dashboardLoading.value)
              const AspectRatio(
                aspectRatio: 3,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [CircularProgressIndicator.adaptive()]),
              )
            else
              AspectRatio(
                aspectRatio: 3,
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: ListView.builder(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: _controller.counterList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var element = _controller.counterList[index];
                      return BannerDashboard(
                        title: element.label.value,
                        value: element.value.value,
                        color: element.bgcolor.value,
                      );
                    },
                  ),
                ),
              ),
            // if (_controller.counterList.length > 4)
            //   SizedBox(
            //     height: 130,
            //     child: Padding(
            //       padding: const EdgeInsets.symmetric(horizontal: 5),
            //       child: ListView.builder(
            //         controller: controller1,
            //         physics: const BouncingScrollPhysics(),
            //         shrinkWrap: true,
            //         scrollDirection: Axis.horizontal,
            //         itemCount: _controller.counterList.length ~/ 2,
            //         itemBuilder: (BuildContext context, int index) {
            //           var element = _controller.counterList[index];
            //           return BannerDashboard(
            //             title: element.ColumnName.value,
            //             value: element.value.value,
            //             color: element.bgcolor.value,
            //           );
            //         },
            //       ),
            //     ),
            //   ),
            // if (_controller.counterList.length > 4)
            //   SizedBox(
            //     height: 130,
            //     child: Padding(
            //       padding: const EdgeInsets.symmetric(horizontal: 5),
            //       child: ListView.builder(
            //         controller: controller2,
            //         physics: const BouncingScrollPhysics(),
            //         shrinkWrap: true,
            //         scrollDirection: Axis.horizontal,
            //         itemCount: (_controller.counterList.length -
            //             _controller.counterList.length ~/ 2),
            //         itemBuilder: (BuildContext context, int index) {
            //           index = _controller.counterList.length ~/ 2 + index;
            //           var element = _controller.counterList[index];
            //           return BannerDashboard(
            //             title: element.ColumnName.value,
            //             value: element.value.value,
            //             color: element.bgcolor.value,
            //           );
            //         },
            //       ),
            //     ),
            //   ),
          ],
        );
      }
    });
  }
}

class BannerDashboard extends StatelessWidget {
  const BannerDashboard(
      {super.key,
      required this.title,
      required this.value,
      this.description,
      this.icon,
      required this.color});
  final String title;
  final String value;
  final String? description;
  final String color;
  final Widget? icon;
  @override
  Widget build(BuildContext context) {
    Color finalColor =
        HexColor(color.toLowerCase() == 'yellow' ? 'Orange' : color)
            .withOpacity(0.3);

    return CardContainer(
      elevation: 5,
      borderRadius: 15,
      padding: const EdgeInsets.all(8.0),
      color: Colors.white,
      secondaryColor: finalColor,
      child: AspectRatio(
        aspectRatio: 1.6,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
              child: Text(
                value,
                style: GoogleFonts.ibmPlexSans(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.ibmPlexSans(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ),

            // Card(
            //   shape: stCardShapeMini,
            //   color: finalColor.withOpacity(0.3),
            //   child: Padding(
            //     padding: const EdgeInsets.all(4.0),
            //     child: OverflowBar(
            //       children: [
            //         Text(
            //           '12%',
            //           style: GoogleFonts.ibmPlexSans(
            //               color: Colors.white.withOpacity(0.8)),
            //         ),
            //         const SizedBox(
            //           width: 10,
            //         ),
            //         Icon(
            //           Icons.stacked_line_chart_outlined,
            //           color: finalColor,
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            if (description.hasValue)
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Text(
                  description.value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.ibmPlexSans(
                      color: Colors.white, fontSize: 12),
                ),
              )
          ],
        ),
      ),
    );
  }
}

class CardContainer extends StatelessWidget {
  const CardContainer({
    super.key,
    required this.child,
    required this.elevation,
    required this.color,
    this.borderRadius = 15,
    required this.padding,
    required this.secondaryColor,
  });
  final Widget child;
  final double elevation;
  final Color color;
  final Color secondaryColor;
  final double borderRadius;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.white,
              Colors.white,
              Colors.white,
              Colors.white,
              secondaryColor,
            ],
          ),
        ),
        child: child,
      ),
    );
  }
}
