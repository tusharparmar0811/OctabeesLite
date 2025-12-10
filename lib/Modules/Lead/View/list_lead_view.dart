import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/View/change_status.dart';
import 'package:octabees/Modules/CommonModules/View/send_letter_view.dart';
import 'package:octabees/Modules/Lead/Controller/list_lead_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';

late LeadListingController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class ViewLeadList extends StatefulWidget {
  const ViewLeadList({super.key});

  @override
  State<ViewLeadList> createState() => _ViewLeadListState();
}

class _ViewLeadListState extends State<ViewLeadList> {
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
    kOrderType = 'Lead';
    _controller = Get.put(LeadListingController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<LeadListingController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  getFAB() {
    if (checkRightWithVisibility('Lead', 'LEAD_BASIC', 'ADD') ||
        checkRightWithVisibility('Lead', 'LEAD_LISTING', 'ADD')) {
      return SpeedDial(
        animatedIcon: AnimatedIcons.menu_close,
        curve: Curves.easeInCubic,
        children: [
          SpeedDialChild(
              label: 'Card Scanner',
              child: const Icon(Icons.document_scanner_outlined),
              onTap: () async {
                await _controller.scanCard();
              }),
          SpeedDialChild(
              label: 'Add New',
              child: const Icon(Icons.add),
              onTap: () async {
                await _controller.createNew();
              }),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Scaffold(
        appBar: commonAppBar(
          'Leads'.tr,
          bottom: PreferredSize(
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
              child: const SearchWidget(),
            ),
          ),
        ),
        body: Obx(
          () => _controller.isLoading.value
              ? const Center(
                  // child: CircularProgressIndicator(color: Colors.orange),
                  )
              : _controller.leadList.isNotEmpty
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
                        itemCount: _controller.leadList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          return (lazyLoadOn &&
                                  index == _controller.leadList.length)
                              ? Center(
                                  child: Container(
                                  margin: const EdgeInsets.all(10),
                                  child: const CircularProgressIndicator
                                      .adaptive(),
                                ))
                              : CreateLeadItem(
                                  item: _controller.leadList[index]);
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
                icon: const Icon(Icons.home),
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

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
      return TextFormField(
        controller: _controller.quickSearch,
        textAlignVertical: TextAlignVertical.bottom,
        maxLines: 1,
        style: const TextStyle(fontSize: 16, color: Colors.black),
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          // filled: true,
          hintText: 'Lead#, Name/Number'.tr,
          prefixIcon: Icon(
            FontAwesome.magnifying_glass_solid,
            color: Colors.grey[500],
          ),
          suffixIcon: (!_controller.clearQuickSearch.value)
              ? null
              : IconButton(
                  onPressed: () {
                    _controller.quickSearch.text = '';
                    _controller.clearQuickSearch.value = false;
                    _controller.leadSearch.value.QuickSearch = '';
                    _controller.search();
                  },
                  icon: Icon(
                    FontAwesome.xmark_solid,
                    color: Colors.grey[500],
                  ),
                ),
        ),
        onChanged: (textValue) {
          _controller.leadSearch.value.QuickSearch = textValue;
          const duration = Duration(milliseconds: 800);
          searchOnStoppedTyping.cancel();
          searchOnStoppedTyping = Timer(duration, () {
            if (textValue.length >= 3) {
              _controller.search();
              _controller.clearQuickSearch.value = true;
            }
            if (textValue.isEmpty) {
              _controller.search();
              _controller.clearQuickSearch.value = false;
            }
          });
        },
      );
    });
  }
}

class CreateLeadItem extends StatelessWidget {
  const CreateLeadItem({super.key, required this.item});
  final LeadList item;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          Card(
            shape: stCardShape,
            elevation: 10,
            color: Colors.white,
            child: Container(
              margin: const EdgeInsets.all(15),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onLongPress: () async => await onListStatusClick(item),
                onTap: () => _controller.onListItemTap(item.Id),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonOrderNoAndDateWidget(
                      orderNo: '${item.LeadPrefix}${item.LeadNo}',
                      orderDate: item.LeadDate,
                    ),
                    if (!IsNullOrEmpty(item.CompanyName))
                      IconWithText(
                        item.CompanyName ?? '',
                        padding: const EdgeInsets.only(bottom: 5.0),
                        style: stHeader1,
                      ),
                      
                  IconWithText(
                    ' ${item.ProjectTitle}',
                    icon: FontAwesome.solar_panel_solid,
                    visible: item.ProjectTitle.hasValue,
                    style:
                        const TextStyle(color: Colors.black, fontSize: header2),
                  ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: IconWithText(
                            item.CustomerName ?? '',
                            showOverflow: true,
                            style: TextStyle(
                              fontSize: IsNullOrEmpty(item.CompanyName)
                                  ? header1
                                  : header2,
                              color: Colors.black,
                              fontWeight: IsNullOrEmpty(item.CompanyName)
                                  ? FontWeight.w500
                                  : null,
                            ),
                          ),
                        ),
                        StatusWidget(
                          item.LeadStatusName,
                          colorCode: item.ColorCode,
                          alignment: Alignment.centerRight,
                          onTap: () async {
                            await onListStatusClick(item);
                          },
                        ),
                      ],
                    ),
                    CommonAddressWidget(
                      fullAddress: item.FullAddress ?? '',
                    ),
                    IconWithText(
                      getFormatedProductLineCategoryName(item.ProductLine,
                          item.CategoryName, item.SubCategoryName),
                      padding: const EdgeInsets.only(bottom: 5.0),
                      customSpace: '  ',
                      icon: FontAwesome.cubes_solid,
                    ),
                    IconWithText(
                      SetAssigneeToList(item.LeadAssignees),
                      // textAlign: TextAlign.justify,
                      visible: !IsNullOrEmpty(item.LeadAssignees),
                      padding: const EdgeInsets.only(bottom: 5.0),
                      icon: FontAwesome.user_large_solid,
                    ),
                  ],
                ),
              ),
            ),
          ),
          CommonActionButtons(
            basicInfoId: item.Id.value,
            contactNo: item.ContactNo,
            openCallLog: _controller.openCallLog,
            sendEmailRights: item.IsApprovalPending.toString() == '0' &&
                checkRightWithVisibility('Lead', 'LEAD_LETTERS', 'VIEW'),
            emailCallBack: () async {
              KBasicInfoId.value = item.Id.value;
              var map = {
                'PageType': kOrderType,
                'ReferenceId': KBasicInfoId.value,
                'ProductLineId': item.ProductCategoryId,
                'CategorId': item.Category,
                'SubCategoryId': item.SubCategory,
                'EmailId': item.Email,
                'OrderPrefix': '${item.LeadPrefix}${item.LeadNo}',
                'ProcessStatusId': item.LeadStatus,
              };
              await Get.to(() => const SentLetter(), arguments: map);
              KBasicInfoId.value = '';
            },
            editButtonVisible:
                checkRightWithVisibility('Lead', 'LEAD_BASIC', 'EDIT') ||
                    checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT'),
            onEditPressed: () {
              _controller.editLead(item.Id);
            },
          ),
        ],
      ),
    );
  }
}

Future<void> onListStatusClick(LeadList item) async {
  if (checkRightWithVisibility('Lead', 'LEAD_LISTING', 'CHANGESTATUS')) {
    if (item.IsDisableFields == true &&
        checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT')) {
      return;
    } else {
      KIsLoading.value = true;
      try {
        if (!_controller.isStatusChanging) {
          _controller.isStatusChanging = true;
          await onStatusClick(
              productLineId: item.ProductCategoryId,
              category: item.Category,
              subCategory: item.SubCategory,
              statusId: item.LeadStatus,
              isOpportunity: false,
              basicInfoId: item.Id.value,
              isApprovalPending: item.IsApprovalPending,
              callback: (IDValuePair output) {
                KIsLoading.value = true;
                item.LeadStatus = output.ID;
                item.LeadStatusName = output.Name;
                item.ColorCode = output.Value;
                _controller.leadList.refresh();
                _controller.isStatusChanging = false;
                KIsLoading.value = false;
              });
        }
      } on Exception {
        _controller.isStatusChanging = false;
        showToastMessage('Error While Changing Status', Type: 2);
      }
    }
  }
  _controller.isStatusChanging = false;
  KIsLoading.value = false;
}
