import 'package:dotted_border/dotted_border.dart';
import 'package:easy_autocomplete/easy_autocomplete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';
import '../Controller/details_inventory_controller.dart';

late InventoryDetailsController _controller;
final productKey = GlobalKey<FormBuilderState>();
final formKey = GlobalKey<FormBuilderState>();
RxBool refreshLocation = false.obs;

class InventoryDetails extends StatefulWidget {
  const InventoryDetails({super.key});

  @override
  State<InventoryDetails> createState() => _InventoryDetailsState();
}

class _InventoryDetailsState extends State<InventoryDetails> {
  @override
  void initState() {
    _controller = Get.put(InventoryDetailsController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar(
          _controller.nameToShow(_controller.operation),
        ),
        bottomNavigationBar: Container(
          margin: const EdgeInsets.only(bottom: 5),
          height: 40,
          child: Row(children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 10, right: 10),
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  child: Center(child: Text('Cancel'.tr)),
                ),
              ),
            ),
            Visibility(
              // visible: !kIsApprovalPending.value &&
              //     (hasRights('LEAD_BASIC', 'EDIT') ||
              //         hasRole('Administrator')),
              child: Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 10, right: 10),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5))),
                  child: ElevatedButton(
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.green),
                    child: Center(
                      child: Text('save'.tr),
                    ),
                    onPressed: () async {
                      try {
                        if (formKey.currentState!.validate()) {
                          if (_controller.productList.isEmpty) {
                            showToastMessage(
                                'Add atleast 1 product to continue');
                            return;
                          }
                          if (productKey.currentState!.validate()) {
                            if (_controller.operation ==
                                'MaterialRequisition') {
                              await _controller.saveMaterialRequestedProducts();
                            } else {
                              await _controller.saveInventoryData();
                            }
                          } else {
                            showToastMessage(
                                'Check Product Details To Continue'.tr);
                          }
                        } else {
                          showToastMessage('Please Fill Required Detail.'.tr);
                        }
                      } catch (e) {
                        showToastMessage('Form Validate Error');
                      }
                    },
                  ),
                ),
              ),
            ),
          ]),
        ),
        body: const BasicBody(),
      ),
    );
  }
}

class BasicBody extends StatefulWidget {
  const BasicBody({
    super.key,
  });

  @override
  State<BasicBody> createState() => _BasicBodyState();
}

