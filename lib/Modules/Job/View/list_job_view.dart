import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

import '../../../all_models.dart';
import '../../Others/app_routes.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';
import '../Controller/list_job_controller.dart';

late JobListController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class JobListView extends StatefulWidget {
  const JobListView({super.key});

  @override
  State<JobListView> createState() => _JobListViewState();
}

class _JobListViewState extends State<JobListView> {
  double tabHeight = 30;
  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 30) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        // await Future.delayed(Duration(seconds: 5));
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  void initState() {
    _controller = Get.put(JobListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    KIsLoading.value = false;
    Get.delete<JobListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: DefaultTabController(
        initialIndex: 1,
        length: 6,
        child: Scaffold(
          appBar: commonAppBar(
            'Task'.tr,
            height: 20,
            bottom: TabBar(
              labelColor: Colors.black,
              indicatorSize: TabBarIndicatorSize.tab,
              // indicator: const UnderlineTabIndicator(
              //     borderSide: BorderSide(width: 5.0),
              //     insets: EdgeInsets.symmetric(horizontal: 16.0)),
              isScrollable: true,
              physics: const AlwaysScrollableScrollPhysics(),
              onTap: (index) => _controller.onTaskTabChange(index),
              tabs: [
                Tab(
                  text: 'All'.tr,
                  height: tabHeight,
                ),
                Tab(
                  text: "Today's".tr,
                  height: tabHeight,
                ),
                Tab(
                  text: 'Upcoming'.tr,
                  height: tabHeight,
                ),
                Tab(
                  text: 'Completed'.tr,
                  height: tabHeight,
                ),
                Tab(
                  text: 'Pending'.tr,
                  height: tabHeight,
                ),
                Tab(
                  text: 'Rescheduled'.tr,
                  height: tabHeight,
                ),
              ],
            ),
          ),
          body: const TabBarView(
            physics: NeverScrollableScrollPhysics(),
            children: [
              JobListing(),
              JobListing(),
              JobListing(),
              JobListing(),
              JobListing(),
              JobListing(),
            ],
          ),
          floatingActionButton: getFAB(),
          extendBody: true,
          resizeToAvoidBottomInset: false,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.miniCenterDocked,
          bottomNavigationBar: BottomAppBar(
            notchMargin: 5,
            shape: const CircularNotchedRectangle(),
            color: Colors.blue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(Icons.home),
                  color: Colors.white,
                ),
                IconButton(
                  onPressed: () {
                    _controller.openSearchBottomCard(context);
                  },
                  icon: const Icon(
                    FontAwesome.magnifying_glass_solid,
                    size: 20,
                  ),
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

getFAB() {
  return GetBuilder<JobListController>(builder: (controller) {
    if (hasRights('JOB_DETAILS', 'ADD') ||
        hasRole('Administrator') ||
        kContractorId != '') {
      return FloatingActionButton(
        onPressed: () async {
          kOrderType = 'Task';
          await Get.toNamed(Routes.CREATE_TASK);
          KBasicInfoId.value = '';
          await controller.search();
        },
        // mini: true,
        child: const Icon(Icons.add),
      );
    } else {
      return Container();
    }
  });
}

class JobListing extends StatefulWidget {
  const JobListing({
    super.key,
  });

  @override
  State<JobListing> createState() => _JobListingState();
}

class _JobListingState extends State<JobListing> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (_controller.showLoading.value) {
          return Container();
        } else {
          if (_controller.jobList.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.all(5),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                controller: scrollController,
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemCount: _controller.jobList.length,
                itemBuilder: (BuildContext context, int index) {
                  var item = _controller.jobList[index];
                  DateTime? d1 = item.JobDate;
                  DateTime? d2 = DateTime.now();
                  DateTime? d3 = item.EndDate;
                  String? overdue;
                  if (d2.isAfter(d1!) && item.StatusName == 'Pending') {
                    overdue = 'Overdue';
                  } else if (d3 != null &&
                      d2.isAfter(d3) &&
                      item.StatusName != 'Completed' &&
                      item.StatusName != 'Rescheduled') {
                    overdue = 'Overdue';
                  }
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => _controller.onListItemTap(item.Id),
                    child: ListItemMaker(item: item, overdue: overdue),
                  );
                },
              ),
            );
          } else {
            return Center(
              child: Text('No Records Found'.tr),
            );
          }
        }
      },
    );
  }
}

