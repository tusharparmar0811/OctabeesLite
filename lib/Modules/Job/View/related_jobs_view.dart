import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Job/Controller/related_jobs_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

late RelatedJobController relatedJobController;
late ScrollController scrollController;
var lazyLoadOn = false;

class RelatedJobView extends StatefulWidget {
  const RelatedJobView({super.key});

  @override
  State<RelatedJobView> createState() => _RelatedJobViewState();
}

class _RelatedJobViewState extends State<RelatedJobView> {
  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 30) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        // await Future.delayed(Duration(seconds: 5));
        await relatedJobController.OnLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  void initState() {
    relatedJobController = Get.put(RelatedJobController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    KIsLoading.value = false;
    Get.delete<RelatedJobController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Related Task'),
        body: GetBuilder<RelatedJobController>(
          builder: (relatedJobController) {
            return relatedJobController.showLoading.value
                ? const Center(
                    // child: CircularProgressIndicator.adaptive(),
                    )
                : relatedJobController.taskList.isNotEmpty
                    ? Scrollbar(
                        controller: scrollController,
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          controller: scrollController,
                          scrollDirection: Axis.vertical,
                          shrinkWrap: true,
                          itemCount: relatedJobController.taskList.length,
                          itemBuilder: (BuildContext context, int index) {
                            var item = relatedJobController.taskList[index];
                            // item.ContactName =
                            //     item.ContactName?.replaceAll(r'/', '') ?? '';

                            // item.ContactName =
                            //     item.ContactName?.replaceAll('<b>', '') ?? '';
                            item.ContactName = (item.ContactName ?? '')
                                .replaceAll('<b>', '')
                                .replaceAll('</b>', '');
                            return Card(
                              margin: const EdgeInsets.all(10),
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        left: BorderSide(
                                          color:
                                              GetStatusColor(item.StatusName) ??
                                                  Colors.black,
                                          width: 3.0,
                                        ),
                                      ),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Visibility(
                                                visible: !IsNullOrEmpty(
                                                    item.OrderPrefix),
                                                child: Container(
                                                  decoration:
                                                      const BoxDecoration(
                                                          color: Colors.grey,
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          5))),
                                                  margin: const EdgeInsets.only(
                                                      left: 2.0, bottom: 5),
                                                  padding:
                                                      const EdgeInsets.all(3),
                                                  child: IconWithText(
                                                      item.OrderPrefix,
                                                      customSpace: ' ',
                                                      padding:
                                                          const EdgeInsets.all(
                                                              0),
                                                      icon: FontAwesome
                                                          .hashtag_solid,
                                                      iconColor: Colors.white,
                                                      iconSize: 12,
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold)),
                                                ),
                                              ),
                                              if ((item.TaskCategory ?? '') !=
                                                  '')
                                                IconWithText(
                                                  // icon: Icons.home,
                                                  item.TaskCategory ?? '',
                                                  style: const TextStyle(
                                                      fontSize: 12.0,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 05,
                                          ),
                                          IconWithText(
                                            item.JDate,
                                            icon: Icons.calendar_month_sharp,
                                            style: const TextStyle(
                                                fontSize: 12.0,
                                                color: Colors.black),
                                          ),
                                          if ((item.ContactName ?? '') != '')
                                            IconWithText(
                                                item.ContactName?.replaceAll(
                                                        '</b>', '') ??
                                                    '',
                                                style: const TextStyle(
                                                    fontSize: 15.0,
                                                    color: Colors.blueAccent,
                                                    fontWeight:
                                                        FontWeight.bold),
                                                icon: FontAwesome.building),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              if ((item.AssignToName ?? '') !=
                                                  '')
                                                IconWithText(
                                                  item.AssignToName ?? '',
                                                  icon: Icons.person,
                                                  style: const TextStyle(
                                                      color: Colors.blue,
                                                      fontSize: 13.0),
                                                ),
                                              if (item.StatusName ==
                                                      'Completed' &&
                                                  item.StatusName != null)
                                                Text(
                                                  item.StatusName ?? '',
                                                  style: TextStyle(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      fontSize: 12.0),
                                                ),
                                              if (item.StatusName ==
                                                      'Pending' &&
                                                  item.StatusName != null)
                                                Text(
                                                  item.StatusName ?? '',
                                                  style: TextStyle(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      fontSize: 12.0),
                                                ),
                                              if (item.StatusName ==
                                                      'InProgress' &&
                                                  item.StatusName != null)
                                                Text(
                                                  item.StatusName ?? '',
                                                  style: TextStyle(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      fontSize: 12.0),
                                                ),
                                              if (item.StatusName ==
                                                      'Rescheduled' &&
                                                  item.StatusName != null)
                                                Text(
                                                  item.StatusName ?? '',
                                                  style: TextStyle(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      fontSize: 12.0),
                                                ),
                                              if (item.StatusName ==
                                                      'Cancelled' &&
                                                  item.StatusName != null)
                                                Text(
                                                  item.StatusName ?? '',
                                                  style: TextStyle(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      fontSize: 12.0),
                                                ),
                                              if (item.StatusName ==
                                                      'reassigned' &&
                                                  item.StatusName != null)
                                                Text(
                                                  item.StatusName ?? '',
                                                  style: TextStyle(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      fontSize: 12.0),
                                                ),
                                            ],
                                          ),
                                          if ((item.CompAddress ?? '') != '')
                                            IconWithText(
                                              item.CompAddress ?? '',
                                              icon: Icons.location_on,
                                              style: const TextStyle(
                                                  fontSize: 12.0,
                                                  color: Colors.brown),
                                            ),
                                        ],
                                      ),
                                    )),
                              ),
                            );
                          },
                        ),
                      )
                    : Center(child: Text('No Records Found'.tr));
          },
        ),
      ),
    );
  }
}