class _BasicBodyState extends State<BasicBody> {
  var showAllSiteWarehouse = false;
  var refreshtowarehouse = false.obs;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var inventory = InventoryViewModelVM().obs;
      inventory.value = _controller.inventoryDetails.value.InventoryViewModel!;
      return FormBuilder(
        key: formKey,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              if (_controller.operation != 'MaterialRequisition')
                Column(
                  children: [
                    Visibility(
                      visible: _controller.operation == 'Receive' &&
                          _controller.receiveByType == 'PurchaseOrder',
                      child: Card(
                        shape: stCardShapeMini,
                        margin: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 10),
                        child: Container(
                          width: double.maxFinite,
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconWithText(
                                _controller.poNumber.value,
                                icon: FontAwesome.hashtag_solid,
                                padding: EdgeInsets.zero,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Flexible(
                                child: IconWithText(
                                  _controller.poName.value
                                      .replaceAll('(', ' ('),
                                  icon: FontAwesome.user_large_solid,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Card(
                      shape: stCardShape,
                      elevation: 5,
                      margin: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        child: Column(
                          children: [
                            if (_controller.receiveByType == 'Inventory' || _controller.receiveByType == 'PurchaseOrder')
                              ShippingAddressToggle(callback: () {
                                inventory.refresh();
                              }),
                            CommonDropDown(
                              //note: mainWarehouse main warehouse
                              visible: _controller.operation != 'Consume',
                              isEnable:
                                  !(_controller.receiveByType == 'Inventory' &&
                                      _controller.productList.isNotEmpty),
                              value: inventory.value.WarehouseID ?? '',
                              label: _controller.warehouseLabel,
                              isMandatory: true,
                              dropDownElements: _controller.warehouseList,
                              onChanged: (dynamic item) async {
                                KIsLoading.value = true;
                                refreshLocation.value = true;
                                try {
                                  inventory.value.WarehouseID = item.Id;
                                  await _controller
                                      .onInventoryWarehouseChange(item.Id);
                                } catch (ex) {
                                  InsertLog(ex);
                                } finally {
                                  inventory.refresh();
                                  _controller.productList.refresh();
                                  refreshLocation.value = false;
                                  KIsLoading.value = false;
                                }
                              },
                              validator: ((p0) {
                                if (inventory.value.WarehouseID.isEmpty) {
                                  return 'Warehouse'.tr + 'Is Required'.tr;
                                }
                                return null;
                              }),
                            ),
                            if (_controller.receiveByType == 'Inventory' &&
                                _controller.productList.isNotEmpty)
                              const Text(
                                  'Remove All Products to Change Warehouse'),
                            Visibility(
                              visible:
                                  _controller.operation == 'ReturnTransfer' &&
                                      refreshtowarehouse.isFalse,
                              child: FormBuilderSwitch(
                                name: '',
                                title: const Text(
                                  ' Show All Site Warehouse',
                                  style: TextStyle(
                                    color: Colors.blue,
                                  ),
                                ),
                                initialValue: showAllSiteWarehouse,
                                onChanged: (bool? value) {
                                  KIsLoading.value = true;
                                  refreshtowarehouse.value = true;
                                  showAllSiteWarehouse = value ?? false;
                                  _controller
                                      .getToWarehouseData(showAllSiteWarehouse);
                                  KIsLoading.value = false;
                                  refreshtowarehouse.value = false;
                                },
                              ),
                            ),
                            CommonDropDown(
                              visible:
                                  _controller.operation == 'ReturnTransfer',
                              // value: inventory.value.ToWarehouseID ?? '',
                              value: _controller.toWarehouseList.length == 1
                                  ? _controller.toWarehouseList[0].Id
                                  : inventory.value.ToWarehouseID ?? '',
                              label: 'To Warehouse',
                              isMandatory: true,
                              dropDownElements: _controller.toWarehouseList,
                              onChanged: (dynamic item) async {
                                if (item != null) {
                                  inventory.value.ToWarehouseID = item.Id;
                                }
                              },
                              validator: ((p0) {
                                if (inventory.value.ToWarehouseID.isEmpty) {
                                  return 'Warehouse'.tr + 'Is Required'.tr;
                                }
                                return null;
                              }),
                            ),
                            CommonDateTimePicker(
                              label: 'Date',
                              value: inventory.value.InventoryDate,
                              onChanged: (DateTime? newDate) {
                                inventory.value.InventoryDate = newDate;
                              },
                              directValidate: true,
                              validator: ((p0) {
                                if (inventory.value.InventoryDate == null) {
                                  return 'Date'.tr + 'Is Required'.tr;
                                }
                                return null;
                              }),
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Receive' &&
                                  _controller.receiveByType != 'Challan',
                              value: inventory.value.InvoiceNo ?? '',
                              label: 'Invoice Number',
                              onChanged: (value) =>
                                  inventory.value.InvoiceNo = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Dispatch',
                              value: inventory.value.PONumber ?? '',
                              label: 'Invoice Number',
                              onChanged: (value) =>
                                  inventory.value.PONumber = value,
                            ),
                            CommonDateTimePicker(
                              visible: _controller.operation == 'Receive' &&
                                  _controller.receiveByType != 'Challan',
                              label: 'Invoice Date',
                              value: inventory.value.InvoiceDate,
                              onChanged: (DateTime? newDate) {
                                inventory.value.InvoiceDate = newDate;
                              },
                            ),
                            CommonDateTimePicker(
                              visible: _controller.operation == 'Dispatch',
                              label: 'Invoice Date',
                              value: inventory.value.PODate,
                              onChanged: (DateTime? newDate) {
                                inventory.value.PODate = newDate;
                              },
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Receive' ||
                                  _controller.operation == 'Dispatch',
                              value: inventory.value.LRNumber ?? '',
                              label: 'LR#'.tr,
                              onChanged: (value) =>
                                  inventory.value.LRNumber = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Receive' ||
                                  _controller.operation == 'Dispatch',
                              value: inventory.value.InsuranceCompany ?? '',
                              label: 'Insurance Company'.tr,
                              onChanged: (value) =>
                                  inventory.value.InsuranceCompany = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Receive' ||
                                  _controller.operation == 'Dispatch',
                              value: inventory.value.InsuranceNo ?? '',
                              label: 'Insurance No'.tr,
                              onChanged: (value) =>
                                  inventory.value.InsuranceNo = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation != 'Consume',
                              value: inventory.value.EwayBill ?? '',
                              label: 'E-Way Bill'.tr,
                              onChanged: (value) =>
                                  inventory.value.EwayBill = value,
                            ),
                            CommonDateTimePicker(
                              time: false,
                              visible: _controller.operation == 'Return' ||
                                  _controller.operation == 'ReturnTransfer',
                              label: 'ETA',
                              value: _controller.inventoryDetails.value
                                  .InventoryViewModel?.ETA,
                              onChanged: (DateTime? newDate) {
                                inventory.value.ETA = newDate;
                              },
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Return' ||
                                  _controller.operation == 'ReturnTransfer',
                              value: inventory.value.TrackingLink ?? '',
                              label: 'Tracking Link'.tr,
                              onChanged: (value) =>
                                  inventory.value.TrackingLink = value,
                            ),
                            Visibility(
                              visible:
                                  _controller.operation == 'ReturnTransfer',
                              child: FormBuilderSwitch(
                                name: '',
                                title: const Text(
                                  'Install Material',
                                  style: TextStyle(
                                    color: Colors.blue,
                                  ),
                                ),
                                initialValue:
                                    inventory.value.IsInstallMaterial ?? false,
                                onChanged: (bool? value) async {
                                  KIsLoading.value = true;
                                  inventory.value.IsInstallMaterial = value;
                                  KIsLoading.value = false;
                                },
                              ),
                            ),
                            CommonTextField(
                              visible: _controller.operation != 'Consume',
                              value: inventory.value.VehicalNumber ?? '',
                              label: 'Vehicle Number',
                              isMandatory: ((_controller
                                          .isMandatoryStoreDriverNameVehicleNo &&
                                      _controller.receiveByType == 'Challan') ||
                                  _controller.operation == 'Dispatch'),
                              onChanged: (value) =>
                                  inventory.value.VehicalNumber = value,
                              validator: ((p0) {
                                if (inventory.value.VehicalNumber.isEmpty) {
                                  return 'Vehicle No'.tr + 'Is Required'.tr;
                                }
                                return null;
                              }),
                            ),
                            CommonTextField(
                              visible: _controller.operation != 'Consume',
                              value: inventory.value.DriverName ?? '',
                              label: 'Driver Name'.tr,
                              isMandatory: ((_controller
                                          .isMandatoryStoreDriverNameVehicleNo &&
                                      _controller.receiveByType == 'Challan') ||
                                  _controller.operation == 'Dispatch'),
                              onChanged: (value) =>
                                  inventory.value.DriverName = value,
                              validator: ((p0) {
                                if (inventory.value.DriverName.isEmpty) {
                                  return 'Driver Name'.tr + 'Is Required'.tr;
                                }
                                return null;
                              }),
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Dispatch',
                              value: inventory.value.DriverNumber ?? '',
                              label: 'Driver Number',
                              onChanged: (value) =>
                                  inventory.value.DriverNumber = value,
                              directValidate: true,
                              validator: ((p0) {
                                if (inventory.value.DriverNumber.isNotEmpty &&
                                    inventory.value.DriverNumber?.length !=
                                        10) {
                                  return 'Driver Number Must be 10 digit.';
                                }
                                return null;
                              }),
                            ),
                            CommonDropDownUsingStringList(
                              visible: _controller.operation == 'Dispatch',
                              value: inventory.value.DeliveryType,
                              label: 'Delivery Type',
                              dropDownElements: const [
                                'Courier',
                                'Full Load',
                                'Hand Delivery',
                                'On Vehicle',
                                'Other',
                                'Partial Load'
                              ],
                              onChanged: (val) {
                                inventory.value.DeliveryType = val;
                              },
                            ),
                            CommonDropDown(
                              visible: _controller.operation == 'Dispatch',
                              label: 'Transportation Terms',
                              dropDownElements:
                                  _controller.listTransportationData,
                              value: inventory.value.TransportationId,
                              onChanged: (val) {
                                inventory.value.TransportationId = val.Id;
                              },
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Dispatch',
                              value: inventory.value.TransporterGSTNo ?? '',
                              label: 'Transporter GST Number',
                              onChanged: (value) =>
                                  inventory.value.TransporterGSTNo = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Dispatch',
                              value: inventory.value.TransporterName ?? '',
                              label: 'Transporter Name',
                              onChanged: (value) =>
                                  inventory.value.TransporterName = value,
                            ),
                            CommonTextField(
                              visible:
                                  _controller.receiveByType == 'Inventory' &&
                                      _controller.operation == 'Dispatch',
                              value: inventory.value.Freight ?? '',
                              label: 'Freight',
                              onChanged: (value) =>
                                  inventory.value.Freight = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Dispatch',
                              value: inventory.value.PackagingType ?? '',
                              label: 'Packaging Type',
                              onChanged: (value) =>
                                  inventory.value.PackagingType = value,
                            ),
                            CommonTextField(
                              visible: _controller.operation == 'Receive' ||
                                  _controller.operation == 'Dispatch',
                              value: inventory.value.ReferenceNumber ?? '',
                              label: 'Reference Number'.tr,
                              onChanged: (value) =>
                                  inventory.value.ReferenceNumber = value,
                            ),
                            CommonSearchableDropDown(
                              visible: _controller.operation == 'Receive' &&
                                  _controller.receiveByType == 'Inventory',
                              label: 'Contractor',
                              dropDownElements: _controller.contractorList,
                              onChanged: (val) {
                                inventory.value.ContractorId = val['EntityId'];
                              },
                              onClear: () {
                                inventory.value.ContractorId = '';
                              },
                            ),
                            CommonTextField(
                              value: inventory.value.Reason ?? '',
                              label: _controller.receiveByType == 'Inventory'
                                  ? 'Reason/Remarks'
                                  : 'Notes',
                              maxLine: 4,
                              onChanged: (value) =>
                                  inventory.value.Reason = value,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              if (_controller.operation == 'MaterialRequisition')
                Card(
                  shape: stCardShape,
                  elevation: 5,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      children: [
                        CommonDateTimePicker(
                          label: 'Required On',
                          value: DateTime.now(),
                          time: false,
                          onChanged: (DateTime? valuechanged) {
                            _controller.materialRequisition.RequiredOn =
                                valuechanged;
                          },
                          isMandatory: true,
                        ),
                        SwitchListTile.adaptive(
                          contentPadding: const EdgeInsets.all(5),
                          title: const Text('Add to Existing MR'),
                          value: _controller.modelMR.value.IsExistingMR.value,
                          onChanged: (value) {
                            _controller.modelMR.value.IsExistingMR = value;
                            if (_controller.modelMR.value.IsExistingMR !=
                                true) {
                              _controller.modelMR.value.ExistingMRId = null;
                            }
                            _controller.modelMR.refresh();
                          },
                        ),
                        CommonDropDown(
                          label: 'Open MR ',
                          isMandatory: true,
                          dropDownElements: _controller.openMRList,
                          onChanged: (val) {
                            _controller.modelMR.value.ExistingMRId = val.Id;
                          },
                          visible: _controller.modelMR.value.IsExistingMR.value,
                          validator: (p1) {
                            if (_controller
                                .modelMR.value.ExistingMRId.isEmpty) {
                              return 'Open MR${'Is Required'.tr}';
                            }
                            return null;
                          },
                        )
                      ],
                    ),
                  ),
                ),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                elevation: 5,
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: const SizedBox(
                    width: double.maxFinite,
                    child: Text(
                      'Products',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: _controller.operation != 'Receive' ||
                    _controller.receiveByType == 'Inventory',
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  elevation: 5,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: TextButton(
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                            Colors.transparent),
                      ),
                      child: DottedBorder(
                        padding: const EdgeInsets.all(5),
                        borderType: BorderType.RRect,
                        color: Colors.grey,
                        child: Center(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(Icons.add_circle,
                                size: 20, color: Colors.blue),
                            Text(' ${'Add New'.tr}'),
                          ],
                        )),
                      ),
                      onPressed: () async {
                        if (_controller.receiveByType == 'Inventory') {
                          _controller.onInventoryAddItem();
                        } else if (_controller.operation !=
                            'MaterialRequisition') {
                          _controller.onAddItem();
                        } else {
                          _controller.onAddMRItem();
                        }
                      },
                    ),
                  ),
                ),
              ),
              const BuildProductList(),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      );
    });
  }
}

class BuildProductList extends StatelessWidget {
  const BuildProductList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (KIsLoading.value) {
        return Container();
      }
      if (_controller.productList.isEmpty) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 5,
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text('No Records Found'.tr),
            ),
          ),
        );
      } else {
        return FormBuilder(
          key: productKey,
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _controller.productList.length,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              BillingProductListModel item = _controller.productList[index];
              if (_controller.receiveByType == 'Inventory') {
                return InventoryProducts(item: item, index: index);
              } else {
                return Card(
                  shape: stCardShape,
                  elevation: 5,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.Name ?? '',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              // decoration: const BoxDecoration(
                              //     border: Border(
                              //         left: BorderSide(
                              //             width: 1, color: Colors.black))),
                              padding: const EdgeInsets.all(10),
                              child: GestureDetector(
                                onTap: () async {
                                  await showDeleteAlert(
                                    customMessage:
                                        'Are you sure want to remove product?',
                                    customeHeader: 'Remove',
                                    () async {
                                      await _controller
                                          .removeProductFromList(index);
                                    },
                                  );
                                },
                                child: const Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            if (!IsNullOrEmpty(item.ItemDescription))
                              Container(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: GestureDetector(
                                  onTap: () async {
                                    showRemarkPopup(item.ItemDescription ?? 'NA');
                                  },
                                  child: const Icon(
                                    FontAwesome.comment_dots,
                                    size: 18,
                                    color: Colors.green,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        if (_controller.operation != 'MaterialRequisition')
                          Column(
                            children: [
                              if (_controller.receiveByType == 'PurchaseOrder')
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWithBoldText(
                                      'Order Qty'.tr,
                                      boldText:
                                          ' : ${item.OrderQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                    ),
                                    TextWithBoldText(
                                      'Received Qty'.tr,
                                      boldText:
                                          ' : ${item.ReceivedQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                    ),
                                  ],
                                ),
                              if (_controller.receiveByType == 'PurchaseOrder')
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWithBoldText(
                                      'Returned Qty'.tr,
                                      boldText:
                                          ' : ${item.ReturnedQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                    ),
                                    TextWithBoldText(
                                      'Pending Qty'.tr,
                                      boldText:
                                          ' : ${item.PendingQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                    ),
                                  ],
                                ),
                              if (_controller.receiveByType == 'PurchaseOrder')
                                TextWithBoldText(
                                  'QC Qty'.tr,
                                  boldText:
                                      ' : ${item.PendingInwardQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                ),
                              if (_controller.operation != 'Receive' &&
                                  _controller.operation != 'ReturnTransfer')
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // IconWithText(
                                    //   _controller.isSiteWarehouseSelected.value
                                    //       ? 'Received Qty'.tr
                                    //       : 'Dispatched Qty'.tr,
                                    //   boldText: ' : ${item.DispatchedQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                    //   showBoldAfterText: true,
                                    // ),
                                    TextWithBoldText(
                                      'Available Qty'.tr,
                                      boldText:
                                          ' : ${_controller.siteWareHouseId.isEmpty ? (item.DispatchedQty.toStringAsFixed(item.UOMDecimalPoint)) : (item.AvailableQty.toStringAsFixed(item.UOMDecimalPoint))}',
                                    ),

                                    TextWithBoldText(
                                      'Total Consumed Qty'.tr,
                                      boldText:
                                          ' : ${item.ConsumedQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                    ),
                                  ],
                                ),
                              if (_controller.receiveByType == 'Challan')
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: OverflowBar(
                                    alignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWithBoldText(
                                        'Dispatched Qty'.tr,
                                        boldText:
                                            ' : ${item.AdjustmentQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                      ),
                                      TextWithBoldText(
                                        'Total Received Qty'.tr,
                                        boldText:
                                            ' : ${item.TotalReceivedQty.toStringAsFixed(item.UOMDecimalPoint)}',
                                      ),
                                    ],
                                  ),
                                ),
                              if (_controller.operation == 'ReturnTransfer')
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    if (_controller
                                        .inventoryDetails
                                        .value
                                        .InventoryViewModel!
                                        .IsInstallMaterial
                                        .isFalse)
                                      IconWithText(
                                        'Available Qty'.tr,
                                        boldText:
                                            ' : ${item.AvailableQty ?? 0}',
                                        showBoldAfterText: true,
                                      ),
                                    if (_controller
                                        .inventoryDetails
                                        .value
                                        .InventoryViewModel!
                                        .IsInstallMaterial
                                        .isTrue)
                                      IconWithText(
                                        'Consumed Qty'.tr,
                                        boldText: ' : ${item.ConsumedQty ?? 0}',
                                        showBoldAfterText: true,
                                      ),
                                  ],
                                ),
                              Obx(
                                () => Row(
                                  children: [
                                    if (!refreshLocation.value)
                                      Expanded(
                                        child: CommonDropDown(
                                          visible: _controller.operation !=
                                              'Consume',
                                          label: 'Location'.tr,
                                          value: item.WarehouseId,
                                          isMandatory: true,
                                          onChanged: (dynamic newvalue) async {
                                            KIsLoading.value = true;
                                            item.WarehouseId = newvalue.Id;
                                            if (_controller.receiveByType !=
                                                'PurchaseOrder') {
                                              await _controller
                                                  .getLocationStock(item);
                                            }
                                            KIsLoading.value = false;
                                          },
                                          dropDownElements:
                                              _controller.warehouseLocationList,
                                          validator: (p0) {
                                            if (item.WarehouseId.isEmpty) {
                                              return 'Required';
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                    Expanded(
                                      flex: _controller.showBatchType.value
                                          ? 1
                                          : 0,
                                      child: CommonDropDownUsingStringList(
                                        visible: _controller
                                                .showBatchType.value &&
                                            _controller.operation != 'Consume',
                                        label: 'BatchType'.tr,
                                        value: item.BatchType,
                                        onChanged: (dynamic newvalue) {
                                          item.BatchType = newvalue;

                                          if (item.BatchType == 'Select') {
                                            item.IsForBatchNo = true;
                                          } else {
                                            item.IsForBatchNo = false;
                                            item.ProductBatchNoList = null;
                                          }
                                          _controller.productList.refresh();
                                        },
                                        dropDownElements: const [
                                          'FIFO',
                                          'LIFO',
                                          'Select'
                                        ],
                                        directValidate: true,
                                        validator: (p0) {
                                          if (item.BatchType.isEmpty) {
                                            return 'Required';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        else
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWithBoldText(
                                'BOM Qty'.tr,
                                boldText:
                                    ' : ${item.ProjectQty.toStringAsFixed(item.UOMDecimalPoint)}',
                              ),
                              TextWithBoldText(
                                'Total MR Qty'.tr,
                                boldText:
                                    ' : ${item.RequestedQty.toStringAsFixed(item.UOMDecimalPoint)}',
                              ),
                            ],
                          ),
                        CommonTextField(
                          value: item.ReceiveQuantity.toStringAsFixed(
                              item.UOMDecimalPoint),
                          label: _controller.operation != 'Consume'
                              ? 'Quantity'.tr
                              : 'Consumed Qty'.tr,
                          decoration: InputDecoration(
                            icon: Text(item.UnitOfMeasurementstring ?? ''),
                            suffixIcon: ((item.IsForBatchNo ?? false) &&
                                    (_controller.operation !=
                                        'MaterialRequisition') &&
                                    _controller.operation != 'Consume')
                                ? IconButton(
                                    iconSize: 15,
                                    icon:
                                        const Icon(FontAwesome.database_solid),
                                    color: Colors.black,
                                    onPressed: () async {
                                      try {
                                        if (_controller
                                            .checkWarehouseAndLocation(
                                                item.WarehouseId)) {
                                          return;
                                        }
                                        item.ProductBatchNoList ??=
                                            <ProductBatchNoBM>[];
                                        if (_controller.operation != 'Return') {
                                          if (_controller.operation !=
                                              'Consume') {
                                            await showBatchListBottomsheet(item,
                                                totalEnteredQuantity:
                                                    item.ReceiveQuantity ?? 0,
                                                price: item.PurchRate);
                                          } else {
                                            showToastMessage(
                                                'Opps In consume FIFO is By default ');
                                          }
                                        } else {
                                          await selectBatchNoBottomsheet(item,
                                              totalEnteredQuantity:
                                                  item.ReceiveQuantity ?? 0,
                                              price: item.PurchRate);
                                        }
                                        productKey.currentState!.validate();
                                      } catch (e) {
                                        showToastMessage('FormvalidationError');
                                      }
                                    },
                                  )
                                : null,
                          ),
                          textInputType: const TextInputType.numberWithOptions(
                            signed: true,
                            decimal: true,
                          ),
                          onChanged: (value) {
                            double x = double.tryParse(value) ?? 0;
                            if (x >= 0) {
                              item.ReceiveQuantity = x;
                            } else {
                              item.ReceiveQuantity = 0;
                            }
                          },
                          isMandatory: true,
                          autovalidateMode: AutovalidateMode.always,
                          validator: (value) {
                            if (_controller.operation !=
                                'MaterialRequisition') {
                              return _controller.validateQuantity(item, value);
                            } else {
                              return _controller.validateMRQuantity(
                                  item, value);
                            }
                          },
                        ),
                        // CommonTextField(
                        //   label: 'Customer Warranty',
                        //   value: '',
                        //   decoration: InputDecoration(
                        //     suffix: DropdownButtonFormField(
                        //       isExpanded: false,
                        //       items: const [
                        //         DropdownMenuItem<String>(
                        //           value: 'YR',
                        //           child: Text('YR'),
                        //         ),
                        //         DropdownMenuItem<String>(
                        //           value: 'MTH',
                        //           child: Text('MTH'),
                        //         ),
                        //         DropdownMenuItem<String>(
                        //           value: 'Days',
                        //           child: Text('Days'),
                        //         ),
                        //       ],
                        //       onChanged: (String? value) {},
                        //     ),
                        //   ),
                        // )
                      ],
                    ),
                  ),
                );
              }
            },
          ),
        );
      }
    });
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

  showBatchListBottomsheet(BillingProductListModel inventoryModel,
      {num totalEnteredQuantity = 0, double? price}) {
    var batchData = <ProductBatchNoBM>[].obs;
    batchData.value = inventoryModel.ProductBatchNoList ?? [];
    return Get.bottomSheet(
      Obx(() {
        return SizedBox(
          height: Get.height * 0.7,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () async {
                        // num totalQty = 0.00;
                        // for (var x in batchData) {
                        //   totalQty = totalQty + (x.Quantity ?? 0);
                        // }

                        // if (totalEnteredQuantity == totalQty) {
                        //   Get.back();
                        // } else {
                        //   showToastMessage(
                        //       'Batch Qty should be equal to Receive Qty!');
                        //   return;
                        // }
                        inventoryModel.ProductBatchNoList = batchData.toList();
                        Get.back();
                      },
                      child: const IconWithText(
                        'Close',
                        icon: Icons.cancel,
                        iconColor: Colors.white,
                        iconSize: 15,
                        style: TextStyle(color: Colors.white),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue),
                      onPressed: () async {
                        var x = ProductBatchNoBM();
                        x.Price = price;
                        batchData.add(x);
                        var result = await showBatchBottomSheet(batchData.last);
                        if (result == false) {
                          batchData.remove(x);
                        }

                        batchData.refresh();
                      },
                      child: const IconWithText(
                        'Add',
                        icon: FontAwesome.plus_solid,
                        iconColor: Colors.white,
                        iconSize: 15,
                        style: TextStyle(color: Colors.white),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ), //done
                ],
              ),
              OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextWithBoldText(
                      'Total Quantity : ',
                      boldText: '$totalEnteredQuantity',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextWithBoldText(
                      'Batch Qty : ',
                      boldText:
                          '${batchData.fold(0.0, (double previousValue, element) => (previousValue) + (element.Quantity ?? 0))}',
                    ),
                  ),
                ],
              ),
              const Divider(),
              if (batchData.isEmpty)
                Center(
                  child: Text('No Records Found'.tr),
                ),
              if (batchData.isNotEmpty)
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: batchData.length,
                        itemBuilder: (context, index) {
                          var item = batchData[index];
                          return GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () async {
                              if (_controller.operation != 'Consume') {
                                await showBatchBottomSheet(item);
                              }
                              batchData.refresh();
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWithBoldText(
                                      'Batch No : ',
                                      boldText: item.BatchNo ?? '',
                                    ),
                                    TextWithBoldText(
                                      'Price : ',
                                      boldText: '${item.Price ?? ''}',
                                    ),
                                    Container(
                                      // decoration: const BoxDecoration(
                                      //     border: Border(
                                      //         left: BorderSide(
                                      //             width: 1, color: Colors.black))),
                                      padding: const EdgeInsets.all(10),
                                      child: GestureDetector(
                                        onTap: () async {
                                          await showDeleteAlert(
                                            () async {
                                              batchData.remove(item);
                                              batchData.refresh();
                                            },
                                          );
                                        },
                                        child: const Icon(
                                          Icons.cancel,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                TextWithBoldText(
                                  'Qty :',
                                  boldText: '${item.Quantity ?? ''}',
                                ),
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWithBoldText(
                                      'Mfg date : ',
                                      boldText: GetDateInFormat(
                                        item.ManufacturingDate,
                                        showDateTime: false,
                                        showNA: true,
                                      ),
                                    ),
                                    TextWithBoldText(
                                      'Exp date : ',
                                      boldText: GetDateInFormat(
                                        item.ExpiringDate,
                                        showDateTime: false,
                                        showNA: true,
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(
                                  color: Colors.blueGrey,
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
      ignoreSafeArea: false,
      backgroundColor: Colors.white,
      enableDrag: false,
      isDismissible: false,
      isScrollControlled: false,
      shape: stCardShape,
      elevation: 5,
    );
  }

  showBatchBottomSheet(ProductBatchNoBM item) {
    var batchFormKey = GlobalKey<FormBuilderState>();
    return Get.bottomSheet(
      SizedBox(
        height: Get.height * 0.6,
        child: _controller.showBatchPopupLoading.value
            ? const Center(child: CupertinoActivityIndicator())
            : FormBuilder(
                key: batchFormKey,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red),
                            onPressed: () async {
                              Get.back(result: false);
                            },
                            child: const Text(
                              'Close',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ), //d
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green),
                            onPressed: () async {
                              if (batchFormKey.currentState!.validate()) {
                                Get.back(result: true);
                              }
                              // await _controller.search();
                            },
                            child: const Text(
                              'Done',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ), //done
                      ],
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            CommonTextField(
                              value: item.BatchNo ?? '',
                              label: 'Batch#'.tr,
                              isMandatory: true,
                              onChanged: (value) => item.BatchNo = value,
                              autovalidateMode: AutovalidateMode.always,
                              validator: (String? text) {
                                if (text.isEmpty) {
                                  return 'Batch No is required';
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              value: '${item.Quantity ?? ''}',
                              label: 'Quantity'.tr,
                              isMandatory: true,
                              autovalidateMode: AutovalidateMode.always,
                              onChanged: (value) =>
                                  item.Quantity = double.tryParse(value),
                              validator: (p0) {
                                if (item.Quantity == null) {
                                  return 'Enter Quantity';
                                } else if (item.Quantity == 0) {
                                  return 'Quantity can not be zero';
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              visible: checkRightWithVisibility(
                                  kOrderType, 'INVEN_BASIC', 'PRICEENABLE'),
                              isEnable: false,
                              value: '${item.Price ?? ''}',
                              label: 'Price'.tr,
                              onChanged: (value) =>
                                  item.Price = double.tryParse(value),
                            ),
                            CommonDateTimePicker(
                              label: 'Mfg Date',
                              value: item.ManufacturingDate,
                              onChanged: (DateTime? newDate) {
                                item.ManufacturingDate = newDate;
                              },
                            ),
                            CommonDateTimePicker(
                              label: 'Exp Date',
                              value: item.ExpiringDate,
                              onChanged: (DateTime? newDate) {
                                item.ExpiringDate = newDate;
                              },
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
      ),
      ignoreSafeArea: false,
      backgroundColor: Colors.white,
      isDismissible: false,
      isScrollControlled: false,
      shape: stCardShape,
      enableDrag: false,
      elevation: 5,
    );
  }

  selectBatchNoBottomsheet(BillingProductListModel inventoryModel,
      {num totalEnteredQuantity = 0, double? price}) {
    var batchData = <ProductBatchNoBM>[].obs;
    batchData.value = inventoryModel.ProductBatchNoList ?? [];

    return Get.bottomSheet(
      Obx(() {
        return SizedBox(
          height: Get.height * 0.9,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () async {
                        inventoryModel.ProductBatchNoList = batchData.toList();
                        Get.back();
                      },
                      child: const IconWithText(
                        'Close',
                        icon: Icons.cancel,
                        iconColor: Colors.white,
                        iconSize: 15,
                        style: TextStyle(color: Colors.white),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue),
                      onPressed: () async {
                        if (_controller.checkWarehouseAndLocation(
                            inventoryModel.WarehouseId)) {
                          return;
                        }
                        var x =
                            await _controller.searchBatchNumber(inventoryModel);

                        if (x != null && x.length > 0) {
                          batchData.value = x;
                        }

                        batchData.refresh();
                      },
                      child: const IconWithText(
                        'Add',
                        icon: FontAwesome.plus_solid,
                        iconColor: Colors.white,
                        iconSize: 15,
                        style: TextStyle(color: Colors.white),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ), //done
                ],
              ),
              OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextWithBoldText(
                      'Total Quantity : ',
                      boldText: '$totalEnteredQuantity',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextWithBoldText(
                      'Batch Qty : ',
                      boldText:
                          '${batchData.fold(0.0, (double previousValue, element) => (previousValue) + (element.Quantity ?? 0))}',
                    ),
                  ),
                ],
              ),
              const Divider(),
              if (batchData.isEmpty)
                Center(
                  child: Text('No Records Found'.tr),
                ),
              if (batchData.isNotEmpty)
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: batchData.length,
                        itemBuilder: (context, index) {
                          var item = batchData[index];
                          return GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () async {
                              if (_controller.operation != 'Consume') {
                                await showBatchBottomSheet(item);
                              }
                              batchData.refresh();
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWithBoldText(
                                      'Batch No : ',
                                      boldText: item.BatchNo ?? '',
                                    ),
                                    TextWithBoldText(
                                      'Price : ',
                                      boldText: '${item.Price ?? ''}',
                                    ),
                                    Container(
                                      // decoration: const BoxDecoration(
                                      //     border: Border(
                                      //         left: BorderSide(
                                      //             width: 1, color: Colors.black))),
                                      padding: const EdgeInsets.all(10),
                                      child: GestureDetector(
                                        onTap: () async {
                                          await showDeleteAlert(
                                            () async {
                                              batchData.remove(item);
                                              batchData.refresh();
                                            },
                                          );
                                        },
                                        child: const Icon(
                                          Icons.cancel,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWithBoldText(
                                      'Mfg date : ',
                                      boldText: GetDateInFormat(
                                        item.ManufacturingDate,
                                        showDateTime: false,
                                        showNA: true,
                                      ),
                                    ),
                                    TextWithBoldText(
                                      'Exp date : ',
                                      boldText: GetDateInFormat(
                                        item.ExpiringDate,
                                        showDateTime: false,
                                        showNA: true,
                                      ),
                                    ),
                                  ],
                                ),
                                CommonTextField(
                                    value: '${item.Quantity ?? ""}',
                                    label: 'Quantity',
                                    onChanged: (String? value) {
                                      item.Quantity =
                                          double.tryParse(value ?? '0');
                                      batchData.refresh();
                                    }),
                                const Divider(
                                  color: Colors.blueGrey,
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
      ignoreSafeArea: false,
      backgroundColor: Colors.white,
      enableDrag: false,
      isDismissible: false,
      isScrollControlled: false,
      shape: stCardShape,
      elevation: 5,
    );
  }
}

bool selectAll = false;

class InventoryProductSearchPopup extends StatelessWidget {
  InventoryProductSearchPopup({super.key});
  final Rx<TextEditingController> quickSearchProducts =
      TextEditingController().obs;
  final searchText = ''.obs;

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
        child: Scaffold(
      floatingActionButton: FloatingActionButton(
          child: const Icon(
            FontAwesome.arrow_right_solid,
          ),
          onPressed: () {
            var selectedProductList = _controller.popupProductList
                .where((p0) => p0.SELECTED == true)
                .toList();
            if (selectedProductList.isNotEmpty) {
              Get.back(result: selectedProductList);
            } else {
              showToastMessage('Please Select Atleast 1 Product');
            }
          }),
      appBar: commonAppBar(
        'Products',
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight + 50),
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey[100]!,
                    width: 1.0,
                  ),
                ),
              ),
              height: kToolbarHeight,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: TextFormField(
                autofocus: true,
                controller: quickSearchProducts.value,
                textAlignVertical: TextAlignVertical.bottom,
                maxLines: 1,
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                onChanged: (textValue) async {
                  searchText.value = textValue;
                  await _controller
                      .searchinConsumeProductPopup(searchText.value);
                  _controller.popupProductList.refresh();
                },
                decoration: InputDecoration(
                  fillColor: Colors.grey[100],
                  filled: true,
                  hintText: 'Search',
                  prefixIcon: Icon(
                    FontAwesome.magnifying_glass_solid,
                    color: Colors.grey[500],
                  ),
                  suffixIcon: Obx(
                    () => (searchText.value == '')
                        ? const SizedBox()
                        : GestureDetector(
                            child: Icon(
                              FontAwesome.xmark_solid,
                              color: Colors.grey[500],
                            ),
                            onTap: () async {
                              quickSearchProducts.value.text = '';
                              searchText.value = '';
                              await _controller.searchinConsumeProductPopup(
                                  searchText.value);
                              _controller.popupProductList.refresh();
                            },
                          ),
                  ),
                ),
              ),
            )),
      ),
      body: Obx(() {
        if (_controller.popupProductList.isEmpty) {
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Text(
                  _controller.operation != 'Consume'
                      ? 'No Products Found'.tr
                      : 'No products are available \nat site warehouse',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        } else {
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                shape: stCardShapeMini,
                elevation: 5,
                // color: getInventoryColor(item.StatusName),
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                child: ListTile(
                  contentPadding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                  leading:
                      Checkbox(value: selectAll, onChanged: checkallproduct),
                  onTap: () {
                    selectAll = !selectAll;
                    checkallproduct(selectAll);
                  },
                  title: Text(
                    'Select All (${getSelectedCount()})',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: RichText(
                    text: TextSpan(
                        text: 'Note: ',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w900,
                        ),
                        children: <TextSpan>[
                          const TextSpan(
                              text: 'Only ',
                              style: TextStyle(color: Colors.grey)),
                          const TextSpan(
                              text: 'Approved ',
                              style: TextStyle(
                                color: Colors.green,
                              )),
                          if (_controller.operation == 'Consume')
                            const TextSpan(
                                text: '& Received ',
                                style: TextStyle(
                                  color: Colors.green,
                                )),
                          const TextSpan(
                              text: 'products can be selected',
                              style: TextStyle(color: Colors.grey)),
                        ]),
                  ),
                  // const Text(
                  //   'Note: Only approved products can be selected',
                  //   style: TextStyle(color: Colors.grey),
                  // ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _controller.popupProductList.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    var item = _controller.popupProductList[index];
                    Color color = _controller.tempBOMApprovalCountValue == 0
                        ? Colors.transparent
                        : getInventoryColor(item.StatusName);
                    return Card(
                      shape: stCardShapeMini,
                      elevation: 5,
                      // color: getInventoryColor(item.StatusName),
                      margin: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(
                                width: 7,
                                color: color,
                              ),
                              right: BorderSide(
                                width: 7,
                                color: color,
                              ),
                            ),
                          ),
                          child: ListTile(
                            contentPadding: stPaddingZero,
                            leading: Checkbox(
                                splashRadius: 0,
                                onChanged: (bool? selected) {
                                  checkProduct(selected, item);
                                },
                                value: item.SELECTED ?? false),
                            onTap: () {
                              checkProduct(!(item.SELECTED ?? false), item);
                            },
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    item.Name ?? '',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                if (_controller.operation == 'Consume')
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      '${_controller.siteWareHouseId.isEmpty ? (item.DispatchedQty.toStringAsFixed(item.UOMDecimalPoint)) : (item.AvailableQty.toStringAsFixed(item.UOMDecimalPoint))} ${item.UnitOfMeasurementstring.value}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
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
            ],
          );
        }
      }),
    ));
  }

  int getSelectedCount() {
    int count =
        _controller.popupProductList.where((p0) => p0.SELECTED == true).length;
    if (count == 0) {
      selectAll = false;
    }
    return count;
  }

  checkallproduct(bool? value) {
    for (var pro in _controller.popupProductList) {
      if (pro.StatusName == 'Approved' ||
          (_controller.tempBOMApprovalCountValue == 0)) {
        pro.SELECTED = value;
      }
    }
    selectAll = value ?? false;
    getSelectedCount();
    _controller.popupProductList.refresh();
  }

  checkProduct(bool? selected, BillingProductListModel item) {
    try {
      if (_controller.operation != 'MaterialRequisition') {
        if (_controller.tempBOMApprovalCountValue > 0) {
          if (item.StatusName != 'Approved') {
            showToastMessage('Approval is pending for this product.');
            return;
          }
        }
        item.SELECTED = selected;
      } else {
        if ((_controller.billingInventoryWiseApproval &&
                item.StatusName == 'Approved') ||
            _controller.billingInventoryWiseApproval.isFalse) {
          item.SELECTED = selected;
        } else {
          showToastMessage('Approval is pending for this product.');
          return;
        }
      }
    } finally {
      getSelectedCount();
      _controller.popupProductList.refresh();
    }
  }
}

class InventoryProducts extends StatelessWidget {
  final BillingProductListModel item;
  final int index;
  const InventoryProducts({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await _controller.onInventoryProductTap(item);
      },
      child: Card(
        shape: stCardShape,
        elevation: 5,
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.Name ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    child: GestureDetector(
                      onTap: () async {
                        await showDeleteAlert(
                          customMessage: 'Are you sure want to remove product?',
                          customeHeader: 'Remove',
                          () async {
                            await _controller.removeProductFromList(index);
                          },
                        );
                      },
                      child: const Icon(
                        Icons.cancel,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: stPaddingBottom8,
                    child: TextWithBoldText('Cateogry :',
                        boldText: item.ProductCategory.value),
                  ),
                  Padding(
                    padding: stPaddingBottom8,
                    child: OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWithBoldText(
                          'Receive Qty:',
                          boldText:
                              '${item.Adjustment.toStringAsFixed(item.UOMDecimalPoint)} ${item.UnitOfMeasurementString}',
                        ),
                        TextWithBoldText(
                          'Price:',
                          boldText: item.ReceivedPrice.string,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: stPaddingBottom8,
                    child: TextWithBoldText(
                      'Location:',
                      boldText: item.LocationName,
                    ),
                  ),
                  if (_controller.operation == 'Receive')
                    Padding(
                      padding: stPaddingBottom8,
                      child: OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWithBoldText(
                            'Customer Warranty:',
                            boldText: item.CustomerWarranty.value,
                          ),
                          TextWithBoldText(
                            'Company Warranty:',
                            boldText: item.CompanyWarranty.value,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

openInventoryBottomSheet(BillingProductListModel item) {
  // final scrollController = ScrollController();
  Rx<BillingProductListModel> selected = BillingProductListModel().obs;
  final formKey = GlobalKey<FormBuilderState>();
  selected.value = item;
  return Get.bottomSheet(
    SizedBox(
      height: Get.height * 0.9,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () async {
                    Get.back(result: false);
                  },
                  child: const Text(
                    'Close',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ), //d
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      Get.back(result: true);
                    }
                  },
                  child: const Text(
                    'Add',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ), //done
            ],
          ),
          Obx(() {
            return Expanded(
              child: FormBuilder(
                key: formKey,
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Product Name',
                                style: TextStyle(color: Colors.blue)),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: EasyAutocomplete(
                                asyncSuggestions: (val) => _controller
                                    .getAutoSearchInventoryProduct(val),
                                initialValue: selected.value.Name,
                                onChanged: (val) {},
                                onSubmitted: (productName) async {
                                  var selectedProduct = _controller
                                      .lastSearchedProductList
                                      .firstWhereOrNull((element) =>
                                          element.Name == productName);
                                  if (selectedProduct != null) {
                                    await updateSelectedProduct(
                                        selected.value, selectedProduct);
                                  }
                                  selected.refresh();
                                },
                                suggestionBackgroundColor: Colors.white,
                                suggestionBuilder: (data) {
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(data),
                                      ),
                                      const Divider(),
                                    ],
                                  );
                                },
                                progressIndicatorBuilder:
                                    const CircularProgressIndicator.adaptive(),
                                validator: (p0) {
                                  if (selected.value.ProductVariantId.isEmpty) {
                                    return 'Product Is Required';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            Padding(
                              padding: stPaddingBottom8,
                              child: OverflowBar(
                                alignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  TextWithBoldText(
                                    'Current Stock:',
                                    boldText:
                                        '${selected.value.CurrentStock.toStringAsFixed(selected.value.UOMDecimalPoint)} ${selected.value.UnitOfMeasurementString.value}',
                                    boldStyle: TextStyle(
                                      color:
                                          (selected.value.CurrentStock.value > 0
                                              ? Colors.green
                                              : Colors.red),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextWithBoldText(
                                    'Total Booked Stock:',
                                    boldText:
                                        '${selected.value.BookedStock.toStringAsFixed(selected.value.UOMDecimalPoint)} ${selected.value.UnitOfMeasurementString.value}',
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: stPaddingBottom8,
                              child: TextWithBoldText(
                                'Booked Stock:',
                                boldText:
                                    '${selected.value.TotalOrderBookStock.toStringAsFixed(selected.value.UOMDecimalPoint)} ${selected.value.UnitOfMeasurementString.value}',
                              ),
                            ),
                            CommonTextField(
                              label: '${_controller.operation} Qty',
                              value: selected.value.Adjustment.string,
                              textInputType:
                                  const TextInputType.numberWithOptions(
                                      signed: true, decimal: true),
                              onChanged: (val) {
                                selected.value.Adjustment = val.toDouble();
                              },
                              isMandatory: true,
                              validator: (val) {
                                if (selected.value.Adjustment == null) {
                                  return "${_controller.operation} Qty ${"Is Required".tr}";
                                } else if (selected.value.Adjustment == 0) {
                                  return '${_controller.operation} Qty required more than 0!';
                                } else if (_controller.operation ==
                                    'Dispatch') {
                                  return _controller.checkDispatchValidation(
                                      val, selected.value);
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                  suffixIcon: Padding(
                                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                                child: Text(selected
                                    .value.UnitOfMeasurementString.value),
                              )),
                            ),
                            if (_controller.operation == 'Receive')
                              CommonTextField(
                                label: 'Price',
                                value: selected.value.ReceivedPrice.string,
                                onChanged: (val) {
                                  selected.value.ReceivedPrice = val.toDouble();
                                },
                                textInputType:
                                    const TextInputType.numberWithOptions(
                                        signed: true, decimal: true),
                              ),
                            CommonDropDown(
                              label: 'Location'.tr,
                              value: selected.value.WarehouseId,
                              isMandatory: true,
                              onChanged: (dynamic newvalue) async {
                                KIsLoading.value = true;
                                selected.value.WarehouseId = newvalue.Id;
                                selected.value.LocationName = newvalue.Name;

                                await _controller
                                    .getLocationStock(selected.value);

                                KIsLoading.value = false;
                              },
                              dropDownElements:
                                  _controller.warehouseLocationList,
                              validator: (p0) {
                                if (selected.value.WarehouseId.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                        if (_controller.operation == 'Receive')
                          Row(
                            children: [
                              Flexible(
                                child: CommonTextField(
                                  label: 'Customer Warranty',
                                  value: item.CustomerWarranty,
                                  textInputType:
                                      const TextInputType.numberWithOptions(
                                          signed: true, decimal: true),
                                  onChanged: (val) {
                                    item.CustomerWarranty = val;
                                  },
                                ),
                              ),
                              Flexible(
                                child: CommonDropDownUsingStringList(
                                  dropDownElements: const ['YR', 'Days', 'MTH'],
                                  value: item.CustomerWarrantyType ?? 'YR',
                                  onChanged: (val) {
                                    item.CustomerWarrantyType = val;
                                  },
                                ),
                              ),
                            ],
                          ),
                        if (_controller.operation == 'Receive')
                          Row(
                            children: [
                              Flexible(
                                child: CommonTextField(
                                  label: 'Company Warranty',
                                  value: item.CompanyWarranty,
                                  textInputType:
                                      const TextInputType.numberWithOptions(
                                          signed: true, decimal: true),
                                  onChanged: (val) {
                                    item.CompanyWarranty = val;
                                  },
                                ),
                              ),
                              Flexible(
                                child: CommonDropDownUsingStringList(
                                  dropDownElements: const ['YR', 'Days', 'MTH'],
                                  value: item.CompanyWarrantyType ?? 'YR',
                                  onChanged: (val) {
                                    item.CompanyWarrantyType = val;
                                  },
                                ),
                              ),
                            ],
                          ),
                        if (_controller.operation == 'Dispatch')
                          CommonDropDownUsingStringList(
                            label: 'Batch',
                            dropDownElements: const ['FIFO', 'LIFO', 'Select'],
                            value: item.BatchType ?? 'FIFO',
                            onChanged: (val) {
                              item.BatchType = val;
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    ),
    ignoreSafeArea: false,
    backgroundColor: Colors.white,
    enableDrag: false,
    isDismissible: false,
    isScrollControlled: false,
    shape: stCardShape,
    elevation: 5,
  );
}

updateSelectedProduct(
    BillingProductListModel item, ProductAttributeListModel selected) async {
  //On Product select // onproductselect
  item.Name = selected.Name;
  item.ProductVariantId = selected.ProductVariantId;
  item.ProductId = selected.ProductId;
  item.ProductCategory = selected.ProductCategory;
  item.ProductCategoryId = selected.ProductCategoryId;
  item.CurrentStock = selected.CurrentStock;
  item.UOMDecimalPoint = selected.UOMDecimalPoint;
  item.UnitOfMeasurementString = selected.ProductUom;
  item.UnitConversionUOM = selected.UnitConversionUOM;
  item.BookedStock = selected.BookedStock;
  item.IsForTrackInventory = selected.IsForTrackInventory;
  item.CompanyWarranty = selected.CompanyWarranty;
  item.CustomerWarranty = selected.CustomerWarranty;
  item.UnitConversionId = selected.UnitConversionId;
  item.ReceivedPrice = selected.ReceivedPrice ?? 0;
  item.UnitConversionQty = selected.UnitConversionQty;
  item.IsForBatchNo = selected.IsForBatchNo;
  item.CompanyWarrantyType = 'YR';
  item.CustomerWarrantyType = 'YR';

  if (selected.WarehouseLocationId.isNotEmpty) {
    item.WarehouseId = selected.WarehouseLocationId;
  } else if (_controller.warehouseLocationList.length == 1) {
    item.WarehouseId = _controller.warehouseLocationList[0].Id.value;
  }

  if (item.WarehouseId.isEmpty) {
    item.WarehouseId = _controller.isDefaultLocationId;
  }
  _controller.lastSearchedProductList = _controller.lastSearchedProductList
      .where((element) => element.Name == item.Name)
      .toList();
  item.LocationName = (_controller.warehouseLocationList
          .firstWhereOrNull((p0) => p0.Id == item.WarehouseId)
          ?.Name) ??
      '';
  await _controller.getLocationStock(item);
  item.BatchType = 'FIFO';

  // $scope.ProductDetails[index].BatchNoEnable = false;
}

class ShippingAddressToggle extends StatefulWidget {
  const ShippingAddressToggle({super.key, required this.callback});
  final Function callback;

  @override
  State<ShippingAddressToggle> createState() => _ShippingAddressToggleState();
}

class _ShippingAddressToggleState extends State<ShippingAddressToggle> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<InventoryDetailsController>(builder: (controller) {
      return SwitchListTile.adaptive(
        contentPadding: const EdgeInsets.symmetric(horizontal: 5),
        title: const Text(
          'Show Site Warehouse',
          style: TextStyle(
            fontSize: 15,
            color: Colors.blue,
          ),
        ),
        value: _controller.isSiteWarehouse.value,
        onChanged: (bool? isTrue) async {
          KIsLoading.value = true;
          _controller.isSiteWarehouse.value = isTrue ?? false;
          await _controller
              .getInventoryWarehouseData(_controller.isSiteWarehouse.value);
          KIsLoading.value = false;
          widget.callback();
        },
      );
    });
  }
}
