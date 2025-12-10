import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Order/Controller/list_subproject_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

import '../../Others/common.dart';

late SubProjectListController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class ListSubProject extends StatefulWidget {
  const ListSubProject({super.key});

  @override
  State<ListSubProject> createState() => _ListSubProjectState();
}

class _ListSubProjectState extends State<ListSubProject> {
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

  @override
  void initState() {
    _controller = Get.put(SubProjectListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<SubProjectListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  getFAB() {
    // if (checkRightWithVisibility('Lead', 'LEAD_BASIC', 'ADD') ||
    //     checkRightWithVisibility('Lead', 'LEAD_LISTING', 'ADD')) {
    //   return FloatingActionButton(
    //     onPressed: () async {
    //       await _controller.createNew();
    //     },
    //     child: const Icon(Icons.add),
    //   );
    // }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Scaffold(
        appBar: commonAppBar(
          'Sub Project'.tr,
        ),
        body: Obx(
          () => _controller.subProjectList.isNotEmpty
              ? RefreshIndicator(
                  onRefresh: () async {
                    await _controller.search();
                  },
                  child: ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    controller: scrollController,
                    scrollDirection: Axis.vertical,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _controller.subProjectList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return (lazyLoadOn &&
                              index == _controller.subProjectList.length)
                          ? Center(
                              child: Container(
                              margin: const EdgeInsets.all(10),
                              child: const CircularProgressIndicator.adaptive(),
                            ))
                          : _createEachItem(_controller.subProjectList[index]);
                    },
                  ),
                )
              : Center(child: Text('No Records Found'.tr)),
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
                icon: const Icon(FontAwesome.buffer_brand),
                color: Colors.white,
              ),
              IconButton(
                onPressed: () {
                  _controller.openSearchBottomCard();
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
    );
  }
}

Widget _createEachItem(SubProjectList item) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 5),
    child: Card(
      shape: stCardShape,
      elevation: 10,
      color: Colors.white,
      child: Container(
        margin: const EdgeInsets.all(15),
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            _controller.onListItemTap(item.Id);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonOrderNoAndDateWidget(
                orderNo: '${item.OrderNumber}',
                orderDate: item.OrderDate,
              ),
              IconWithText(
                '',
                boldText: item.BusinessName,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: IconWithText(
                      item.ContactName ?? '',
                      icon: FontAwesome.user_large_solid,
                      iconSize: 13,
                      showOverflow: true,
                      style: TextStyle(
                        fontSize:
                            IsNullOrEmpty(item.ContactName) ? header1 : header2,
                        color: Colors.black,
                        fontWeight: IsNullOrEmpty(item.ContactName)
                            ? FontWeight.w500
                            : null,
                      ),
                    ),
                  ),
                  IconWithText(
                    item.ContactNumber,
                    padding: const EdgeInsets.only(bottom: 5.0),
                    customSpace: '  ',
                    icon: FontAwesome.phone_solid,
                  ),
                ],
              ),
              CommonAddressWidget(
                fullAddress: item.FullAddress ?? '',
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: IconWithText(
                      item.SubCategory,
                      padding: const EdgeInsets.only(bottom: 5.0),
                      customSpace: '  ',
                      icon: FontAwesome.cubes_solid,
                    ),
                  ),
                  StatusWidget(
                    item.StatusName,
                    colorCode: item.ColorCode,
                    alignment: Alignment.centerRight,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
