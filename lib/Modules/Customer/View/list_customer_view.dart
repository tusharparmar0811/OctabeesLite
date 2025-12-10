import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Customer/Controller/list_customer_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

late CustomerListController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class CustomerList extends StatefulWidget {
  const CustomerList({super.key});

  @override
  State<CustomerList> createState() => _CustomerListState();
}

class _CustomerListState extends State<CustomerList> {
  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 10) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  void initState() {
    kOrderType = 'Customer';
    _controller = Get.put(CustomerListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<CustomerListController>();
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
          'Customer'.tr,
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
        body: const BodyWidget(),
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
          hintText: 'Customer Name/Number',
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
                    _controller.entitySearch.value.QuickSearch = '';
                    _controller.search();
                  },
                  icon: Icon(
                    FontAwesome.xmark_solid,
                    color: Colors.grey[500],
                  ),
                ),
        ),
        onChanged: (textValue) {
          _controller.entitySearch.value.QuickSearch = textValue;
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

class BodyWidget extends StatelessWidget {
  const BodyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (_controller.isLoading.value) {
          return const SizedBox.shrink();
        } else {
          if (_controller.entityList.isNotEmpty) {
            return RefreshIndicator(
              onRefresh: () async {
                await _controller.search();
              },
              child: ListView.builder(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                controller: scrollController,
                scrollDirection: Axis.vertical,
                physics: const BouncingScrollPhysics(),
                itemCount: _controller.entityList.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return (lazyLoadOn && index == _controller.entityList.length)
                      ? Center(
                          child: Container(
                          margin: const EdgeInsets.all(10),
                          child: const CircularProgressIndicator.adaptive(),
                        ))
                      : _createItem(_controller.entityList[index]);
                },
              ),
            );
          } else {
            return Center(child: Text('No Records Found'.tr));
          }
        }
      },
    );
  }
}

Widget _createItem(EntityList item) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 5),
    child: Column(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            _controller.onListItemTap(item.Id);
          },
          child: Card(
            shape: stCardShape,
            elevation: 10,
            color: Colors.white,
            child: Container(
              margin: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonOrderNoAndDateWidget(
                    orderNo:
                        '${item.EntityCode ?? ''}${item.EntityNo == 0 ? "" : item.EntityNo}',
                    orderDate: item.CreatedDate,
                  ),
                  if (!IsNullOrEmpty(item.EntityName))
                    IconWithText(
                      item.EntityName ?? '',
                      padding: const EdgeInsets.only(bottom: 5.0),
                      style: stHeader1,
                      icon: Icons.star,
                      iconSize: 20,
                      iconColor: Colors.yellow.shade700,
                      visibleIcon: item.ISKEYCustomer ?? false,
                    ),
                  IconWithText(
                    item.ContactName ?? '',
                    showOverflow: true,
                    visible: IsNullOrEmpty(item.EntityName),
                    style: TextStyle(
                      fontSize: item.EntityName.hasValue ? header2 : header1,
                      color: Colors.black,
                      fontWeight: IsNullOrEmpty(item.EntityName)
                          ? FontWeight.w500
                          : null,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      IconWithText(
                        item.ContactNo ?? '',
                        visible: !IsNullOrEmpty(item.ContactNo),
                        icon: FontAwesome.phone_solid,
                      ),
                      Flexible(
                        child: IconWithText(
                          item.EmailId ?? '',
                          visible: !IsNullOrEmpty(item.EmailId),
                          icon: Icons.mail_outline,
                          iconSize: 18,
                        ),
                      ),
                    ],
                  ),
                  CommonAddressWidget(
                    fullAddress: item.FullAddress ?? '',
                  ),
                  IconWithText(
                    getFormatedProductLineCategoryName(
                        item.ProductLineName,
                        item.CustomerCategoryName,
                        item.CustomerSubCategoryName),
                    customSpace: '  ',
                    visible: !IsNullOrEmpty(item.ProductLineName),
                    icon: FontAwesome.cubes_solid,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconWithText(
                        item.RegistrationNo ?? '',
                        // boldText: 'PAN Number : ',
                        customSpace: '  ',
                        icon: FontAwesome.credit_card,
                        visible: !IsNullOrEmpty(item.RegistrationNo),
                        padding: stPaddingBottom5,
                      ),
                      Flexible(
                        child: IconWithText(
                          item.TaxNo ?? '',
                          // boldText: _kLabelGSTNumber + ' : ',
                          customSpace: '  ',
                          icon: FontAwesome.plus_solid,
                          visible: !IsNullOrEmpty(item.TaxNo),
                          padding: stPaddingBottom5,
                        ),
                      ),
                    ],
                  ),
                  IconWithText(
                    item.AccountManagerName ?? '',
                    // boldText: 'Account Manager : ',
                    customSpace: '  ',
                    icon: FontAwesome.user_large_solid,
                    visible: !IsNullOrEmpty(item.AccountManagerName),
                    padding: stPaddingBottom5,
                  ),
                ],
              ),
            ),
          ),
        ),
        CommonActionButtons(
          basicInfoId: item.Id.value,
          contactNo: item.ContactNo,
          openCallLog:
              checkRightWithVisibility('Customer', 'CUSTOMER_CALL_LOG', 'VIEW'),
        )
      ],
    ),
  );
}

