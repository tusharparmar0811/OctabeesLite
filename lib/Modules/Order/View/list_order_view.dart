import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/View/change_status.dart';
import 'package:octabees/Modules/CommonModules/View/send_letter_view.dart';
import 'package:octabees/Modules/Order/Controller/list_order_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';

late OrderListController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;
const double textSize = 12;
TextStyle textStyle = const TextStyle(fontSize: textSize, color: Colors.black);

class OrderListView extends StatefulWidget {
  const OrderListView({super.key});

  @override
  State<OrderListView> createState() => _OrderListViewState();
}

class _OrderListViewState extends State<OrderListView> {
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
    _controller = Get.put(OrderListController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    KIsLoading.value = false;
    Get.delete<OrderListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Obx(() {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          floatingActionButton: getFAB(),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          appBar: commonAppBar(
            _controller.orderTypeHeader.value,
            actions: [
              Row(
                children: [Text(_controller.totalRecords.toString())],
              )
            ],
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
          body: _controller.orderList.isNotEmpty
              ? RefreshIndicator(
                  onRefresh: () async {
                    await _controller.search();
                  },
                  child: ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(),
                    controller: scrollController,
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: _controller.orderList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var item = _controller.orderList[index];
                      return BuildOrderItem(item: item);
                    },
                  ),
                )
              : Center(child: Text('No Records Found'.tr)),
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
                    // orderListController.openSearchBottomCard(context);
                    openSearchBottomCard(context);
                  },
                  icon: const Icon(Icons.search),
                  color: Colors.white,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  openSearchBottomCard(context) {
    try {
      _controller.advanceSearchLoading.value = false;
      clearProject() async {
        _controller.advanceSearchLoading.value = true;
        _controller.orderSearch.value.ProjectName = null;
        _controller.orderSearch.value.ProductCategory = null;
        _controller.orderSearch.value.CategoryId = null;
        _controller.orderSearch.value.OrderId = null;
        _controller.orderSearch.value.SubCategoryId = null;
        _controller.advanceSearchLoading.value = false;
        await _controller.getOrderStatusById();
      }

      clearWorkOrder() async {
        _controller.advanceSearchLoading.value = true;
        _controller.orderSearch.value.WorkOrderName = null;
        _controller.orderSearch.value.WorkOrderId = null;
        _controller.orderSearch.value.CategoryId = null;
        _controller.orderSearch.value.SubCategoryId = null;
        _controller.orderSearch.value.ProductCategory = null;

        await _controller.getOrderStatusById();
        _controller.advanceSearchLoading.value = false;
      }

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
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue),
                      onPressed: () async {
                        await _controller.clearSearch();
                      },
                      child: const Text(
                        'Clear',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ), //cancel
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                      onPressed: () async {
                        await _controller.search();
                      },
                      child: const Text(
                        'Search',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ), //done
                ],
              ),
              Expanded(
                child: LoadingModel(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Obx(
                      () => Column(
                        children: [
                          if (kOrderType != 'SubOrder')
                            FormBuilderCheckbox(
                              initialValue:
                                  _controller.orderSearch.value.IsSearch,
                              name: 'Converted',
                              title: const Text(
                                'Converted',
                                style: TextStyle(color: Colors.blue),
                              ),
                              onChanged: (value) => _controller
                                  .orderSearch.value.IsSearch = value ?? false,
                            ),
                          CommonTextField(
                            label: '${_controller.orderTypeHeader} #',
                            value: _controller.orderSearch.value.OrderNo,
                            onChanged: (value) {
                              _controller.orderSearch.value.OrderNo = value;
                            },
                          ),
                          if (kOrderType != 'SubOrder' &&
                              kOrderType != 'PurchaseOrder')
                            CommonTextField(
                              label: 'Customer #',
                              value: _controller.orderSearch.value.EntityCode,
                              onChanged: (value) {
                                _controller.orderSearch.value.EntityCode =
                                    value;
                              },
                            ),
                          if (kOrderType == 'SubOrder')
                            CommonTextField(
                              value:
                                  _controller.orderSearch.value.BeneficiaryCode,
                              label: 'Beneficiary Code :',
                              onChanged: (value) => _controller
                                  .orderSearch.value.BeneficiaryCode = value,
                            ),
                          CommonTextField(
                            label: kOrderType != 'SubOrder'
                                ? kOrderType != 'PurchaseOrder'
                                    ? 'Customer Name'
                                    : 'Vendor Name'
                                : 'Beneficiary Name',
                            value: _controller.orderSearch.value.Name,
                            onChanged: (value) {
                              _controller.orderSearch.value.Name = value;
                            },
                          ),
                          CommonTextField(
                            label: 'Contact No',
                            value: _controller.orderSearch.value.ContactNo,
                            onChanged: (value) {
                              _controller.orderSearch.value.ContactNo = value;
                            },
                          ),
                          if (kOrderType == 'SubOrder')
                            Autocomplete<WorkOrderNumber>(
                              initialValue: const TextEditingValue(text: ''),
                              optionsBuilder:
                                  (TextEditingValue textEditingValue) async {
                                try {
                                  var search =
                                      textEditingValue.text.toLowerCase();
                                  if (search.replaceAll(' ', '').isEmpty) {
                                    await clearWorkOrder();
                                    return List.empty();
                                  }
                                  var listOfReturnableItem = _controller
                                      .workOrderList
                                      .where((element) => (element.Name ?? '')
                                          .toLowerCase()
                                          .contains(search))
                                      .toList();
                                  return listOfReturnableItem;
                                } catch (e) {
                                  return List.empty();
                                }
                              },
                              displayStringForOption: (WorkOrderNumber item) =>
                                  item.Name ?? '',
                              onSelected: (WorkOrderNumber item) async {
                                _controller.orderSearch.value.WorkOrderName =
                                    item.Name;
                                _controller.orderSearch.value.WorkOrderId =
                                    item.WorkOrderId;

                                _controller.orderSearch.value.CategoryId =
                                    item.CategoryId;
                                _controller.orderSearch.value.SubCategoryId =
                                    item.SubCategoryId;
                                await onProductLineChange(
                                    item.ProductLineId ?? '');
                              },
                              fieldViewBuilder: (context, textEditingController,
                                  focusNode, onFieldSubmitted) {
                                if (textEditingController.text == '') {
                                  textEditingController.text = _controller
                                          .orderSearch.value.WorkOrderName ??
                                      '';
                                }
                                return Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Work Order #',
                                        style: TextStyle(color: Colors.blue),
                                      ),
                                      TextFormField(
                                        controller: textEditingController,
                                        focusNode: focusNode,
                                        decoration: InputDecoration(
                                          suffix: GestureDetector(
                                            child: const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Icon(Icons.close),
                                            ),
                                            onTap: () async {
                                              KIsLoading.value = true;
                                              await clearWorkOrder();
                                              textEditingController.text = '';
                                              KIsLoading.value = false;
                                            },
                                          ),
                                        ),
                                        onFieldSubmitted: (str) =>
                                            onFieldSubmitted(),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          if (kOrderType == 'SubOrder')
                            Autocomplete<OrderNoList>(
                              initialValue: const TextEditingValue(text: ''),
                              optionsBuilder:
                                  (TextEditingValue textEditingValue) async {
                                try {
                                  var search =
                                      textEditingValue.text.toLowerCase();
                                  if (search.replaceAll(' ', '').isEmpty) {
                                    await clearProject();
                                    return List.empty();
                                  }
                                  var listOfReturnableItem = _controller
                                      .projectList
                                      .where((element) =>
                                          (element.OrderNo ?? '')
                                              .toLowerCase()
                                              .contains(search))
                                      .toList();
                                  return listOfReturnableItem;
                                } catch (e) {
                                  return List.empty();
                                }
                              },
                              displayStringForOption: (OrderNoList item) =>
                                  item.OrderNo ?? '',
                              onSelected: (OrderNoList item) async {
                                _controller.orderSearch.value.ProjectName =
                                    item.OrderNo;
                                _controller.orderSearch.value.OrderId = item.Id;
                                _controller.orderSearch.value.CategoryId =
                                    item.CategoryId;
                                _controller.orderSearch.value.SubCategoryId =
                                    item.SubCategoryId;
                                await onProductLineChange(
                                    item.ProductLineId ?? '');
                              },
                              fieldViewBuilder: (context, textEditingController,
                                  focusNode, onFieldSubmitted) {
                                if (textEditingController.text == '') {
                                  textEditingController.text = _controller
                                          .orderSearch.value.ProjectName ??
                                      '';
                                }
                                return Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Project #',
                                        style: TextStyle(color: Colors.blue),
                                      ),
                                      TextFormField(
                                        controller: textEditingController,
                                        focusNode: focusNode,
                                        decoration: InputDecoration(
                                          suffix: GestureDetector(
                                            child: const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Icon(Icons.close),
                                            ),
                                            onTap: () async {
                                              KIsLoading.value = true;
                                              await clearProject();
                                              textEditingController.text = '';
                                              KIsLoading.value = false;
                                            },
                                          ),
                                        ),
                                        onFieldSubmitted: (str) =>
                                            onFieldSubmitted(),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          if (kOrderType == 'PurchaseOrder')
                            CommonDropDown(
                                value: _controller.orderSearch.value.Type,
                                label: 'PO Type',
                                dropDownElements: _controller.poType,
                                onChanged:
                                    (DropdownList newSelectedValue) async {
                                  _controller.orderSearch.value.Type =
                                      newSelectedValue.Id;
                                }),
                          CommonDateTimePicker(
                            label: 'From Date :',
                            time: false,
                            value: _controller.orderSearch.value.FromDate,
                            onChanged: (DateTime? newDate) {
                              _controller.orderSearch.value.FromDate = newDate;
                            },
                          ),
                          CommonDateTimePicker(
                            label: 'To Date :',
                            time: false,
                            value: _controller.orderSearch.value.ToDate,
                            onChanged: (DateTime? newDate) {
                              _controller.orderSearch.value.ToDate = newDate;
                            },
                          ),
                          CommonTextField(
                            value: _controller.orderSearch.value.Location,
                            label: 'Location :',
                            onChanged: (value) =>
                                _controller.orderSearch.value.Location = value,
                          ),
                          _controller.advanceSearchLoading.value
                              ? const CommonDummyDropdown(label: 'Product Line')
                              : CommonDropDown(
                                  value: _controller
                                      .orderSearch.value.ProductCategory,
                                  label: 'Product Line',
                                  dropDownElements: _controller.productLine,
                                  onChanged: (dynamic newSelectedValue) async {
                                    _controller
                                        .orderSearch.value.SubCategoryId = null;
                                    _controller.orderSearch.value.CategoryId =
                                        null;
                                    await onProductLineChange(
                                        newSelectedValue.Id);
                                  }),
                          _controller.advanceSearchLoading.value
                              ? const CommonDummyDropdown(
                                  label: 'Customer Category')
                              : CommonDropDown(
                                  value:
                                      _controller.orderSearch.value.CategoryId,
                                  label: 'Customer Category',
                                  dropDownElements: _controller.categoryList,
                                  onChanged: (dynamic newSelectedValue) async {
                                    KIsLoading.value = true;
                                    _controller.advanceSearchLoading.value =
                                        true;

                                    _controller.orderSearch.value.CategoryId =
                                        _controller.orderSearch.value
                                            .CategoryId = newSelectedValue.Id;
                                    _controller
                                        .orderSearch.value.SubCategoryId = null;
                                    await _controller.getLookupDataByParentId();
                                    await _controller.getOrderStatusById();
                                    _controller.advanceSearchLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  },
                                ),
                          _controller.advanceSearchLoading.value
                              ? const CommonDummyDropdown(
                                  label: 'Customer Sub Category')
                              : CommonDropDown(
                                  value: _controller
                                      .orderSearch.value.SubCategoryId,
                                  label: 'Customer Sub Category',
                                  dropDownElements: _controller.subCategoryList,
                                  onChanged: (dynamic newSelectedValue) async {
                                    KIsLoading.value = true;
                                    _controller.advanceSearchLoading.value =
                                        true;

                                    _controller.orderSearch.value
                                        .SubCategoryId = newSelectedValue.Id;

                                    await _controller.getOrderStatusById();
                                    _controller.advanceSearchLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  },
                                ),
                          if (kOrderType == 'SubOrder')
                            _controller.advanceSearchLoading.value
                                ? const CommonDummyDropdown(label: 'Status')
                                : CommonDropDownUsingStringList(
                                    value: _controller
                                        .orderSearch.value.ProcessStatus,
                                    label: 'Status',
                                    dropDownElements: _controller.statusList,
                                    onChanged: (dynamic newSelectedValue) {
                                      _controller.orderSearch.value
                                          .ProcessStatus = newSelectedValue;
                                    },
                                  ),
                          if (kOrderType != 'SubOrder')
                            _controller.advanceSearchLoading.value
                                ? const CommonDummyDropdown(label: 'Status')
                                : CommonMultiSelectString(
                                    initvalue: (_controller.orderSearch.value
                                                .ProcessStatus ??
                                            '')
                                        .split(',')
                                        .toList(),
                                    label: 'Status',
                                    listOfItem: _controller.statusList,
                                    onSelectionChanged:
                                        (List<dynamic> newSelectedValue) {
                                      _controller
                                              .orderSearch.value.ProcessStatus =
                                          newSelectedValue.join(',');
                                    },
                                  ),
                          if (kOrderType == 'SubOrder')
                            Padding(
                              padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                              child: SwitchListTile(
                                  dense: true,
                                  activeColor: Colors.green,
                                  contentPadding: stPaddingZero,
                                  title: const Text(
                                    'Without WO No',
                                    style: TextStyle(
                                        color: Colors.blue, fontSize: 15),
                                  ),
                                  value: _controller
                                          .orderSearch.value.IsWorkOrder ??
                                      false,
                                  onChanged: (bool value) {
                                    _controller.orderSearch.value.IsWorkOrder =
                                        value;
                                    _controller.orderSearch.refresh();
                                  }),
                            ),
                          if (kOrderType == 'SubOrder')
                            Padding(
                              padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                              child: SwitchListTile(
                                  dense: true,
                                  activeColor: Colors.green,
                                  contentPadding: stPaddingZero,
                                  title: const Text(
                                    'Without Contractor',
                                    style: TextStyle(
                                        color: Colors.blue, fontSize: 15),
                                  ),
                                  value: _controller
                                          .orderSearch.value.IsContractor ??
                                      false,
                                  onChanged: (bool value) {
                                    _controller.orderSearch.value.IsContractor =
                                        value;
                                    _controller.orderSearch.refresh();
                                  }),
                            ),
                          if (kOrderType == 'SubOrder')
                            Obx(
                              () => _controller.advanceSearchLoading.value
                                  ? const CommonDummyDropdown(label: 'Process')
                                  : CommonMultiSelect(
                                      label: 'Process',
                                      listOfItem: _controller.processList,
                                      initvalue: _controller
                                              .orderSearch.value.ProcessIds ??
                                          [],
                                      onSelectionChanged:
                                          (List<dynamic> value) {
                                        (_controller.orderSearch.value
                                                    .ProcessIds ??
                                                [])
                                            .clear();
                                        _controller
                                                .orderSearch.value.ProcessIds =
                                            value
                                                .map((e) => e.toString())
                                                .toList();
                                      },
                                    ),
                            ),
                          if (kOrderType != 'SubOrder')
                            CommonDropDown(
                              label: 'Billing Company',
                              dropDownElements: _controller.billingCompanyList,
                              value: _controller
                                  .orderSearch.value.BillingCompanyId,
                              onChanged: (val) => _controller
                                  .orderSearch.value.BillingCompanyId = val,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        elevation: 5,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      );
      _controller.advanceSearchLoading.value = false;
    } catch (ex) {
      rethrow;
    }
  }

  onProductLineChange(String id) async {
    KIsLoading.value = true;
    _controller.advanceSearchLoading.value = true;
    _controller.orderSearch.value.ProductCategory = id;
    _controller.categoryList.clear();
    _controller.subCategoryList.clear();
    await _controller.getCategorybyProductLineUser(
        _controller.orderSearch.value.ProductCategory);
    await _controller.getProcessList();
    await _controller.getOrderStatusById();

    _controller.advanceSearchLoading.value = false;
    KIsLoading.value = false;
    _controller.update();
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
          hintText:
              'Order#, Name/Number${kOrderType == 'CustomerOrder' ? ', ProjectTitle' : ''}'
                  .tr,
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
                    _controller.orderSearch.value.QuickSearch = '';
                    _controller.clearSearch();
                  },
                  icon: Icon(
                    FontAwesome.xmark_solid,
                    color: Colors.grey[500],
                  ),
                ),
        ),
        onChanged: (textValue) {
          _controller.orderSearch.value.QuickSearch = textValue;
          const duration = Duration(milliseconds: 800);
          searchOnStoppedTyping.cancel();
          searchOnStoppedTyping = Timer(duration, () {
            if (textValue.length >= 3) {
              _controller.search();
              _controller.clearQuickSearch.value = true;
            }
            if (textValue.isEmpty) {
              _controller.clearSearch();
              _controller.clearQuickSearch.value = false;
            }
          });
        },
      );
    });
  }
}

