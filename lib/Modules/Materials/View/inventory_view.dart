import 'dart:convert';

import 'package:data_table_2/data_table_2.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Materials/View/inventory_transaction_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../Others/app_routes.dart';
import '../Controller/inventory_controller.dart';

late InventoryController _controller;

class InventoryOperation extends StatefulWidget {
  const InventoryOperation({super.key});

  @override
  State<InventoryOperation> createState() => _InventoryOperationState();
}

class _InventoryOperationState extends State<InventoryOperation> {
  @override
  void initState() {
    _controller = Get.put(InventoryController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Materials'.tr),
        body: Obx(() {
          return Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Column(
              children: [
                Visibility(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder',
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0)),
                    margin:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconWithText(
                            _controller.projectNo,
                            padding: stPaddingZero,
                            icon: FontAwesome.hashtag_solid,
                            iconColor: Colors.grey,
                            iconSize: 12,
                            customSpace: ' ',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: header4),
                          ),
                          const SizedBox.square(
                            dimension: 10,
                          ),
                          Flexible(
                            child: IconWithText(
                              _controller.projectOwner,
                              icon: FontAwesome.user_large_solid,
                              padding: stPaddingZero,
                              iconColor: Colors.blue,
                              iconSize: 12,
                              customSpace: ' ',
                              style: const TextStyle(
                                  color: Colors.blue, fontSize: header4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder',
                  onTap: () async {
                    await _controller.getBillingInventoryById();

                    Get.to(() => const StaticBOQ());
                  },
                  text: 'B.O.Q.',
                  icon: FontAwesome.list_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible: ((hasRights('INVEN_BASIC', 'VIEW') ||
                              hasRole('Administrator')) ||
                          _controller.projectNo.hasValue) &&
                      _controller.parentModuleName.value == 'Inventory',
                  onTap: () async {
                    Get.to(
                      () => const InvTranscationMainScreen(),
                      arguments: {
                        'InventoryHistoryType': 'Inventory',
                        'OrderDetails': _controller.order.toJson(),
                      },
                    );
                  },
                  text: 'Inventory Transactions',
                  icon: FontAwesome.clock_rotate_left_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder',
                  onTap: () async {
                    Get.to(
                      () => const InvTranscationMainScreen(),
                      arguments: {
                        'InventoryHistoryType': 'ProjectInventory',
                        'OrderDetails': _controller.order.toJson(),
                      },
                    );
                  },
                  text: 'Inventory Transactions',
                  icon: FontAwesome.clock_rotate_left_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder' &&
                          (hasRights('MATERIALREQ_BASIC', 'VIEW') ||
                              hasRole('Administrator')) &&
                          isModuleVisible('MATERIALREQ_BASIC'),
                  onTap: () {
                    Get.to(
                      () => const InvTranscationMainScreen(),
                      arguments: {
                        'InventoryHistoryType': 'MaterialRequisition',
                        'OrderDetails': _controller.order.toJson(),
                      },
                    );
                  },
                  text: 'Material Requisition Transactions',
                  icon: FontAwesome.clock_rotate_left_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder' &&
                          (hasRights('MATERIALREQ_BASIC', 'VIEW') ||
                              hasRole('Administrator')) &&
                          isModuleVisible('MATERIALREQ_BASIC'),
                  onTap: () {
                    _controller.goToMRDetails();
                  },
                  text: 'Material Requisition',
                  icon: FontAwesome.plus_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  // visible:
                  //     _controller.parentModuleName.value == 'CustomerOrder',
                  onTap: () {
                    Get.to(() => const ReceiveMaterial());
                  },
                  text: 'Receive',
                  icon: FontAwesome.truck_arrow_right_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value != 'CustomerOrder',
                  onTap: () async {
                    KProjectId.value = '';
                    _controller.receiveMaterialBy = 'Inventory';
                    Map map = {
                      'Operation': 'Dispatch',
                      'ReceiveByType': 'Inventory',
                    };
                    await Get.toNamed(Routes.InventoryDetails, arguments: map);
                    KIsLoading.value = false;
                    _controller.receiveMaterialBy = '';
                  },
                  text: 'Dispatch',
                  icon: FontAwesome.truck_moving_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder',
                  onTap: () {
                    _controller.goToConsumeDetails();
                  },
                  text: 'Consume',
                  icon: FontAwesome.minus_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder' &&
                          !_controller.isSiteWHAvailable.value,
                  onTap: () {
                    _controller.goToReturnDetails();
                  },
                  text: 'Return',
                  icon: FontAwesome.minus_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible:
                      _controller.parentModuleName.value == 'CustomerOrder' &&
                          _controller.isSiteWHAvailable.value,
                  onTap: () {
                    _controller.goToReturnNTransfterDetails();
                  },
                  text: 'Return/Transfer',
                  icon: Icons.undo,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
                CommonCardWithLeadingIcon(
                  visible: _controller.parentModuleName.value == 'Inventory' &&
                      (hasRights('QCINWARD_BASIC_INFO', 'VIEW') ||
                          hasRole('Administrator')) &&
                      isModuleVisible('QCINWARD_BASIC_INFO'),
                  onTap: () {
                    Get.toNamed(Routes.QCInward);
                  },
                  text: 'QC Inward',
                  icon: FontAwesome.check_solid,
                  iconColor: Colors.grey,
                  setpratorColor: Colors.grey,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

final checkProjectKey = GlobalKey<FormBuilderState>();

class ReceiveMaterial extends StatefulWidget {
  const ReceiveMaterial({super.key});

  @override
  State<ReceiveMaterial> createState() => _ReceiveMaterialState();
}

class _ReceiveMaterialState extends State<ReceiveMaterial> {
  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Receive Material'),
        body: FormBuilder(
          key: checkProjectKey,
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              if (_controller.parentModuleName.value == 'Inventory')
                Card(
                  margin: const EdgeInsets.all(8.0),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ProjectDropdown(
                      dropDownElements: _controller.invProjectList,
                      value: KProjectId.value,
                      onChanged: (value) {
                        if (value != null) {
                          KProjectId.value = value['Id'];
                        }
                      },
                      onClear: () {
                        KProjectId.value = '';
                      },
                      directValidate: true,
                      validator: (val) {
                        if (KProjectId.isEmpty) {
                          return 'Please Select Project ..';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              CommonCardWithLeadingIcon(
                onTap: () async {
                  _controller.receiveMaterialBy = 'Purchase Order';
                  await _controller.searchReceiveMaterial();
                  await Get.to(() => const ReceiveFromPO());
                  KIsLoading.value = false;
                  _controller.receiveMaterialBy = '';
                  KProjectId.value = '';
                },
                text: 'Receive From PO',
                icon: FontAwesome.cart_shopping_solid,
                iconColor: Colors.grey,
                setpratorColor: Colors.grey,
              ),
              CommonCardWithLeadingIcon(
                onTap: () async {
                  if (checkProjectKey.currentState!.validate()) {
                    _controller.receiveMaterialBy = 'Challan';
                    await _controller.searchReceiveMaterial();
                    await Get.to(() => const ReceiveFromPO());
                    KIsLoading.value = false;

                    _controller.receiveMaterialBy = '';
                  }
                },
                text: 'Receive From DCN',
                icon: FontAwesome.truck_solid,
                iconColor: Colors.grey,
                setpratorColor: Colors.grey,
              ),
              CommonCardWithLeadingIcon(
                visible: _controller.parentModuleName.value == 'Inventory',
                onTap: () async {
                  KProjectId.value = '';
                  _controller.receiveMaterialBy = 'Inventory';
                  Map map = {
                    'Operation': 'Receive',
                    'ReceiveByType': 'Inventory',
                  };
                  await Get.toNamed(Routes.InventoryDetails, arguments: map);
                  KIsLoading.value = false;
                  _controller.receiveMaterialBy = '';
                },
                text: 'Receive From Inventory',
                icon: FontAwesome.copy,
                iconColor: Colors.grey,
                setpratorColor: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReceiveFromPO extends StatefulWidget {
  const ReceiveFromPO({super.key});

  @override
  State<ReceiveFromPO> createState() => _ReceiveFromPOState();
}

class _ReceiveFromPOState extends State<ReceiveFromPO> {
  final TextEditingController _textcontroller = TextEditingController();
  // final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('${_controller.receiveMaterialBy} Receive'),
        body: Obx(() {
          return Column(
            children: [
              Card(
                shape: stCardShape,
                elevation: 5,
                margin: const EdgeInsets.all(10),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FormBuilder(
                    // key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${_controller.receiveMaterialBy} #',
                            style: const TextStyle(color: Colors.blue)),
                        TextFormField(
                          controller: _textcontroller,
                          // validator: ((value) {
                          //   if (IsNullOrEmpty(value)) {
                          //     return 'Enter ${_controller.receiveMaterialBy} Number';
                          //   }
                          //   return null;
                          // }),
                          onFieldSubmitted: (String output) async {
                            await _controller.searchReceiveMaterial(
                                number: output);
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: OverflowBar(
                            alignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                  onPressed: () async {
                                    // if (_formKey.currentState!.validate()) {
                                    await _controller.searchReceiveMaterial(
                                        number: _textcontroller.text);
                                    // }
                                  },
                                  icon: const Icon(
                                    FontAwesome.magnifying_glass_solid,
                                    size: 15,
                                  ),
                                  label: const Text('Search')),
                              ElevatedButton.icon(
                                  onPressed: () {
                                    _textcontroller.text = '';
                                    _controller.searchReceiveMaterial();
                                  },
                                  icon: const Icon(
                                    FontAwesome.x_solid,
                                    size: 15,
                                  ),
                                  label: const Text('Clear')),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              if (_controller.challanAndPOList.isEmpty)
                Card(
                  shape: stCardShapeMini,
                  elevation: 5,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    child: Text('No Records Found'.tr),
                  ),
                )
              else
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      await _controller.searchReceiveMaterial(
                          number: _textcontroller.text);
                    },
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _controller.challanAndPOList.length,
                      itemBuilder: (BuildContext context, int index) {
                        var item = _controller.challanAndPOList[index];
                        return GestureDetector(
                          onTap: () async {
                            // #region when Challan Selected
                            if (_controller.receiveMaterialBy == 'Challan') {
                              var map = {
                                'Operation': 'Receive',
                                'Id': item.SalesOrderID ?? '',
                                'ChalanData': item,
                                'ReceiveByType': 'Challan',
                              };

                              await Get.toNamed(Routes.InventoryDetails,
                                  arguments: map);
                              await _controller.searchReceiveMaterial(
                                  number: _textcontroller.text);
                            }
                            // #endregion

                            // #region when Purchase Order Selected
                            else if (_controller.receiveMaterialBy ==
                                'Purchase Order') {
                              Map map = {
                                'Operation': 'Receive',
                                'Id': item.Id ?? '',
                                'ReceiveByType': 'PurchaseOrder',
                                'PONumber': item.PoOrderNumber1 ?? '',
                                'POName': item.VendorName ?? '',
                              };
                              //check if this is empty then the routing is from the Inventory Page
                              var checkId = _controller.checkAndReturnId();
                              if (item.SalesOrderID == checkId ||
                                  checkId.isEmpty) {
                                if (checkId.isEmpty) {
                                  //Check for Project No if not then assigned form the PO selected
                                  KProjectId.value = item.SalesOrderID.value;
                                }
                                await Get.toNamed(Routes.InventoryDetails,
                                    arguments: map);
                                if (checkId.isEmpty) {
                                  //remove the temporary selectd Project for the PO inward transaction
                                  KProjectId.value = '';
                                }
                                await _controller.searchReceiveMaterial(
                                    number: _textcontroller.text);
                              } else if (item.SalesOrderID.isEmpty &&
                                  item.ReferenceNumber.isEmpty) {
                                showAlertDialog(
                                  'Confirmation',
                                  'This Purchase Order is not mapped with this Project are you still want to continue?',
                                  onConfirm: () async {
                                    await _controller.mapPurchaseOrderWithPO(
                                        item.Id!, map);
                                    await _controller.searchReceiveMaterial(
                                        number: _textcontroller.text);
                                  },
                                  confirmColor: Colors.red,
                                );
                              } else {
                                showToastMessage(
                                    'This Purchase Order Is Mapped With Another Project');
                              }
                            }

                            // #endregion
                          },
                          child: Card(
                            shape: stCardShapeMini,
                            elevation: 5,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: Container(
                                decoration: BoxDecoration(
                                  // borderRadius: const BorderRadius.only(
                                  //   topLeft: Radius.circular(5),
                                  //   bottomLeft: Radius.circular(5),
                                  // ),
                                  border: Border(
                                    left: BorderSide(
                                      width: 5,
                                      color: item.SalesOrderID.isEmpty
                                          ? HexColor('grey')
                                          : HexColor('green'),
                                    ),
                                  ),
                                ),
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (_controller.receiveMaterialBy ==
                                        'Challan')
                                      CommonOrderNoAndDateWidget(
                                        orderNo:
                                            '${item.ReceiptNumber}${item.InventoryNo}',
                                        orderDate: item.InventoryDate,
                                      ),
                                    if (_controller.receiveMaterialBy ==
                                        'Challan')
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          IconWithText(
                                            item.DriverName ?? '',
                                            icon: FontAwesome.truck_solid,
                                            customSpace: '  ',
                                            iconSize: 12,
                                          ),
                                        ],
                                      ),
                                    if (_controller.receiveMaterialBy ==
                                        'Purchase Order')
                                      CommonOrderNoAndDateWidget(
                                        orderNo: item.PoOrderNumber1 ?? '',
                                        orderDate: item.InventoryDate,
                                      ),
                                    if (_controller.receiveMaterialBy ==
                                        'Purchase Order')
                                      IconWithText(
                                        item.VendorName ?? '',
                                        icon: FontAwesome.user_large_solid,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                        padding: stPaddingBottom5,
                                        iconSize: 12,
                                      ),
                                    commonConvertedOrderNumberCard(
                                      show: true,
                                      orderNumber: item.CoOrderNumber1,
                                      orderName: item.CustomerName,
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
                ),
            ],
          );
        }),
      ),
    );
  }
}

class StaticBOQ extends StatefulWidget {
  const StaticBOQ({super.key});

  @override
  State<StaticBOQ> createState() => _StaticBOQState();
}

DataColumn2 header(final String text, {final double? fixedWidth}) {
  return DataColumn2(
    fixedWidth: fixedWidth,
    label: Text(
      text,
      overflow: TextOverflow.clip,
      textAlign: TextAlign.center,
      maxLines: 2,
    ),
  );
}

class _StaticBOQState extends State<StaticBOQ> {
  List<DataColumn2> columns = [];
  generateDynamicHeaders() {
    // const DataColumn2(label: Text('#'), fixedWidth: 20),
    columns.add(header('Product Variant', fixedWidth: 200));
    columns.add(header('Required Qty'));
    columns.add(header('Product\n Category', fixedWidth: 150));
    columns.add(header('Status'));
    // columns.add(header('Available\n Qty'));
    if (((hasRights('MATERIALREQ_BASIC', 'VIEW') || hasRole('Administrator')) &&
        (isModuleVisible('MATERIALREQ_BASIC')))) {
      columns.add(header('MR\n Requested Qty'));
    }
    if (((hasRights('PURCHASEREQUISITION_BASIC', 'VIEW') ||
            hasRole('Administrator')) &&
        (isModuleVisible('PURCHASEREQUISITION_BASIC')))) {
      columns.add(header('PR\n Requested Qty'));
    }
    if (kOrderType == 'CustomerOrder' &&
        (isModuleVisible('VENDOR__DETAILS') ||
            isModuleVisible('PURC_BASIC') ||
            isModuleVisible('BILL_BASIC') ||
            isModuleVisible('RFQ_Details'))) {
      columns.add(header('Purchased Qty'));
    }
    // if (kOrderType == 'CustomerOrder' &&
    //     (isModuleVisible('VENDOR__DETAILS') ||
    //         isModuleVisible('PURC_BASIC') ||
    //         isModuleVisible('BILL_BASIC') ||
    //         isModuleVisible('RFQ_Details'))) {
    //   columns.add(header('Pending\n to Purchase'));
    // }
    columns.add(header('PO Received Qty'));
    columns.add(header('Consume Qty'));
    columns.add(header('Returned Qty'));
    if (kOrderType == 'CustomerOrder' && isModuleVisible('RFQ_Details')) {
      columns.add(header('RFQ Qty'));
    }
    columns.add(header('Booked Qty'));
    columns.add(header('Dispatched Qty'));
    columns.add(header('Pending Qty'));
    columns.add(header('Total Used\n Qty'));
    // Add more columns as needed
  }

  List<DataRow> rows = [];

  int quarterTurns = 0;
  @override
  void initState() {
    generateDynamicHeaders();
    for (BillingInventoryViewModel item in _controller.inventoryDetails) {
      String status = item.StatusName.value;
      if (status.isEmpty) {
        status = 'Pending';
      }
      if (item.IsaGroup == true) {
        rows.add(
          DataRow(
            cells: [
              // const DataCell(Text('')),
              DataCell(Text(
                item.GroupName.value,
                style: const TextStyle(
                    color: Colors.blue, fontWeight: FontWeight.bold),
              )),
              ...List.generate(
                  columns.length - 1, (index) => const DataCell(Text(''))),
            ],
          ),
        );
      } else {
        var receiveQty =
            '${(item.Quantity.value).toStringAsFixed(item.UOMDecimalPoint.value)} ${item.UnitOfMeasurementstring.value}';
        List<DataCell> addrowList = [];
        // //index
        // addrowList.add(DataCell(Text((item.Index.value + 1).string)));
        //Product Name
        addrowList.add(
          DataCell(Row(
            children: [
              Expanded(
                child: Wrap(
                  children: [
                    Text(
                      item.ProductName.value,
                      style: const TextStyle(fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              if (!IsNullOrEmpty(item.ItemDescription))
                IconButton(
                  onPressed: () async {
                    showRemarkPopup(item.ItemDescription ?? 'NA');
                  },
                  icon: const Icon(
                    FontAwesome.comment_dots,
                    size: 15,
                    color: Colors.green,
                  ),
                ),
            ],
          )),
        );
        // required Qty
        addrowList.add(DataCell(Text(receiveQty)));
        //Product Category
        addrowList.add(DataCell(Text(item.ProductCategory.value)));

        //status
        addrowList.add(DataCell(StatusWidget(
          status,
          color: GetStatusColor(status),
        )));
        // //available Qty
        // addrowList.add(
        //     DataCell(Text((0.00).toStringAsFixed(item.UOMDecimalPoint.value))));

        if (((hasRights('MATERIALREQ_BASIC', 'VIEW') ||
                hasRole('Administrator')) &&
            (isModuleVisible('MATERIALREQ_BASIC')))) {
          //MR Requested Qty
          addrowList.add(DataCell(Text(item.RequestedQty.value
              .toStringAsFixed(item.UOMDecimalPoint.value))));
        }
        if (((hasRights('PURCHASEREQUISITION_BASIC', 'VIEW') ||
                hasRole('Administrator')) &&
            (isModuleVisible('PURCHASEREQUISITION_BASIC')))) {
          // Pr Requested Qty
          addrowList.add(DataCell(Text(
              item.PRQty.value.toStringAsFixed(item.UOMDecimalPoint.value))));
        }
        if (kOrderType == 'CustomerOrder' &&
            (isModuleVisible('VENDOR__DETAILS') ||
                isModuleVisible('PURC_BASIC') ||
                isModuleVisible('BILL_BASIC') ||
                isModuleVisible('RFQ_Details'))) {
          //Purchased Qty
          addrowList.add(DataCell(Text(item.TotalPurchaseQuantity.value
              .toStringAsFixed(item.UOMDecimalPoint.value))));
        }
        // if (kOrderType == 'CustomerOrder' &&
        //     (isModuleVisible('VENDOR__DETAILS') ||
        //         isModuleVisible('PURC_BASIC') ||
        //         isModuleVisible('BILL_BASIC') ||
        //         isModuleVisible('RFQ_Details'))) {
        //   //Pending to Purchase Qty
        //   addrowList.add(DataCell(Text(item.PendingPurchasedQty.value
        //       .toStringAsFixed(item.UOMDecimalPoint.value))));
        // }
        //po Received Qty
        addrowList.add(DataCell(Text(item.TotalPoReceivedQty.value
            .toStringAsFixed(item.UOMDecimalPoint.value))));
        //Consume Qty
        addrowList.add(DataCell(Text(item.ConsumedQty.value
            .toStringAsFixed(item.UOMDecimalPoint.value))));
        //Returned Qty
        addrowList.add(DataCell(Text(item.ReturnedQty.value
            .toStringAsFixed(item.UOMDecimalPoint.value))));
        if (kOrderType == 'CustomerOrder' && isModuleVisible('RFQ_Details')) {
          //RFQ Qty
          addrowList.add(DataCell(Text(
              item.RFQQty.value.toStringAsFixed(item.UOMDecimalPoint.value))));
        }
        //Booked Qty
        addrowList.add(DataCell(Text(
            item.BookedQty.value.toStringAsFixed(item.UOMDecimalPoint.value))));
        //Dispatched Qty
        addrowList.add(DataCell(Text(
            (item.DispatchedQty.value - item.ReturnedQty.value)
                .toStringAsFixed(item.UOMDecimalPoint.value))));
        //Pending Qty
        addrowList.add(DataCell(Text((item.Quantity.value - item.TotalUse.value)
            .toStringAsFixed(item.UOMDecimalPoint.value))));
        //Total Used Qty
        addrowList.add(DataCell(Text(
            item.TotalUse.value.toStringAsFixed(item.UOMDecimalPoint.value))));

        rows.add(DataRow(cells: addrowList));
      }
    }

    super.initState();
  }

  bool showRequiredQty = false;

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Bill Of Quantity', actions: [
          IconButton(
              onPressed: () {
                setState(() {
                  if (quarterTurns == 0) {
                    quarterTurns = 1;
                  } else {
                    quarterTurns = 0;
                  }
                });
              },
              icon: Icon(quarterTurns == 0
                  ? IonIcons.phone_landscape
                  : IonIcons.phone_portrait))
        ]),
        body: RotatedBox(
          quarterTurns: quarterTurns,
          child: Card(
            elevation: 10,
            margin: const EdgeInsets.all(10),
            shape: stCardShapeMini,
            child: DataTable2(
              minWidth: 2000, dataRowHeight: 80,
              empty:
                  const Text('No Data Found'), // fixedColumnsColor: Colors.red,
              // fixedCornerColor: Colors.green,
              fixedLeftColumns: quarterTurns == 1 ? 2 : 1,
              isHorizontalScrollBarVisible: true,
              columnSpacing: 1,
              columns: columns,
              rows: rows,
            ),
          ),
        ),
      ),
    );
  }

  showRemarkPopup(String remark) {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Description'),
          content: Text(remark),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

class ProjectDropdown extends StatefulWidget {
  const ProjectDropdown({
    super.key,
    this.value,
    this.dropDownElements,
    this.onChanged,
    this.onClear,
    this.label,
    this.isEnable = true,
    this.isMandatory = false,
    this.directValidate = false,
    this.validator,
    this.visible = true,
  });

  final List<dynamic>? dropDownElements;
  final Function? onChanged;
  final Function? onClear;
  final String? label;
  final String? value;
  final bool isEnable;
  final bool visible;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(dynamic)? validator;

  @override
  State<ProjectDropdown> createState() => _ProjectDropdownState();
}

class _ProjectDropdownState extends State<ProjectDropdown> {
  TextEditingController txtcontroller = TextEditingController();
  void onTextFieldTap() {
    List<SelectedListItem> listItems = <SelectedListItem>[];
    try {
      if ((widget.dropDownElements ?? []).isNotEmpty) {
        var getList = (widget.dropDownElements ?? []).toSet().toList();
        if (getList.isNotEmpty) {
          List<SelectedListItem> ddElementsList = getList.map(
            (dynamic item) {
              return SelectedListItem(value: jsonEncode(item), name: item.Name);
            },
          ).toList();

          listItems.addAll(ddElementsList);
        }
      }
    } catch (ex) {
      showToastMessage('Error while setting Dropdown');
    }
    DropDownState(
      DropDown(
        isDismissible: true,
        bottomSheetTitle: const Text(
          'Projects',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20.0,
          ),
        ),
        data: listItems,
        selectedItems: (List<SelectedListItem> selectedList) {
          if (selectedList.isNotEmpty) {
            txtcontroller.text = selectedList[0].name;
            var selectedValue = jsonDecode(selectedList[0].value ?? '');
            if (widget.onChanged != null) {
              widget.onChanged!(selectedValue);
            }
          }
        },
        enableMultipleSelection: false,
      ),
      heightOfBottomSheet: Get.height,
    ).showModal(context);
  }

  @override
  void initState() {
    createListing();
    super.initState();
  }

  createListing() {
    try {
      if (widget.value.hasValue &&
          (widget.dropDownElements ?? <dynamic>[]).isNotEmpty) {
        txtcontroller.text = ((widget.dropDownElements ?? <dynamic>[])
                .firstWhere((e) => e.Id == widget.value)
                .Name ??
            '');
      } else {
        txtcontroller.text = '';
      }
    } catch (ex) {
      txtcontroller.text = '';
    }
  }

  @override
  void didUpdateWidget(covariant ProjectDropdown oldWidget) {
    setState(() {
      txtcontroller.text = '';
    });
    setState(() {
      try {
        if (widget.value.hasValue &&
            (widget.dropDownElements ?? <dynamic>[]).isNotEmpty) {
          var filteredList = ((widget.dropDownElements ?? <dynamic>[])
              .where((e) => e.Id == widget.value)
              .toList());
          txtcontroller.text = filteredList.isNotEmpty
              ? txtcontroller.text = filteredList.first.Name ?? ''
              : '';
        }
      } catch (ex) {
        InsertLog(ex);
      }
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: CommonTextField(
        controller: txtcontroller,
        label: 'Project',
        textPadding: const EdgeInsets.only(bottom: 10),
        isTextDisable: true,
        directValidate: widget.directValidate,
        validator: widget.validator,
        isMandatory: widget.isMandatory,
        onTap: () {
          FocusScope.of(context).unfocus();
          onTextFieldTap();
          if (FocusScope.of(context).hasFocus) {
            FocusScope.of(context).unfocus();
          }
        },
        decoration: InputDecoration(
          suffixIcon: InkWell(
            child: const Icon(Icons.cancel),
            onTap: () {
              setState(() {
                txtcontroller.text = '';
              });
              onTextFieldTap();
              if (widget.onClear != null) {
                widget.onClear!();
              }
            },
          ),
          suffixIconColor: Colors.grey,
          prefixIconColor: Colors.grey,
          prefixIcon: const Icon(Icons.search),
          filled: true,
          hintStyle: const TextStyle(color: Colors.black45),
          counterStyle: const TextStyle(color: Colors.white),
          fillColor: Colors.black12,
          contentPadding:
              const EdgeInsets.only(left: 8, bottom: 0, top: 0, right: 15),
          hintText: 'Select Project',
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
        ),
      ),
    );
  }
}
