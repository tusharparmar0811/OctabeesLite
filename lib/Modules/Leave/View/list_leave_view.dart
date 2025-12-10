import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../Others/app_routes.dart';
import '../../Others/common.dart';
import '../Controller/list_leave_controller.dart';

late LeaveListingController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class ViewLeaveList extends StatefulWidget {
  const ViewLeaveList({super.key});

  @override
  State<ViewLeaveList> createState() => _ViewLeadListState();
}

class _ViewLeadListState extends State<ViewLeaveList> {
  @override
  void initState() {
    _controller = Get.put(LeaveListingController());
    scrollController = ScrollController()..addListener(_scrollListener);

    super.initState();
  }

  @override
  void dispose() {
    Get.delete<LeaveListingController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 10) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        // await Future.delayed(Duration(seconds: 5));
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  getFAB() {
    if (hasRights('HR_LEAVES_BASIC', 'EDIT') || hasRole('Administrator')) {
      return FloatingActionButton(
        onPressed: () async {
          await _controller.createNew();
        },
        child: const Icon(Icons.add),
      );
    }
  }

  List<Widget> tabsNameList = [
    Tab(
      text: 'Balance'.tr,
    ),
    Tab(
      text: 'All'.tr,
    ),
    Tab(
      text: 'Pending'.tr,
    ),
    Tab(
      text: 'Approved'.tr,
    ),
    Tab(
      text: 'Rejected'.tr,
    ),
    Tab(
      text: 'Cancelled '.tr,
    ),
  ];
  List<Widget> tabsList = [
    const LeaveBalance(),
    const LeaveTabList(),
    const LeaveTabList(),
    const LeaveTabList(),
    const LeaveTabList(),
    const LeaveTabList(),
  ];

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: DefaultTabController(
        initialIndex: 0,
        length: tabsNameList.length,
        child: Scaffold(
          appBar: commonAppBar(
            'Leaves'.tr,
            bottom: Column(
              children: [
                TabBar(
                    labelColor: Colors.black,
                    indicator: const UnderlineTabIndicator(
                        borderSide: BorderSide(width: 5.0),
                        insets: EdgeInsets.symmetric(horizontal: 16.0)),
                    isScrollable: true,
                    physics: const ScrollPhysics(),
                    onTap: (index) => _controller.onTabChange(index),
                    tabs: tabsNameList),
              ],
            ),
          ),
          body: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            children: tabsList,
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
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(Icons.home),
                    color: Colors.white,
                  ),
                  Container(
                    child: (_controller.currnetTabIndex.value == 0)
                        ? const SizedBox.shrink()
                        : IconButton(
                            onPressed: () {
                              _controller.openSearchBottomCard();
                            },
                            icon: const Icon(
                              FontAwesome.magnifying_glass_solid,
                              size: 20,
                            ),
                            color: Colors.white,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LeaveTabList extends StatefulWidget {
  const LeaveTabList({super.key});

  @override
  State<LeaveTabList> createState() => _LeaveTabListState();
}

class _LeaveTabListState extends State<LeaveTabList> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.all(5.0),
        child: _controller.leavesList.isNotEmpty
            ? RefreshIndicator(
                onRefresh: () async {
                  await _controller.search();
                },
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(),
                  controller: scrollController,
                  child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _controller.leavesList.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var item = _controller.leavesList[index];
                        return (lazyLoadOn &&
                                index == _controller.leavesList.length)
                            ? Center(
                                child: Container(
                                margin: const EdgeInsets.all(10),
                                child:
                                    const CircularProgressIndicator.adaptive(),
                              ))
                            : GestureDetector(
                                onTap: () async {
                                  var map = {
                                    'Id': item.Id,
                                    'ShowCancelButton': item.StatusName !=
                                            'Cancelled' &&
                                        (item.StatusName == 'Approved' ||
                                            item.StatusName == 'Pending') &&
                                        (item.IsAuthorized == true ||
                                            item.IsCancelLeave == true ||
                                            (!IsNullOrEmpty(item.UserId) ||
                                                ((item.UserId ?? '')
                                                        .toLowerCase() ==
                                                    KUserId.toLowerCase()) ||
                                                hasRole('Administrator'))),
                                    'StatusName': item.StatusName
                                  };

                                  await Get.toNamed(Routes.Edit_Leave,
                                      arguments: map);

                                  await _controller.search();
                                },
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: Card(
                                    shape: stCardShape,
                                    elevation: 10,
                                    color: Colors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            CommonOrderNoAndDateWidget(
                                              orderNo:
                                                  '${item.FullName?.split(' ')[0]}',
                                              orderDateString: item.CreatedDate,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: IconWithText(
                                                    '${(item.FullName ?? '').split(' ')[1]} ${(item.FullName ?? '').split(' ')[2]}',
                                                    icon: FontAwesome
                                                        .user_large_solid,
                                                    iconSize: header3,
                                                    style: const TextStyle(
                                                      color: Colors.blue,
                                                      fontSize: header2,
                                                    ),
                                                  ),
                                                ),
                                                // IconWithText(
                                                //   item.CreatedDate,
                                                //   icon: FontAwesome
                                                //       .calendar_days,
                                                // ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Visibility(
                                                  visible: !IsNullOrEmpty(
                                                      item.Department),
                                                  child: IconWithText(
                                                    '${item.Department}',
                                                    showOverflow: true,
                                                    icon: FontAwesome.bookmark,
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Visibility(
                                                    visible: !IsNullOrEmpty(
                                                        item.Designation),
                                                    child: IconWithText(
                                                      '${item.Designation}',
                                                      icon: FontAwesome.eye,
                                                      showOverflow: false,
                                                      style: const TextStyle(
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // StatusWidget(
                                                //   item.StatusName,
                                                //   alignment: Alignment.centerRight,
                                                // ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Text(
                                                      'Period: ',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    Text(
                                                      '${item.LeavePeriod}',
                                                    )
                                                  ],
                                                ),
                                                Text(
                                                    '${item.ActualLeaves ?? ''} Days',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Text(
                                                      'Type: ',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    Text(
                                                      '${item.LeaveTypeName}',
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                10)),
                                                    child: Container(
                                                      color: GetStatusColor(
                                                          item.StatusName),
                                                      padding: const EdgeInsets
                                                          .fromLTRB(5, 3, 5, 4),
                                                      child: Text(
                                                        item.StatusName ?? '',
                                                        style: const TextStyle(
                                                          // color: isWhite ? Colors.black : Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            OverflowBar(
                                              alignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                IconWithText(
                                                  GetDateInFormat(
                                                      item.FromDate),
                                                  boldText: 'From: ',
                                                ),
                                                IconWithText(
                                                  GetDateInFormat(item.ToDate),
                                                  boldText: ' To: ',
                                                ),
                                              ],
                                            ),
                                          ]),
                                    ),
                                  ),
                                ),
                              );
                      }),
                ),
              )
            : Center(
                child: Text('No Records Found'.tr),
              ),
      );
    });
  }
}

class LeaveBalance extends StatelessWidget {
  const LeaveBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.leaveBalanceList.isEmpty) {
        return Container(
          alignment: Alignment.center,
          child: const Text('No Leave Balance Available'),
        );
      } else {
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 16 / 7,
          ),
          itemBuilder: (BuildContext ctx, index) {
            var item = _controller.leaveBalanceList[index];
            double balance = double.tryParse(item.Value ?? '') ?? 0;
            return TopBannerCard(
              label: item.Name ?? '',
              value: item.Value ?? '',
              backgroundColor: balance < 1
                  ? Colors.red
                  : balance % 2 == 1
                      ? Colors.green
                      : Colors.blue,
            );
          },
          itemCount: _controller.leaveBalanceList.length,
        );
      }
    });
  }
}