class BuildOrderItem extends StatelessWidget {
  const BuildOrderItem({super.key, required this.item});
  final OrderListModel item;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onLongPress: () async => await onListStatusClick(),
          onTap: () => _controller.onListItemTap(item.Id),
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            elevation: 5,
            shape: stCardShape,
            child: Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonOrderNoAndDateWidget(
                    orderNo: '${item.OrderPrefixNo}',
                    orderDate: item.OrderDate,
                  ),
                  IconWithText(
                    item.CompanyName ?? '',
                    visible: item.CompanyName.hasValue,
                    padding: EdgeInsets.zero,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: header1,
                    ),
                  ),
                  IconWithText(
                    ' ${item.ProjectTitle}',
                    icon: FontAwesome.solar_panel_solid,
                    visible: item.ProjectTitle.hasValue,
                    style:
                        const TextStyle(color: Colors.black, fontSize: header2),
                  ),
                  OverflowBar(
                    alignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconWithText(
                        item.CustomerName ?? '',
                        visible: item.CustomerName.hasValue,
                        // padding: EdgeInsets.zero,
                        style: const TextStyle(
                            color: Colors.black, fontSize: header2),
                      ),
                      StatusWidget(
                        item.StatusName,
                        colorCode: item.ColorCode,
                        onTap: () async {
                          await onListStatusClick();
                        },
                      )
                    ],
                  ),
                  CommonAddressWidget(
                    fullAddress: item.FullAddress ?? '',
                    padding: stPaddingBottom10,
                  ),
                  OverflowBar(
                    alignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconWithText(
                        item.ContactNo ?? '',
                        icon: FontAwesome.phone_solid,
                        visible: !IsNullOrEmpty(item.ContactNo),
                      ),
                      IconWithText(
                        item.EmailId ?? '',
                        icon: Icons.email_rounded,
                        visible: !IsNullOrEmpty(item.EmailId),
                        iconSize: 17,
                      )
                    ],
                  ),
                  commonConvertedOrderNumberCard(
                    number: kOrderType != 'SubOrder'
                        ? item.PONumber
                        : item.ConvertedCustomerWithNo,
                    show: kOrderType != 'CustomerOrder',
                  ),
                  IconWithText(
                    getFormatedProductLineCategoryName(item.ProductLineName,
                        item.CategoryName, item.SubCategoryName),
                    icon: FontAwesome.cubes_solid,
                    padding: const EdgeInsets.only(bottom: 5),
                    customSpace: '  ',
                  ),
                  if (kOrderType == 'SubOrder')
                    IconWithText(
                      item.BeneficiaryCategory ?? '',
                      boldText: 'Beneficiary Category : ',
                      visible: !IsNullOrEmpty(item.BeneficiaryCategory ?? ''),
                      style: textStyle,
                    ),
                  if (kOrderType == 'SubOrder')
                    IconWithText(
                      item.CoPrefixNo ?? '',
                      boldText: 'WO.NO.: ',
                      style: textStyle,
                    ),
                  OrderSpecificAmounts(item: item),
                  IconWithText(
                    item.ProductName ?? '',
                    padding: EdgeInsets.zero,
                    visible: item.ProductName.hasValue,
                    icon: FontAwesome.cube_solid,
                    style: textStyle,
                  ),
                  // PendingApprovalWidget(
                  //   isApprovalPending: item.IsApprovalPending,
                  //   isQuery: item.IsQuery,
                  //   approvalLevel: item.ApprovalLevel,
                  //   approvalUser: item.ApprovalUser,
                  //   approvalRole: item.ApprovalRole,
                  // ),
                ],
              ),
            ),
          ),
        ),
        CommonActionButtons(
          contactNo: item.ContactNo,
          openCallLog: _controller.openCallLog,
          basicInfoId: item.Id.value,
          sendEmailRights: (item.IsApprovalPending.toString() == '0' &&
              _controller.sendLetterRight),
          emailCallBack: () async {
            KBasicInfoId.value = item.Id.value;
            var map = {
              'PageType': kOrderType,
              'ReferenceId': KBasicInfoId.value,
              'ProductLineId': item.ProductLineId,
              'CategorId': item.CategoryId,
              'SubCategoryId': item.SubCategoryId,
              'EmailId': item.EmailId,
              'OrderPrefix': '${item.OrderPrefixNo}',
              'ProcessStatusId': item.ProcessStatusId,
            };
            await Get.to(() => const SentLetter(), arguments: map);
            KBasicInfoId.value = '';
          },
          editButtonVisible: checkRightWithVisibility(
                  kOrderType, _controller.screenCode, 'EDIT') &&
              kOrderType != 'CustomerOrder',
          onEditPressed: () async {
            _controller.editOrder(item.Id);
          },
        )
      ],
    );
  }

  Future<void> onListStatusClick() async {
    if (checkRightWithVisibility(
            'Quotation', 'QUOTATION_LISTING', 'CHANGESTATUS') ||
        checkRightWithVisibility(
            'CustomerOrderNew', 'CUSTNEW_LISTING', 'CHANGESTATUS') ||
        checkRightWithVisibility(
            'CustomerOrder', 'CUST_LISTING', 'CHANGESTATUS') ||
        kOrderType == 'PurchaseOrder') {
      if (item.IsDisableFields == true &&
          (checkRightWithVisibility('Quotation', 'QUO_BASIC_INFO', 'EDIT') ||
              checkRightWithVisibility(
                  'CustomerOrderNew', 'CUSTNEW_BASIC_INFO', 'EDIT') ||
              checkRightWithVisibility(
                  'CustomerOrder', 'CUST_BASIC_INFO', 'EDIT') ||
              checkRightWithVisibility(
                  'PurchaseOrder', 'PURC_BASIC', 'EDIT'))) {
        return;
      } else {
        KIsLoading.value = true;
        try {
          if (!_controller.isStatusChanging) {
            _controller.isStatusChanging = true;
            await onStatusClick(
              productLineId: item.ProductLineId,
              category: item.CategoryId,
              subCategory: item.SubCategoryId,
              statusId: item.ProcessStatusId,
              isOpportunity: false,
              basicInfoId: item.Id.value,
              isApprovalPending: item.IsApprovalPending,
              callback: (IDValuePair output) {
                KIsLoading.value = true;
                item.ProcessStatusId = output.ID;
                item.StatusName = output.Name;
                item.ColorCode = output.Value;
                _controller.orderList.refresh();
                _controller.isStatusChanging = false;
                KIsLoading.value = false;
              },
            );
          }
        } on Exception {
          _controller.isStatusChanging = false;
          showToastMessage('Error while saving data', Type: 2);
        }
        _controller.isStatusChanging = false;
        KIsLoading.value = false;
      }
    }
  }
}

