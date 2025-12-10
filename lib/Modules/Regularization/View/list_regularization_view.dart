import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Regularization/Controller/list_regularization_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../Others/app_routes.dart';

late RegularizationListController _controller;
late ScrollController scrollController;
final TextEditingController quickSearch = TextEditingController();

class RegularizationList_View extends StatefulWidget {
  const RegularizationList_View({super.key});

  @override
  State<RegularizationList_View> createState() =>
      _RegularizationList_ViewState();
}

class _RegularizationList_ViewState extends State<RegularizationList_View> {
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
    _controller = Get.put(RegularizationListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<RegularizationListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  getFAB() {
    if (hasRights('HR_REGULARIZATION_BASIC', 'EDIT') ||
        hasRole('Administrator')) {
      return FloatingActionButton(
        onPressed: () async {
          await Get.toNamed(Routes.EditRegularization);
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
          'Regularization'.tr,
          bottom: const SearchWidget(),
        ),
        body: Obx(
          () {
            if (_controller.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              );
            } else {
              return _controller.listOfRegularization.isEmpty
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
                          itemCount: _controller.listOfRegularization.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            var item = _controller.listOfRegularization[index];

                            String statusName = item.StatusName ?? '';
                            String statusColor = 'black';
                            if (statusName == 'Approved') {
                              statusColor = '#3c8dbc';
                              if (item.LeaveApprovedBy != null) {
                                statusName += 'By ${item.LeaveApprovedBy}';
                                if (item.UpdatedDate != null) {
                                  statusName += ' on ${item.UpdatedDate}';
                                }
                              }
                            } else if (statusName == 'Pending') {
                              if (item.IsOnLeave == 'FALSE') {
                                statusColor = '#f39c12';
                              } else {
                                statusName = 'OnLeave';
                                statusColor = '#008000';
                              }
                            } else if (statusName == 'Rejected') {
                              statusColor = '#dd4b39';
                              if (item.LeaveApprovedBy != null) {
                                statusName += 'By ${item.LeaveApprovedBy}';
                                if (item.UpdatedDate != null) {
                                  statusName += ' on ${item.UpdatedDate}';
                                }
                              }
                            } else if (statusName == 'Cancelled') {
                              statusColor = '#dd4b39';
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
                                          orderNo: item.FullName,
                                          orderDateString: item.CreatedDate,
                                          orderNoIcon:
                                              FontAwesome.user_large_solid,
                                        ),
                                        IconWithText(
                                            !IsNullOrEmpty(item.Designation) &&
                                                    !IsNullOrEmpty(
                                                        item.Department)
                                                ? '${item.Designation}-${item.Department}'
                                                : !IsNullOrEmpty(
                                                        item.Designation)
                                                    ? item.Designation
                                                    : !IsNullOrEmpty(
                                                            item.Department)
                                                        ? item.Department
                                                        : '',
                                            visible: !IsNullOrEmpty(
                                                item.Designation),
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
                                            if (item.Date != null)
                                              if (item.Date != null)
                                                IconWithText(
                                                  GetDateInFormat(item.Date,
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
                      value: _controller.searchRegularization.value.FromDate,
                      onChanged: (DateTime? date) {
                        _controller.searchRegularization.value.FromDate = date;
                      },
                    ),
                    CommonDateTimePicker(
                      time: false,
                      label: 'To Date',
                      value: _controller.searchRegularization.value.ToDate,
                      onChanged: (DateTime? date) {
                        _controller.searchRegularization.value.ToDate = date;
                      },
                    ),
                    CommonDropDown(
                      label: 'Employee Name',
                      value: _controller.userId.value,
                      dropDownElements: _controller.searchUserList,
                      onChanged: (dynamic data) {
                        _controller.searchRegularization.value.EmployeeName =
                            data.Name ?? '';
                        _controller.userId.value = data.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Designation',
                      value: _controller.designationId.value,
                      dropDownElements: _controller.designationCategoryDropDown,
                      onChanged: (dynamic data) {
                        _controller.searchRegularization.value.Designation =
                            data.Id ?? '';
                        _controller.designationId.value = data.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Department',
                      value: _controller.departmentId.value,
                      dropDownElements: _controller.departmentCategoryDropDown,
                      onChanged: (dynamic data) {
                        _controller.searchRegularization.value.Department =
                            data.Id ?? '';
                        _controller.departmentId.value = data.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Leave Status',
                      value: _controller.leaveStatusId.value,
                      dropDownElements: _controller.leaveStatusCategoryDropDown,
                      onChanged: (dynamic data) {
                        _controller.searchRegularization.value.SearchStatus =
                            data.Id ?? '';
                        _controller.leaveStatusId.value = data.Id;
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
            hintText: 'Search',
            prefixIcon: Icon(
              FontAwesome.magnifying_glass_solid,
              color: Colors.grey[500],
            ),
            suffixIcon: (quickSearch.text.isEmpty)
                ? null
                : IconButton(
                    onPressed: () {
                      quickSearch.text = '';
                      _controller.searchRegularization.value.CommonSearch = '';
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
              _controller.searchRegularization.value.CommonSearch = textValue;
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