class ListItemMaker extends StatelessWidget {
  const ListItemMaker({
    super.key,
    required this.item,
    required this.overdue,
  });

  final JobList item;
  final String? overdue;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                color: GetStatusColor(item.StatusName) ?? Colors.black,
                width: 3.0,
              ),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconWithText(
                      GetDateInFormat(item.JobDate, showDateTime: true),
                      icon: Icons.calendar_month,
                    ),
                    Flexible(
                      child: IconWithText(
                        overdue,
                        style: const TextStyle(
                            color: Colors.amber, fontSize: 12.0),
                      ),
                    ),
                    IconWithText(
                      item.StatusName,
                      style: TextStyle(
                        color: GetStatusColor(item.StatusName),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: IconWithText(
                          item.AssignTo,
                          visible: !IsNullOrEmpty(item.AssignTo),
                          icon: FontAwesome.user_large_solid,
                          iconSize: 13,
                          style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconWithText(
                        item.OrderPrefix,
                        customSpace: ' ',
                        padding: EdgeInsets.zero,
                        icon: FontAwesome.hashtag_solid,
                        iconColor: Colors.grey,
                        iconSize: 12,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12.0),
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: !IsNullOrEmpty(item.Task),
                  child: IconWithText(
                    item.Task,
                    padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                    showOverflow: true,
                    icon: FontAwesome.star,                  
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
                Visibility(
                  visible: !IsNullOrEmpty(item.TaskCategory),
                  child: Container(
                    decoration: const BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    margin: const EdgeInsets.only(left: 2.0, bottom: 5),
                    padding: const EdgeInsets.all(3),
                    child: IconWithText(
                      item.TaskCategory,
                      padding: const EdgeInsets.all(1),
                      // visible: !IsNullOrEmpty(
                      //     item.TaskCategory),
                      icon: FontAwesome.clipboard_list_solid,

                      iconColor: Colors.white,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Visibility(
                  visible: !IsNullOrEmpty(item.TaskPriority),
                  child: Container(
                    decoration: const BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    margin: const EdgeInsets.only(left: 2.0, bottom: 5),
                    padding: const EdgeInsets.all(3),
                    child: IconWithText(
                      item.TaskPriority,
                      padding: const EdgeInsets.all(1),
                      icon: FontAwesome.turn_up_solid,
                      iconColor: Colors.white,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                IconWithText(item.CompanyName,
                    visible: !IsNullOrEmpty(item.CompanyName),
                    padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                    icon: FontAwesome.building,
                    showOverflow: true,
                    maxLine: 2,
                    style: const TextStyle(fontSize: 18, color: Colors.blue)),
                IconWithText(item.CustomerName,
                    visible: IsNullOrEmpty(item.CompanyName) &&
                        !IsNullOrEmpty(item.CustomerName),
                    padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                    icon: FontAwesome.building,
                    showOverflow: true,
                    maxLine: 2,
                    style: const TextStyle(fontSize: 15, color: Colors.black)),
                IconWithText(
                  item.CustomerAddress,
                  visible: !IsNullOrEmpty(item.CustomerAddress),
                  padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                  icon: Icons.pin_drop,
                  iconSize: 18,
                  showOverflow: true,
                  maxLine: 2,
                  customSpace: '',
                ),
                IconWithText(
                  '${item.CreatedBy ?? ''} on ${GetDateInFormat(item.CreatedDate1, showDateTime: true)}',
                  padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                  style: const TextStyle(color: Colors.grey, fontSize: 12.0),
                  icon: FontAwesome.pen_solid,
                  iconSize: 10.0,
                  iconColor: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
