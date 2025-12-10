import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/DPR/Controller/list_dpr_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../Others/app_routes.dart';

late DRPListController _controller;
late ScrollController scrollController;
final TextEditingController quickSearch = TextEditingController();

class DPRList_View extends StatefulWidget {
  const DPRList_View({super.key});

  @override
  State<DPRList_View> createState() => _DPRList_ViewState();
}

class _DPRList_ViewState extends State<DPRList_View> {
  var lazyLoadOn = false;

  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 20) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  void initState() {
    _controller = Get.put(DRPListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<DRPListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  getFAB() {
    if (hasRights('DPR_DETAILS', 'EDIT') || hasRole('Administrator')) {
      return FloatingActionButton(
        onPressed: () async {
          await Get.toNamed(Routes.Edit_DPR);
          await _controller.search();
        },
        child: const Icon(Icons.add),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Scaffold(
        appBar: commonAppBar(
          'DPR'.tr,
          bottom: const SearchWidget(),
        ),
        body: Obx(
          () {
            if (_controller.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              );
            } else {
              return _controller.listOfDPR.isEmpty
                  ? Center(
                      child: Text('No Records Found'.tr),
                    )
                  : Container(
                      margin: const EdgeInsets.all(5),
                      child: SingleChildScrollView(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        physics: const BouncingScrollPhysics(),
                        controller: scrollController,
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          // controller: scrollController,
                          itemCount: _controller.listOfDPR.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            var item = _controller.listOfDPR[index];

                            String statusName = '';
                            String statusColor = 'black';
                            if (item.CheckInDate == null &&
                                item.CheckOutDate == null) {
                              statusName = 'Pending';
                              statusColor = '#f39c12';
                            } else if (item.CheckInDate != null &&
                                item.CheckOutDate == null) {
                              statusName = 'In Progress';
                              statusColor = '#795548';
                            } else if (item.CheckOutDate != null) {
                              statusName = 'Completed';
                              statusColor = '#4CAF50';
                            }
                            return GestureDetector(
                              onTap: () {
                                _controller.onListItemTap(item.Id);
                              },
                              child: Card(
                                // margin: const EdgeInsets.all(10),
                                elevation: 5,
                                shape: stCardShape,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(13),
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        left: BorderSide(
                                          color: GetStatusColor(statusName) ??
                                              Colors.black,
                                          width: 3.0,
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        CommonOrderNoAndDateWidget(
                                          orderNo: item.FilledBy,
                                          orderDateString: item.DateTimeString,
                                          orderNoIcon:
                                              FontAwesome.user_large_solid,
                                        ),
                                        IconWithText(
                                          ' ${item.ProjectTitle}',
                                          icon: FontAwesome.solar_panel_solid,
                                          visible: item.ProjectTitle.hasValue,
                                          style: const TextStyle(
                                              color: Colors.black),
                                        ),
                                        IconWithText(
                                            item.orderNoForMobile ?? '',
                                            visible: !IsNullOrEmpty(
                                                item.orderNoForMobile),
                                            maxLine: 2,
                                            style: stHeader1),
                                        IconWithText(
                                          item.Comments ?? '',
                                          visible:
                                              !IsNullOrEmpty(item.Comments),
                                          icon: FontAwesome.comment_dots,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            if (item.CheckInDate != null)
                                              if (item.CheckInDate != null)
                                                IconWithText(
                                                  GetDateInFormat(
                                                      item.CheckInDate,
                                                      showDateTime: true),
                                                  icon: FontAwesome
                                                      .arrow_right_to_bracket_solid,
                                                ),
                                            Flexible(
                                              child: StatusWidget(
                                                statusName,
                                                colorCode: statusColor,
                                                alignment:
                                                    Alignment.centerRight,
                                              ),
                                            ),
                                          ],
                                        ),
                                        CommonAddressWidget(
                                            fullAddress:
                                                item.CheckInLocation ?? ''),
                                        if (item.CheckOutDate != null)
                                          IconWithText(
                                            GetDateInFormat(item.CheckOutDate,
                                                showDateTime: true),
                                            icon: FontAwesome
                                                .arrow_right_from_bracket_solid,
                                          ),
                                        CommonAddressWidget(
                                            fullAddress:
                                                item.CheckOutLocation ?? ''),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
            }
          },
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
                  openSearchBottomCard();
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

RxBool isLoading = false.obs;
openSearchBottomCard() {
  return Get.bottomSheet(
    Obx(() {
      return Card(
        color: Colors.white,
        child: Container(
          padding: const EdgeInsets.all(5),
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      isLoading.value = true;
                      Get.back();
                      quickSearch.text = '';
                      await _controller.clearSearch();

                      isLoading.value = false;
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () async {
                      isLoading.value = true;
                      Get.back();
                      await _controller.search();
                      isLoading.value = false;
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    CommonDateTimePicker(
                      time: false,
                      label: 'From Date',
                      value: _controller.searchDPR.value.FromDate,
                      onChanged: (DateTime? date) {
                        _controller.searchDPR.value.FromDate = date;
                      },
                    ),
                    CommonDateTimePicker(
                      time: false,
                      label: 'To Date',
                      value: _controller.searchDPR.value.ToDate,
                      onChanged: (DateTime? date) {
                        _controller.searchDPR.value.ToDate = date;
                      },
                    ),
                    CommonDropDown(
                      label: 'Filled By',
                      value: _controller.searchDPR.value.FilledBy,
                      dropDownElements: _controller.searchUserList,
                      onChanged: (dynamic data) {
                        _controller.searchDPR.value.FilledBy = data.Id ?? '';
                      },
                    ),
                    CommonDropDown(
                      label: 'Projects/CO/Lead',
                      value: _controller.searchDPR.value.OrderId,
                      dropDownElements: _controller.searchProjectList,
                      onChanged: (dynamic data) {
                        _controller.searchDPR.value.OrderId = data.Id ?? '';
                      },
                    ),
                  ],
                ),
              ),
            ),
          ]),
        ),
      );
    }),
  );
}

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.blue,
              width: 2.0,
            ),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        height: kToolbarHeight,
        child: TextFormField(
          controller: quickSearch,
          textAlignVertical: TextAlignVertical.bottom,
          maxLines: 1,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            // filled: true,
            hintText: 'Search Name,Order#',
            prefixIcon: Icon(
              FontAwesome.magnifying_glass_solid,
              color: Colors.grey[500],
            ),
            suffixIcon: (quickSearch.text.isEmpty)
                ? null
                : IconButton(
                    onPressed: () {
                      quickSearch.text = '';
                      _controller.searchDPR.value.CommonSearch = '';
                      _controller.search();
                    },
                    icon: Icon(
                      FontAwesome.xmark_solid,
                      color: Colors.grey[500],
                    ),
                  ),
          ),
          onChanged: (textValue) {
            setState(() {
              _controller.searchDPR.value.CommonSearch = textValue;
              const duration = Duration(milliseconds: 800);
              searchOnStoppedTyping.cancel();
              searchOnStoppedTyping = Timer(duration, () {
                if (textValue.length >= 3) {
                  _controller.search();
                } else if (textValue.isEmpty) {
                  _controller.search();
                }
              });
            });
          },
        ),
      ),
    );
  }
}