class OrderSpecificAmounts extends StatelessWidget {
  const OrderSpecificAmounts({super.key, required this.item});
  final OrderListModel item;
  @override
  Widget build(BuildContext context) {
    if (checkRightWithVisibility('CustomerOrder', 'CUST_COMMERCIAL', 'VIEW',
            optionalOrderType: 'SubOrder') ||
        checkRightWithVisibility(
            'CustomerOrderNew', 'CUSTNEW_COMMERCIAL', 'VIEW') ||
        kOrderType == 'Quotation' ||
        kOrderType == 'PurchaseOrder') {
      return Padding(
        padding: stPaddingBottom5,
        child: OverflowBar(
          alignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                text: 'Amount: ',
                style: const TextStyle(color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                    text:
                        getCurrencyFormat(item.CurrencySign, item.TotalAmount),
                    style: const TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            if (kOrderType != 'Quotation')
              RichText(
                text: TextSpan(
                  text: 'Due Amount: ',
                  style: const TextStyle(color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                      text: getCurrencyFormat(
                          item.CurrencySign, item.OrderDueAmount),
                      style: const TextStyle(
                          color: Colors.red, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

getFAB() {
  if (checkRightWithVisibility(kOrderType, _controller.screenCode, 'ADD')) {
    if (kOrderType != 'CustomerOrder') {
      return FloatingActionButton(
        child: const Icon(FontAwesome.plus_solid),
        onPressed: () {
          _controller.editOrder('');
        },
      );
    }
  }
}

class PendingApprovalWidget extends StatelessWidget {
  const PendingApprovalWidget({
    super.key,
    this.isQuery,
    this.isApprovalPending,
    this.approvalLevel,
    this.approvalRole,
    this.approvalUser,
  });
  final bool? isQuery;
  final int? isApprovalPending;
  final int? approvalLevel;
  final String? approvalRole;
  final String? approvalUser;

  @override
  Widget build(BuildContext context) {
    if (isApprovalPending != 0) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
        child: RichText(
          text: TextSpan(
              text: '',
              children: [
                const WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Icon(
                      FontAwesome.circle_exclamation_solid,
                      color: Colors.orange,
                      size: 12,
                    )),
                const TextSpan(text: ' Approval Pending'),
                if (isQuery ?? false)
                  const TextSpan(
                      text: ' - QUERY RAISED',
                      style: TextStyle(fontWeight: FontWeight.w500)),
                if (approvalLevel.hasValue)
                  TextSpan(text: ' - Level ${approvalLevel.value} - '),
                if (approvalRole.hasValue) TextSpan(text: approvalRole.value),
                if (approvalUser.hasValue && !approvalRole.hasValue)
                  TextSpan(text: approvalUser.value),
              ],
              style: const TextStyle(color: Colors.orange, fontSize: 12)),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