openSearchBottomCard() {
  RxBool isLoading = false.obs;
  var entitySearch = _controller.entitySearch;
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(5),
      child: Column(
        children: [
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
                    await _controller.clearSearchData();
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
          Obx(
            () => Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    CommonTextField(
                      value: entitySearch.value.BusinessNo ?? '',
                      label: 'Customer # :',
                      onChanged: (value) {
                        entitySearch.value.BusinessNo = value;
                      },
                    ),
                    CommonTextField(
                      value: entitySearch.value.BusinessName ?? '',
                      label: 'Business Name :',
                      onChanged: (value) {
                        entitySearch.value.BusinessName = value;
                      },
                    ),
                    CommonTextField(
                      value: entitySearch.value.ContactName ?? '',
                      label: 'Contact Name :',
                      onChanged: (value) {
                        entitySearch.value.ContactName = value;
                      },
                    ),
                    CommonTextField(
                      value: entitySearch.value.ContactNo ?? '',
                      label: 'Contact No :',
                      onChanged: (value) {
                        entitySearch.value.ContactNo = value;
                      },
                    ),
                    CommonDropDown(
                        value: _controller.entitySearch.value.ProductLineId,
                        label: 'Product Line',
                        dropDownElements: _controller.productLineList,
                        onChanged: (dynamic newSelectedValue) async {
                          await _controller
                              .onChangeProductLine(newSelectedValue.Id);
                        }),
                    _controller.isPLCCSCLoading.value
                        ? const CommonDummyDropdown(label: 'Customer Category')
                        : CommonDropDown(
                            value: _controller
                                .entitySearch.value.CustomerCategoryId,
                            label: 'Customer Category',
                            dropDownElements: _controller.categoryList,
                            onChanged: (dynamic newSelectedValue) async {
                              await _controller
                                  .onCategoryChange(newSelectedValue);
                            },
                          ),
                    _controller.isPLCCSCLoading.value
                        ? const CommonDummyDropdown(
                            label: 'Customer Sub Category')
                        : CommonDropDown(
                            value: _controller
                                .entitySearch.value.CustomerSubCategoryId,
                            label: 'Customer Sub Category',
                            dropDownElements: _controller.subCategoryList,
                            onChanged: (dynamic newSelectedValue) async {
                              _controller.entitySearch.value
                                  .CustomerSubCategoryId = newSelectedValue.Id;
                            },
                          ),
                    CommonTextField(
                      value: entitySearch.value.SearchByLocation ?? '',
                      label: 'Location :',
                      onChanged: (value) {
                        entitySearch.value.SearchByLocation = value;
                      },
                    ),
                    CommonDropDown(
                      label: 'Type',
                      value: entitySearch.value.CustomerType ?? '',
                      dropDownElements: _controller.customerTypeList,
                      onChanged: (value) {
                        entitySearch.value.CustomerType = value.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Key Customer',
                      value: entitySearch.value.ISKEYCustomerString ?? '',
                      dropDownElements: _controller.keyCustomerList,
                      onChanged: (value) {
                        entitySearch.value.ISKEYCustomerString = value.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Sort by',
                      value: entitySearch.value.SortBy ?? '',
                      dropDownElements: _controller.sortBylist,
                      onChanged: (value) {
                        entitySearch.value.SortBy = value.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Sort Order',
                      value: entitySearch.value.SortOrder ?? '',
                      dropDownElements: _controller.sortOrderList,
                      onChanged: (value) {
                        entitySearch.value.SortOrder = value.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Account Manager',
                      value: entitySearch.value.AccountManagerId,
                      dropDownElements: _controller.accountManagerList,
                      onChanged: (value) {
                        entitySearch.value.AccountManagerId = value.Id;
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
    elevation: 5,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  );
}
