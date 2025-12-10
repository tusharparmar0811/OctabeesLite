import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/MaterialRequisition/View/view_material_requisition_view.dart';
import 'package:octabees/Modules/Materials/Controller/inventory_transaction_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';
import 'package:url_launcher/url_launcher.dart';

late InventoryTransactionController _controller;
TextEditingController pvController = TextEditingController();

class InvTranscationMainScreen extends StatefulWidget {
  const InvTranscationMainScreen({super.key});

  @override
  State<InvTranscationMainScreen> createState() =>
      _InvTranscationMainScreenState();
}

class _InvTranscationMainScreenState extends State<InvTranscationMainScreen> {
  @override
  void initState() {
    bool isControllerInitialize =
        Get.isRegistered<InventoryTransactionController>();
    if (!isControllerInitialize) {
      _controller = Get.put(InventoryTransactionController());
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.inventoryHistoryType == 'ProjectInventory') {
      log('ProjectInventoryHistory');
      return const ProjectInventoryHistory();
    } else if (_controller.inventoryHistoryType == 'MaterialRequisition') {
      log('MaterialRequisitionHistory');
      return const MaterialRequisitionHistory();
    } else {
      log('InventoryTransaction');
      return const InventoryTransaction();
    }
  }
}

class ProjectInventoryHistory extends StatefulWidget {
  const ProjectInventoryHistory({super.key});

  @override
  State<ProjectInventoryHistory> createState() =>
      _ProjectInventoryHistoryState();
}

