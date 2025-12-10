import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Complaints/Controller/list_complaint_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

late ComplaintListController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;
TextStyle textSmallSize = const TextStyle(fontSize: 12.0, color: Colors.black);

class ComplaintListView extends StatefulWidget {
  const ComplaintListView({super.key});

  @override
  State<ComplaintListView> createState() => _ComplaintListViewState();
}

class _ComplaintListViewState extends State<ComplaintListView> {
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
    _controller = Get.put(ComplaintListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ComplaintListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  final TextEditingController quickSearch = TextEditingController();

  @override
  Widget build(BuildContext context) {
    const tabList = [
      Tab(
        text: 'All',
      ),
      Tab(
        text: 'New',
      ),
      Tab(
        text: 'Assigned',
      ),
      Tab(
        text: 'In Progress',
      ),
      Tab(
        text: 'Resolved',
      ),
      Tab(
        text: 'Rejected',
      ),
      Tab(
        text: 'Could Not Resolved',
      ),
      Tab(
        text: 'Cancelled',
      ),
    ];
    return LoadingModel(
      bottom: false,
      child: DefaultTabController(
        initialIndex: 1,
        length: tabList.length,
        child: Scaffold(
          appBar: commonAppBar(
            'Complaints'.tr,
            bottom: TabBar(
              labelColor: Colors.black,
              indicator: const UnderlineTabIndicator(
                  borderSide: BorderSide(width: 5.0),
                  insets: EdgeInsets.symmetric(horizontal: 16.0)),
              isScrollable: true,
              physics: const ScrollPhysics(),
              onTap: (index) => _controller.onComplaintTabChange(index),
              tabs: tabList,
            ),
          ),
          floatingActionButton: getFAB(),
          extendBody: true,
          resizeToAvoidBottomInset: false,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.miniCenterDocked,
          bottomNavigationBar: const BottomNavigationBar(),
          body: TabBarView(
              physics: const NeverScrollableScrollPhysics(),
              children: tabList.map((e) => const ComplaintList()).toList()),
        ),
      ),
    );
  }
}

class BottomNavigationBar extends StatelessWidget {
  const BottomNavigationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      // notchMargin: 5,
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
    );
  }
}

getFAB() {
  if ((hasRights('COMPAINT_BASIC', 'ADD') || hasRole('Administrator'))) {
    return FloatingActionButton(
      onPressed: () async {
        _controller.onListItemTap('');
      },
      child: const Icon(Icons.add),
    );
  } else {
    return const SizedBox.shrink();
  }
}

class ComplaintList extends StatelessWidget {
  const ComplaintList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.showLoading.value) {
        return const SizedBox.shrink();
      } else {
        if (_controller.supportTicketList.isEmpty) {
          return Center(child: Text('No Records Found'.tr));
        } else {
          return Scrollbar(
            controller: scrollController,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              controller: scrollController,
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              itemCount: _controller.supportTicketList.length,
              itemBuilder: (BuildContext context, int index) {
                var item = _controller.supportTicketList[index];

                return GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () => _controller.onListItemTap(item.Id),
                  child: ItemBuilder(item: item),
                );
              },
            ),
          );
        }
      }
    });
  }
}

class ItemBuilder extends StatelessWidget {
  const ItemBuilder({super.key, required this.item});

  final SupportTicketList item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonOrderNoAndDateWidget(
              orderNo: '${item.TicketPrefix ?? ''}${item.TicketNo ?? ""} ',
              orderDate: item.ServiceDate,
            ),
            IconWithText(
              item.CompanyName ?? '',
              visible: item.CompanyName.hasValue,
              style: stHeader1,
            ),
            CommonAddressWidget(fullAddress: item.FullAddress ?? ''),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: IconWithText(
                    item.ProductLineName ?? '',
                    visible: item.ProductLineName.hasValue,
                    customSpace: '  ',
                    style: textSmallSize,
                    icon: FontAwesome.cubes_solid,
                  ),
                ),
                StatusWidget(
                  item.TicketStatusName,
                  colorCode: item.ColorCode,
                )
              ],
            ),
            IconWithText(
              item.AssignUser ?? '',
              customSpace: ' ',
              visible: item.AssignUser.hasValue,
              icon: FontAwesome.user_large_solid,
              iconSize: 15.0,
              style: textSmallSize,
              padding: stPaddingZero,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: IconWithText(
                    item.ProductCategoryName ?? '',
                    padding: EdgeInsets.zero,
                    visible: item.ProductCategoryName.hasValue,
                    style: textSmallSize,
                    icon: FontAwesome.square_check,
                  ),
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  child: Container(
                    color: (_controller.statusForCloseComplaint.hasValue &&
                            (_controller.statusForCloseComplaint ?? '')
                                .contains(item.TicketStatusName ?? ''))
                        ? Colors.green
                        : Colors.yellow,
                    padding: const EdgeInsets.all(5),
                    child: Text(
                      '${item.DaysBetween ?? '0'} Days',
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                )
              ],
            ),
            IconWithText(
              item.TicketCategoryName ?? '',
              visible: item.TicketCategoryName.hasValue,
              icon: FontAwesome.gear_solid,
            ),
            IconWithText(
              'Created by ${item.CreatedUser ?? ''} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
              visible: item.CreatedUser.hasValue || item.CreatedDate != null,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              icon: FontAwesome.pen_solid,
              iconSize: 12.0,
              iconColor: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