class _ProjectInventoryHistoryState extends State<ProjectInventoryHistory> {
  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Inventory Transaction'),
        body: Obx(
          () {
            if (_controller.projectInventoryHistoryList.isEmpty) {
              return const Center(child: Text('No records found.'));
            } else {
              return ListView.builder(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: _controller.projectInventoryHistoryList.length,
                itemBuilder: (BuildContext context, int index) {
                  var item = _controller.projectInventoryHistoryList[index];

                  return GestureDetector(
                    onTap: () async {
                      InventoryList inventoryList = InventoryList();
                      inventoryList.Id = item.Id;
                      inventoryList.InventoryStatus = item.InventoryStatus;
                      await _controller.openTranscationDetails(inventoryList);
                      await Get.to(() => const StaticInventoryDetails());
                      await _controller.inventoriesSearch();

                      _controller.update();
                    },
                    child: Card(
                      shape: stCardShape,
                      elevation: 5,
                      margin: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonOrderNoAndDateWidget(
                              orderNo: _controller.order.OrderPrefixNo,
                              orderDateString: item.InventoryDate,
                              showTime: true,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: OverflowBar(
                                alignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  StatusWidget(
                                    '${item.ReceiptNumber ?? ''}${item.InventoryNo ?? ''}',
                                    colorCode: 'grey',
                                    visible: item.ReceiptNumber.hasValue,
                                    borderRadius: 5,
                                  ),
                                  StatusWidget(
                                    item.Status,
                                    colorCode: item.StatusColor,
                                    borderRadius: 5,
                                  )
                                ],
                              ),
                            ),
                            IconWithText(
                              item.WarehouseName ?? '',
                              visible: item.WarehouseName.hasValue,
                              customSpace: '  ',
                              icon: FontAwesome.warehouse_solid,
                              iconSize: 13,
                            ),
                            IconWithText(
                              item.DriverName ?? '',
                              visible: item.DriverName.hasValue,
                              icon: FontAwesome.car_solid,
                              iconSize: 13,
                            ),
                            if (item.stDeliveredDate.hasValue ||
                                item.DeliveryStatus.hasValue)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: IconWithText(
                                      item.DeliveryStatus,
                                      customSpace: '  ',
                                      icon:
                                          FontAwesome.plane_circle_check_solid,
                                      iconSize: 13,
                                    ),
                                  ),
                                  IconWithText(
                                    item.stDeliveredDate,
                                    icon: FontAwesome.calendar_check,
                                    iconSize: 13,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}

late ScrollController scrollController;
var lazyLoadOn = false;

class InventoryTransaction extends StatefulWidget {
  const InventoryTransaction({super.key});

  @override
  State<InventoryTransaction> createState() => _InventoryTransactionState();
}

class _InventoryTransactionState extends State<InventoryTransaction> {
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
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    pvController = TextEditingController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Scaffold(
        appBar: commonAppBar('Inventory Transactions'),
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
                onPressed: () async {
                  await searchInTransactions();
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
        body: Obx(
          () => _controller.inventoryList.isEmpty
              ? Center(child: Text('No Records Found'.tr))
              : ListView.builder(
                  controller: scrollController,
                  itemCount: _controller.inventoryList.length,
                  itemBuilder: (BuildContext context, int index) {
                    var item = _controller.inventoryList[index];
                    String orderNo =
                        item.ManufacturingOrder ?? item.ReplacementNo ?? '';
                    String orderName = item.EntityVendorName ??
                        item.EntityCustomerName ??
                        item.CustomerName ??
                        item.VendorName ??
                        '';
                    String salesOrderNo =
                        '${item.SalesOrder ?? ''}${item.SoOrderNo ?? ''}';
                    if (salesOrderNo == '') {
                      salesOrderNo =
                          '${item.PurchaseOrder ?? ''}${item.PoOrderNo ?? ''}';
                    }

                    return GestureDetector(
                      onTap: () async {
                        await _controller.openTranscationDetails(item);
                        await Get.to(() => const StaticInventoryDetails());
                        await _controller.inventoriesSearch();

                        _controller.update();
                      },
                      child: Card(
                        shape: stCardShape,
                        elevation: 5,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 5),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonOrderNoAndDateWidget(
                                orderNo: salesOrderNo,
                                orderDate: item.InventoryDate,
                                showTime: true,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    StatusWidget(
                                      '${item.ReceiptNumber ?? ''}${item.InventoryNo ?? ''}',
                                      colorCode: 'grey',
                                      visible: item.ReceiptNumber.hasValue,
                                      borderRadius: 5,
                                    ),
                                    StatusWidget(
                                      item.statusName,
                                      colorCode: item.statusColor,
                                      borderRadius: 5,
                                    )
                                  ],
                                ),
                              ),
                              IconWithText(
                                ' ${item.WarehouseName}',
                                boldText: item.WarehouseCode.hasValue
                                    ? ' ( ${item.WarehouseCode ?? ''} )'
                                    : '',
                                icon: FontAwesome.warehouse_solid,
                                iconSize: 13,
                              ),
                              IconWithText(
                                orderNo,
                                visible: orderNo.hasValue,
                                icon: FontAwesome.hashtag_solid,
                                iconColor: Colors.black,
                                padding: EdgeInsets.zero,
                              ),
                              IconWithText(
                                orderName,
                                visible: orderName.hasValue,
                                icon: Icons.person,
                                padding: EdgeInsets.zero,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

searchInTransactions() {
  return Get.bottomSheet(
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
                    Get.back();
                    pvController.text = '';
                    _controller.clearSearch();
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
                    Get.back();
                    _controller.inventoriesSearch();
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonDropDown(
                      label: 'Warehouse:',
                      dropDownElements: _controller.warehouseList,
                      value: _controller.inventorySearch.value.WarehouseID,
                      onChanged: (newvalue) {
                        _controller.inventorySearch.value.WarehouseID =
                            newvalue.Id;
                      },
                    ),
                    CommonDateTimePicker(
                        label: 'From Date:',
                        time: false,
                        value: _controller.inventorySearch.value.InventoryDate,
                        onChanged: (DateTime? newdate) {
                          _controller.inventorySearch.value.InventoryDate =
                              newdate;
                        }),
                    CommonDateTimePicker(
                        label: 'To Date:',
                        time: false,
                        value:
                            _controller.inventorySearch.value.InventoryToDate,
                        onChanged: (DateTime? newdate) {
                          _controller.inventorySearch.value.InventoryDate =
                              newdate;
                        }),
                    CommonTextField(
                      label: 'Customer/Vendor Name:',
                      value: _controller.inventorySearch.value.CustomerName,
                      onChanged: (String? value) {
                        _controller.inventorySearch.value.CustomerName = value;
                      },
                    ),
                    CommonTextField(
                      label: 'MO/PO/CO/Receipt/InvNo:',
                      value: _controller.inventorySearch.value.InvoiceNo,
                      onChanged: (String? value) {
                        _controller.inventorySearch.value.InvoiceNo = value;
                      },
                    ),
                    CommonDropDown(
                      label: 'Category:',
                      dropDownElements: _controller.categoryList,
                      value:
                          _controller.inventorySearch.value.ProductCategoryId,
                      onChanged: (newvalue) {
                        _controller.inventorySearch.value.ProductCategoryId =
                            newvalue.Id;
                      },
                    ),
                    CommonDropDown(
                      label: 'Serial Number',
                      dropDownElements: _controller.serialList,
                      value:
                          '${_controller.inventorySearch.value.SerialNumberStatus ?? -1}',
                      onChanged: (newvalue) {
                        _controller.inventorySearch.value.SerialNumberStatus =
                            int.tryParse(newvalue.Id) ?? -1;
                      },
                    ),
                    CommonDropDown(
                      label: 'Status',
                      dropDownElements: _controller.filterStatusList,
                      value:
                          '${_controller.inventorySearch.value.InventoryStatus ?? -1}',
                      onChanged: (newvalue) {
                        _controller.inventorySearch.value.InventoryStatus =
                            int.tryParse(newvalue.Id) ?? -1;
                      },
                    ),
                    CommonTextField(
                      label: 'Product Variant:',
                      controller: pvController,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          onPressed: () {
                            _controller.inventorySearch.value.ProductVariantId =
                                null;
                            pvController.text = '';
                          },
                          icon: const Icon(Icons.close),
                        ),
                      ),
                      onTap: () async {
                        Product_Variant_Data_MP item =
                            await Get.to(() => SearchProductVariant());

                        _controller.inventorySearch.value.ProductVariantId =
                            item.ProductVariantId;
                        pvController.text = item.ProductName ?? '';
                        _controller.inventorySearch.refresh();
                      },
                    )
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

class SearchProductVariant extends StatelessWidget {
  final Rx<TextEditingController> quickSearchProducts =
      TextEditingController().obs;
  final RxBool isPVLoading = false.obs;

  SearchProductVariant({super.key});
  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Obx(
        () {
          return Scaffold(
            appBar: commonAppBar(
              'Product Variant',
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(kToolbarHeight),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey[100]!,
                        width: 1.0,
                      ),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  height: kToolbarHeight,
                  child: TextFormField(
                    autofocus: true,
                    controller: quickSearchProducts.value,
                    textAlignVertical: TextAlignVertical.bottom,
                    maxLines: 1,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    onChanged: (textValue) async {
                      KIsLoading.value = true;

                      if (textValue.length >= 3) {
                        await _controller
                            .searchProductVariant(textValue.toString());
                      } else if (textValue.isEmpty) {
                        _controller.productVariantList.clear();
                        await _controller
                            .searchProductVariant(textValue.toString());
                      }
                      KIsLoading.value = false;
                      _controller.update();
                    },
                    decoration: InputDecoration(
                      fillColor: Colors.grey[100],
                      filled: true,
                      hintText: 'Search Products using 3 characters',
                      prefixIcon: Icon(
                        FontAwesome.magnifying_glass_solid,
                        color: Colors.grey[500],
                      ),
                      suffixIcon: Obx(
                        () => (quickSearchProducts.value.text == '')
                            ? const SizedBox()
                            : GestureDetector(
                                child: Icon(
                                  FontAwesome.xmark_solid,
                                  color: Colors.grey[500],
                                ),
                                onTap: () async {
                                  quickSearchProducts.value.text = '';

                                  _controller.productVariantList.clear();
                                  await _controller.searchProductVariant('');
                                  _controller.update();
                                },
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            body: KIsLoading.value
                ? Container()
                : _controller.productVariantList.isEmpty
                    ? const Center(
                        child: Text('No Records Found'),
                      )
                    : SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: _controller.productVariantList.length,
                            itemBuilder: (BuildContext context, int index) {
                              var item = _controller.productVariantList[index];
                              return GestureDetector(
                                onTap: () {
                                  Get.back(result: item);
                                },
                                child: Card(
                                  shape: stCardShapeMini,
                                  child: ListTile(
                                    leading: const Icon(
                                      FontAwesome.cube_solid,
                                      color: Colors.blue,
                                    ),
                                    title: Text(
                                      item.ProductName ?? '',
                                      maxLines: 5,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
          );
        },
      ),
    );
  }
}

class StaticInventoryDetails extends StatefulWidget {
  const StaticInventoryDetails({super.key});

  @override
  State<StaticInventoryDetails> createState() => _StaticInventoryDetailsState();
}

class _StaticInventoryDetailsState extends State<StaticInventoryDetails> {
  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Inventory Details'),
        body: Obx(() {
          var inventoryVM = _controller.invDetails.value.InventoryViewModel ??
              InventoryViewModelVM();
          var action = _controller.action.value;
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              children: [
                Card(
                  shape: stCardShape,
                  elevation: 5,
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconWithText(
                        _controller.inventoryHeader.value,
                        style:
                            const TextStyle(color: Colors.blue, fontSize: 20),
                        padding: const EdgeInsets.fromLTRB(5, 10, 5, 5),
                      ),
                      const Divider(
                        color: Colors.blue,
                        thickness: 2,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Table(
                          children: [
                            TableRow(children: [
                              const IconWithText(
                                'Receipt Number:',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                              Text(
                                  '${inventoryVM.ReceiptNumber ?? ''}${(inventoryVM.InventoryNo ?? '') == 0 ? "" : inventoryVM.InventoryNo ?? ''}'),
                            ]),
                            TableRow(children: [
                              const IconWithText(
                                'Warehouse:',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                              Text(inventoryVM.WarehouseName ?? ''),
                            ]),
                            TableRow(children: [
                              const IconWithText(
                                'Date:',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                              Text(GetDateInFormat(inventoryVM.InventoryDate,
                                  showDateTime: true)),
                            ]),
                            if (action == 'Remove' ||
                                action == 'Book' ||
                                action == 'Release' ||
                                action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Customer Name:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.CustomerName ?? ''),
                              ]),
                            if (action == 'Return')
                              TableRow(children: [
                                const IconWithText(
                                  'Customer/Vendor Name:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.CustomerName ?? ''),
                              ]),
                            if (action == 'Book')
                              TableRow(children: [
                                const IconWithText(
                                  'CO Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.CoOrderNumber ?? ''),
                              ]),
                            if (action == 'Book')
                              TableRow(children: [
                                const IconWithText(
                                  'MO Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.MONumber ?? ''),
                              ]),
                            if (action == 'Remove' ||
                                action == 'Add' ||
                                action == 'Return' ||
                                action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Invoice Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.InvoiceNo ??
                                    inventoryVM.PONumber ??
                                    ''),
                              ]),
                            if (action == 'Remove' ||
                                action == 'Add' ||
                                action == 'Return' ||
                                action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Invoice Date:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(GetDateInFormat(inventoryVM.InvoiceDate ??
                                    inventoryVM.PODate)),
                              ]),
                            if (action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'Vendor Name:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.SearchCompanyName ?? ''),
                              ]),
                            if (action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'PO/Bill Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.PoOrderNumber ?? ''),
                              ]),
                            if (action == 'Remove' || action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'LR #:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.LRNumber ?? ''),
                              ]),
                            if (action == 'Remove' || action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'Insurance Company:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.InsuranceCompany ?? ''),
                              ]),
                            if (action == 'Remove' || action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'Insurance No:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.InsuranceNo ?? ''),
                              ]),
                            if (action == 'Remove')
                              TableRow(children: [
                                const IconWithText(
                                  'Delivery Type:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.DeliveryType ?? ''),
                              ]),
                            if (action == 'Add' || action == 'Remove')
                              TableRow(children: [
                                const IconWithText(
                                  'E-Way Bill:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.EwayBill ?? ''),
                              ]),
                            if (action == 'Remove' ||
                                action == 'Add' ||
                                action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Vehicle Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.VehicalNumber ?? ''),
                              ]),
                            if (action == 'Remove' ||
                                action == 'Add' ||
                                action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Driver Name:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.DriverName ?? ''),
                              ]),
                            if (action == 'Remove' || action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Driver Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.DriverNumber ?? ''),
                              ]),
                            if (action == 'Remove')
                              TableRow(children: [
                                const IconWithText(
                                  'Transportation Terms:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.TransportationTermsString ??
                                    ''),
                              ]),
                            if (action == 'Remove')
                              TableRow(children: [
                                IconWithText(
                                  'Transporter $kLabelGSTNumber:',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.TransporterGSTNo ?? ''),
                              ]),
                            if (action == 'Remove' || action == 'Move')
                              TableRow(children: [
                                const IconWithText(
                                  'Freight :',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.Freight ?? ''),
                              ]),
                            if (action == 'Remove')
                              TableRow(children: [
                                const IconWithText(
                                  'Transporter Name:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.TransporterGSTNo ?? ''),
                              ]),
                            if (action == 'Remove')
                              TableRow(children: [
                                const IconWithText(
                                  'Packaging Type :',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.PackagingType ?? ''),
                              ]),
                            if (action == 'Remove' || action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'Reference Number:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.ReferenceNumber ?? ''),
                              ]),
                            if (action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'Receipt No:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.TransferReceiptNo ?? ''),
                              ]),
                            if (action == 'Add')
                              TableRow(children: [
                                const IconWithText(
                                  'Contractor:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.ContractorName ?? ''),
                              ]),
                            //commented due to not found in inventory.html in master
                            // TableRow(children: [
                            //   const IconWithText(
                            //     'ETA:',
                            //     style: TextStyle(
                            //         fontWeight: FontWeight.bold,
                            //         color: Colors.black),
                            //   ),
                            //   Text(GetDateInFormat(inventoryVM.ETA,
                            //       showDateTime: true)),
                            // ]),
                            if (KTenantCode.toLowerCase() == 'photovoltaic' &&
                                action == 'Remove')
                              TableRow(children: [
                                const IconWithText(
                                  'Tracking Link :',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Visibility(
                                  visible: inventoryVM.TrackingLink.hasValue,
                                  child: GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () async {
                                        try {
                                          var url = Uri(
                                              path: inventoryVM.TrackingLink,
                                              scheme: 'url');
                                          await launchUrl(url,
                                              mode: LaunchMode
                                                  .externalApplication);
                                        } catch (ex) {
                                          showToastMessage(
                                              'Opps! Error occure while openig URL');
                                        }
                                      },
                                      child: Text(
                                        inventoryVM.TrackingLink ?? '',
                                        style: TextStyle(
                                            color: Colors.blue.shade300),
                                      )),
                                ),
                              ]),
                            if (action == 'Return')
                              TableRow(children: [
                                const IconWithText(
                                  'Reason :',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.ProductReason ?? ''),
                              ]),
                            if (action == 'Remove' ||
                                action == 'Add' ||
                                action == 'Return' ||
                                action == 'StockRemove' ||
                                action == 'Open')
                              TableRow(children: [
                                const IconWithText(
                                  'Reason / Remark:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(inventoryVM.Reason ?? ''),
                              ]),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  elevation: 5,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    width: double.maxFinite,
                    child: const Text(
                      'Products',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                ),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _controller.productList.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    var item = _controller.productList[index];
                    Color barCodeColor = Colors.red;
                    if (item.TotalProductSerial.value == 0) {
                      barCodeColor = Colors.red;
                    } else if (item.Quantity.value >
                        item.TotalProductSerial.value) {
                      barCodeColor = Colors.orangeAccent;
                    } else if (item.Quantity.value <=
                        item.TotalProductSerial.value) {
                      barCodeColor = Colors.greenAccent;
                    }
                    String adjustmentName = 'Qty'.tr;
                    if (_controller.action.string == 'Open') {
                      adjustmentName = 'Opening Stock'.tr;
                    } else if (_controller.action.string == 'Add') {
                      adjustmentName = 'Receive Qty'.tr;
                    } else if (_controller.action.string == 'Book') {
                      adjustmentName = 'Book Qty'.tr;
                    } else if (_controller.action.string == 'Release') {
                      adjustmentName = 'Release Qty'.tr;
                    } else if (_controller.action.string == 'Remove') {
                      adjustmentName = 'Dispatch Qty'.tr;
                    } else if (_controller.action.string == 'Consume') {
                      adjustmentName = 'Consume Qty'.tr;
                    } else if (_controller.action.string == 'Return') {
                      adjustmentName = 'Return Qty'.tr;
                    } else if (_controller.action.string == 'StockRemove') {
                      adjustmentName = 'Remove Qty'.tr;
                    }

                    return Card(
                      shape: stCardShape,
                      elevation: 5,
                      margin: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.Name ?? '',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 17),
                            ),
                            IconWithText(
                              item.ProductCategory ?? '',
                              padding: EdgeInsets.zero,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 8.0, right: 8, top: 0),
                              child: Table(
                                children: [
                                  const TableRow(children: [
                                    SizedBox(height: 8),
                                    SizedBox(height: 8),
                                  ]),
                                  TableRow(children: [
                                    IconWithText(
                                      '${'Warehouse'.tr} ${'Location'.tr}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black),
                                    ),
                                    Text(item.WarehouseLocationName ?? ''),
                                  ]),
                                  if (_controller.action.string != 'Release')
                                    TableRow(children: [
                                      IconWithText(
                                        'Current Stock'.tr,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text(
                                        '${item.CurrentStock ?? 0} ${item.ProductUom ?? ''}',
                                        style: TextStyle(
                                            color: (item.CurrentStock ?? 0) > 0
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ]),
                                  TableRow(children: [
                                    IconWithText(
                                      'Total Booked Stock'.tr,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black),
                                    ),
                                    Text(
                                        '${item.BookedStock ?? 0} ${item.ProductUom ?? ''}'),
                                  ]),
                                  if (_controller.action.string == 'Remove')
                                    TableRow(children: [
                                      IconWithText(
                                        'Booked Stock'.tr,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text(
                                          '${item.TotalOrderBookStock ?? 0} ${item.ProductUom ?? ''}'),
                                    ]),
                                  if (_controller.action.string == 'Return')
                                    TableRow(children: [
                                      const IconWithText(
                                        'Received/Dispatched Qty',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text(
                                          '${item.TotalOrderQty ?? 0} ${item.ProductUom ?? ''}'),
                                    ]),
                                  if (_controller.action.string == 'Return')
                                    TableRow(children: [
                                      const IconWithText(
                                        'Total Return Qty',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text(
                                          '${item.TotalAdjustmentQty ?? 0} ${item.UnitConversionUOM ?? ''}'),
                                    ]),
                                  TableRow(children: [
                                    IconWithText(
                                      adjustmentName,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black),
                                    ),
                                    Text(
                                        '${item.Adjustment ?? 0} ${item.UnitConversionUOM ?? ''}'),
                                  ]),
                                  if (_controller.action.string == 'Open' ||
                                      _controller.action.string == 'Add')
                                    TableRow(children: [
                                      IconWithText(
                                        'Price'.tr,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text('${item.ReceivedPrice ?? '-'} '),
                                    ]),
                                  if (_controller.action.string == 'Open' ||
                                      _controller.action.string == 'Add')
                                    TableRow(children: [
                                      IconWithText(
                                        'Customer Warranty'.tr,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text(item.CustomerWarranty ?? ''),
                                    ]),
                                  if (_controller.action.string == 'Open' ||
                                      _controller.action.string == 'Add')
                                    TableRow(children: [
                                      IconWithText(
                                        'Company Warranty'.tr,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text(item.CompanyWarranty ?? ''),
                                    ]),
                                  if (_controller.action.string == 'Return' ||
                                      _controller.action.string == 'Remove')
                                    TableRow(children: [
                                      const IconWithText(
                                        'Batch',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      Text('${item.BatchType ?? 0}'),
                                    ]),
                                  if (item.IsForTrackSerialNo ?? false)
                                    TableRow(children: [
                                      IconButton(
                                        onPressed: () async {
                                          _controller.onBarcodeTap(item);
                                        },
                                        icon: Icon(
                                          LineAwesome.barcode_solid,
                                          color: barCodeColor,
                                        ),
                                      ),
                                      const SizedBox.shrink(),
                                    ]),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    return null;
                  },
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class MaterialRequisitionHistory extends StatelessWidget {
  const MaterialRequisitionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Material Requisitions'),
        body: Obx(
          () {
            if (_controller.mRTransactionList.isEmpty) {
              return const Center(child: Text('No Records Found'));
            }
            return ListView.builder(
              shrinkWrap: true,
              itemCount: _controller.mRTransactionList.length,
              itemBuilder: (BuildContext context, int index) {
                MRTransactionList item = _controller.mRTransactionList[index];
                return InkWell(
                  onTap: () async {
                    log(KBasicInfoId.value);
                    var kBasicInfoId = KBasicInfoId.value;
                    await Get.to(() => const ViewMaterialRequisition(),
                        arguments: {'Id': item.Id});
                    KBasicInfoId.value = kBasicInfoId;
                  },
                  child: Card(
                    elevation: 5,
                    shape: stCardShape,
                    margin: const EdgeInsets.fromLTRB(8, 5, 8, 2),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonOrderNoAndDateWidget(
                            orderNo: item.MaterialRequisitionPrefixNo.value,
                            orderDateString: item.RequestedDate,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: IconWithText(
                                  item.RequestedBy,
                                  icon: FontAwesome.user_large_solid,
                                  iconSize: 12,
                                  padding: stPaddingZero,
                                ),
                              ),
                              StatusWidget(
                                item.StatusName,
                                colorCode: item.ColorCode,
                                borderRadius: 5,
                              )
                            ],
                          ),
                          IconWithText(
                            item.WarehouseName,
                            iconSize: 12,
                            visible: item.WarehouseName.hasValue,
                            icon: FontAwesome.warehouse_solid,
                          ),
                          IconWithText(
                            'Approved by ${item.ApprovedBy ?? 'N/A'} ',
                            iconColor: Colors.grey,
                            iconSize: 10,
                            icon: FontAwesome.user_check_solid,
                            customSpace: '  ',
                            padding: stPaddingZero,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: header5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
