import 'dart:async';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Order/Controller/edit_order_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/common.dart';

late EditOrderController _controller;
var _otherSourceName = 'Other Source'.tr.obs;
RxBool _enableOtherSource = false.obs;
final _basicInfoKey = GlobalKey<FormBuilderState>();
final _customerInfoKey = GlobalKey<FormBuilderState>();

class EditOrder extends StatefulWidget {
  const EditOrder({super.key});

  @override
  State<EditOrder> createState() => _EditOrderState();
}

class _EditOrderState extends State<EditOrder> {
  @override
  void initState() {
    _controller = Get.put(EditOrderController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<EditOrderController>();
    super.dispose();
    _enableOtherSource.value = false;
    _controller.isSDTCLoading.value = false;
    _controller.isCustomerSDTCLoading.value = false;
    _controller.isPLCCSCLoading.value = false;
    kIsApprovalPending.value = false;
    _controller.showCustomerSaveButton.value = false;
    _controller.showBasicSaveButton.value = true;
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: WillPopScope(
        onWillPop: () async {
          if (KBasicInfoId.hasValue && _controller.fromListing == false) {
            Get.offNamedUntil(
                Routes.Order, (route) => route.settings.name == Routes.LAYOUT);
          }
          return true;
        },
        child: Obx(
          () {
            bool editCaseCondition = _controller.isStatusRoleRights.value &&
                !kIsApprovalPending.value &&
                !kIsDisableFields.value;
            return Scaffold(
              appBar: commonAppBar(_controller.orderHeader.value),
              body:
                  _controller.initLoading.value ? Container() : const GetBody(),
              bottomNavigationBar: Visibility(
                visible: _controller.showBasicSaveButton.value,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 5),
                  height: 40,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, right: 10),
                          decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                          child: ElevatedButton(
                            onPressed: () => Get.back(),
                            child: Center(child: Text('Cancel'.tr)),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: ((editCaseCondition ||
                                _controller.order.value.Id.isEmpty) &&
                            _controller.rightSAVE_ORDER.value),
                        child: Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(left: 10, right: 10),
                            decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5))),
                            child: ElevatedButton(
                              style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: Colors.green),
                              child: Center(
                                child: Text('save'.tr),
                              ),
                              onPressed: () async {
                                // if (!_controller
                                //     .shippingAddressTileController.isExpanded) {
                                //   _controller.shippingAddressTileController
                                //       .expand();
                                //   await Future.delayed(Durations.extralong4);
                                // }
                                if (_basicInfoKey.currentState != null) {
                                  if (_basicInfoKey.currentState!.validate()) {
                                    if (!_controller.initLoading.value) {
                                      if (_controller.isHide.value == true) {
                                        await _controller
                                            .onShippingAddressSwitchChanged(
                                                true);
                                        await _controller.saveOrderData();
                                      } else {
                                        await _controller.saveOrderData();
                                      }
                                    }
                                  } else {
                                    showToastMessage(
                                        'Please Fill Required Detail.'.tr);
                                  }
                                } else {
                                  showToastMessage('Open Basic Details Card');
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                      if (!kIsDisableFields.value &&
                          _controller.enableReadonlyScreens &&
                          !_controller.readOnlyflg &&
                          kDebugMode)
                        const Text('Flag enableReadonlyScreens'),
                      if (kIsDisableFields.value && kDebugMode)
                        const Text('IsDisableFieldse '),
                      if (!_controller.isStatusRoleRights.value && kDebugMode)
                        const Text('Flag IsStatusRoleRights'),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class GetBody extends StatelessWidget {
  const GetBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SingleChildScrollView(
        controller: _controller.singleChildScrollController,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              AutoScrollTag(
                key: const ValueKey(0),
                controller: _controller.singleChildScrollController,
                index: 0,
                child: ApprovalPage(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  approvalDetail: _controller.orderDetails.LastApprovalDetails,
                ),
              ),
              /////////////////////////////////////////
              ///                                   ///
              ///             segments              ///
              ///                                   ///
              /////////////////////////////////////////
              CollapsibleCard(
                textStyle: stCCNonExpandedHeaderTextStyle,
                header: 'Segments',
                initiallyExpanded: _controller.isExpanded.value,
                headerWidget: ShowSegmentData(
                  productline: _controller.showSegmentProductLine(),
                  category: _controller.showSegmentCategory(),
                  subcategory: _controller.showSegmentSubCategory(),
                  status: _controller.showSegmentStatus(),
                ),
                onExpansionChanged: (ex) {
                  if (ex) {
                    _controller.isExpanded.value = true;
                  } else {
                    _controller.isExpanded.value = false;
                  }
                },
                child: CardWiseStructure(
                  show: kShowCardWiseGroupView,
                  children: [
                    // const GroupLabel(labelName: 'Segments'),
                    Obx(
                      () => _controller.isPLCCSCLoading.value
                          ? CommonDummyDropdown(
                              label: 'Product Line'.tr,
                            )
                          : CommonDropDown(
                              isMandatory: true,
                              label: 'Product Line'.tr,
                              isEnable: _controller.orderEnablePL.isTrue,
                              value:
                                  _controller.order.value.ProductLineId ?? '',
                              dropDownElements: _controller.productLineList,
                              onChanged: (dynamic newSelectedValue) async {
                                await _controller
                                    .onProductLineChange(newSelectedValue);
                              },
                              validator: (dynamic value) {
                                if (IsNullOrEmpty(
                                    _controller.order.value.ProductLineId)) {
                                  return 'Product Line'.tr + 'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                    ),
                    Obx(
                      () => _controller.isPLCCSCLoading.value
                          ? CommonDummyDropdown(
                              label: 'Customer Category'.tr,
                            )
                          : CommonDropDown(
                              isMandatory: true,
                              label: 'Customer Category'.tr,
                              isEnable: _controller.orderEnablePL.isTrue,
                              value: _controller.order.value.CategoryId ?? '',
                              dropDownElements: _controller.categoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                await _controller
                                    .onCategoryChanged(newSelectedValue);
                              },
                              validator: (dynamic value) {
                                if (IsNullOrEmpty(
                                    _controller.order.value.CategoryId)) {
                                  return 'Customer Category'.tr +
                                      'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                    ),
                    Obx(
                      () => _controller.isPLCCSCLoading.value
                          ? CommonDummyDropdown(
                              label: 'Customer Sub Category'.tr,
                            )
                          : CommonDropDown(
                              label: 'Customer Sub Category'.tr,
                              value:
                                  _controller.order.value.SubCategoryId ?? '',
                              dropDownElements: _controller.subCategoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                await _controller
                                    .onSubcategoryChanged(newSelectedValue);
                              },
                              isMandatory:
                                  _controller.isSubCategoryMandatory.isTrue,
                              validator: (dynamic value) {
                                if (IsNullOrEmpty(
                                    _controller.order.value.SubCategoryId)) {
                                  return 'Customer Sub Category'.tr +
                                      'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                    ),
                    Obx(
                      () => _controller.isPLCCSCLoading.value
                          ? CommonDummyDropdown(label: 'Status'.tr)
                          : CommonDropDown(
                              isMandatory: true,
                              label: 'Status'.tr,
                              value:
                                  _controller.order.value.ProcessStatusId ?? '',
                              dropDownElements: _controller.statusData,
                              onChanged: (dynamic newSelectedValue) async {
                                KIsLoading.value = true;
                                _controller.update();
                                _controller.order.value.ProcessStatusId =
                                    newSelectedValue.Id;
                                await _controller.leadStatusReason();
                                await _controller.getDynamicValidation();
                                KIsLoading.value = false;
                                _controller.update();
                              },
                              validator: (dynamic value) {
                                if (IsNullOrEmpty(
                                    _controller.order.value.ProcessStatusId)) {
                                  return 'Status'.tr + 'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                    ),
                    Obx(
                      () => CommonDropDown(
                        visible: _controller.reasonLost.value,
                        isMandatory: true,
                        label: !_controller.reasonDisqualified.value
                            ? 'Reason for Lost'.tr
                            : 'order Disqualified Reason'.tr,
                        value: _controller.order.value.LostReason ?? '',
                        dropDownElements: _controller.reasonList,
                        onChanged: (dynamic newSelectedValue) async {
                          _controller.order.value.LostReason =
                              newSelectedValue.Id.toString();
                        },
                        validator: (V) {
                          if (_controller.reasonLost.value &&
                              IsNullOrEmpty(
                                  _controller.order.value.LostReason)) {
                            return 'order Reason'.tr + 'Is Required'.tr;
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const CustomerTab(),
              const BasicDetailsTab(),
              const ProductPage(),
              const CompetitorPage()
            ],
          ),
        ),
      );
    });
  }
}

class BasicDetailsTab extends StatelessWidget {
  const BasicDetailsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AutoScrollTag(
        key: const ValueKey(2),
        controller: _controller.singleChildScrollController,
        index: 2,
        child: CollapsibleCard(
          controller: _controller.basicInfoTileController,
          textStyle: stCCNonExpandedHeaderTextStyle,
          groupWiseCard: kShowCardWiseGroupView,
          initiallyExpanded: _controller.showBasicSaveButton.value,
          onExpansionChanged: (ex) {
            _controller.showBasicSaveButton.value = ex;
            _controller.showBasicSaveButton.refresh();
          },
          header: 'Basic Details'.tr,
          child: Obx(() {
            return FormBuilder(
              key: _basicInfoKey,
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /////////////////////////////////////////
                    ///                                   ///
                    ///          Basic Details            ///
                    ///                                   ///
                    /////////////////////////////////////////
                    CardWiseStructure(
                      show: kShowCardWiseGroupView,
                      children: [
                        GroupLabel(
                          labelName: 'Order Details'.tr,
                          padding: kShowCardWiseGroupView
                              ? null
                              : const EdgeInsets.only(bottom: 10),
                        ),
                        CommonTextField(
                          value: _controller
                                  .orderDetails.OrderList?.OrderPrefixNo ??
                              '',
                          label: 'Order #'.tr,
                          isEnable: _controller.editableOrderNumber,
                          onChanged: (String? value) {
                            if (_controller.editableOrderNumber) {
                              _controller.orderDetails.OrderList
                                  ?.OrderPrefixNo = value;
                              _controller.order.value.OrderPrefix = value;
                            }
                          },
                          isMandatory: _controller.editableOrderNumber,
                          validator: (p0) {
                            if (_controller.order.value.OrderPrefix.isEmpty) {
                              return 'Order # ${'Is Reuired'.tr}';
                            }
                            return null;
                          },
                        ),
                        CommonDateTimePicker(
                          label: 'Order Date'.tr,
                          value: _controller.order.value.OrderDate,
                          time: false,
                          isMandatory: true,
                          onChanged: (DateTime? nd) {
                            _controller.order.value.OrderDate = nd;
                          },
                          validator: (DateTime? nd) {
                            if (nd == null) {
                              return '${_controller.orderHeader.string} ${'Date'.tr}${'Is Required'.tr}';
                            }
                            return null;
                          },
                        ),
                        CommonDropDown(
                          isMandatory: true,
                          label: 'Billing Company'.tr,
                          value: _controller.order.value.BillingCompanyId ?? '',
                          dropDownElements: _controller.billingCompanyList,
                          onChanged: (dynamic newvalue) {
                            _controller.order.value.BillingCompanyId =
                                newvalue.Id;
                          },
                          validator: (p0) {
                            if (_controller
                                .order.value.BillingCompanyId.isEmpty) {
                              return 'Billing Company'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                        CommonDateTimePicker(
                          visible: kOrderType == 'Quotation',
                          label: 'Valid Till Date'.tr,
                          value: _controller.order.value.ExpiryDate,
                          time: false,
                          isMandatory: true,
                          onChanged: (DateTime? nd) {
                            _controller.order.value.ExpiryDate = nd;
                          },
                          validator: (DateTime? nd) {
                            if (nd == null) {
                              return 'Valid Till Date'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                        Visibility(
                          visible: _controller
                              .checkShippingAddressHideForEditOrder(),
                          child: CommonDateTimePicker(
                            visible: kOrderType == 'Quotation',
                            label: 'Est. Closing Date'.tr,
                            value: _controller.order.value.EstClosingDate,
                            time: false,
                            onChanged: (DateTime? nd) {
                              _controller.order.value.EstClosingDate = nd;
                            },
                          ),
                        ),
                        Visibility(
                          visible: _controller
                              .checkShippingAddressHideForEditOrder(),
                          child: CommonDropDown(
                            visible: kOrderType == 'Quotation',
                            label: 'Closing Probability'.tr,
                            dropDownElements:
                                _controller.closingProbabilityTypeList,
                            value: _controller.order.value.ClosingProbability
                                ?.toStringAsFixed(0),
                            onChanged: (dynamic newvalue) {
                              _controller.order.value.ClosingProbability =
                                  double.tryParse(newvalue.Id ?? '');
                            },
                          ),
                        ),
                        Visibility(
                          visible: _controller
                              .checkShippingAddressHideForEditOrder(),
                          child: CommonTextField(
                            visible: kOrderType == 'Quotation',
                            label: 'Credit Days'.tr,
                            value: _controller.order.value.CreditDays ?? '',
                            textInputType: TextInputType.number,
                            onChanged: (String? value) {
                              _controller.order.value.CreditDays = value;
                            },
                          ),
                        ),
                        CommonDateTimePicker(
                          visible: kOrderType == 'CustomerOrderNew' &&
                              _controller.forTreading.isTrue,
                          label: 'Delivery Date'.tr,
                          value: _controller.order.value.DeliveryDate,
                          onChanged: (DateTime? nd) {
                            _controller.order.value.DeliveryDate = nd;
                          },
                          isMandatory: _controller
                              .checkDynamicFieldValidaion('DeliveryDate'),
                          validator: (dynamic newValue) {
                            if (_controller.order.value.DeliveryDate == null) {
                              return 'Delivery Date'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                        CommonTextField(
                          visible: kOrderType == 'CustomerOrderNew',
                          label: 'PO Number'.tr,
                          value: _controller.order.value.PONumber ?? '',
                          onChanged: (String? value) {
                            _controller.order.value.PONumber = value;
                          },
                        ),
                        CommonDateTimePicker(
                          visible: kOrderType == 'CustomerOrderNew',
                          label: 'PO Date'.tr,
                          value: _controller.order.value.PODate,
                          onChanged: (DateTime? nd) {
                            _controller.order.value.PODate = nd;
                          },
                        ),
                        CommonDateTimePicker(
                          visible: kOrderType == 'CustomerOrderNew' &&
                              _controller.forTreading.isFalse,
                          label: 'Start Date'.tr,
                          value: _controller.order.value.ProjectStartDate,
                          onChanged: (DateTime? nd) {
                            _controller.order.value.ProjectStartDate = nd;
                          },
                        ),
                        CommonDateTimePicker(
                          visible: kOrderType == 'CustomerOrderNew' &&
                              _controller.forTreading.isFalse,
                          label: 'Completion Date'.tr,
                          value: _controller.order.value.Projectcompletiondate,
                          onChanged: (DateTime? nd) {
                            _controller.order.value.Projectcompletiondate = nd;
                          },
                        ),
                        Visibility(
                          visible: _controller
                              .checkShippingAddressHideForEditOrder(),
                          child: CommonDropDown(
                            label: 'Transportation Terms'.tr,
                            value:
                                _controller.order.value.TransportationTermId ??
                                    '',
                            dropDownElements:
                                _controller.transportationTermList,
                            onChanged: (dynamic newValue) {
                              if (newValue != null) {
                                _controller.order.value.TransportationTermId =
                                    newValue.Id;
                              }
                            },
                            isMandatory: _controller.checkDynamicFieldValidaion(
                                'TransportationTerms'),
                            validator: (dynamic newValue) {
                              if (_controller
                                  .order.value.TransportationTermId.isEmpty) {
                                return 'Transportation Terms'.tr +
                                    'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                        ),
                        Visibility(
                          visible: _controller
                              .checkShippingAddressHideForEditOrder(),
                          child: CommonDropDown(
                            label: 'Payment Terms'.tr,
                            value: _controller.order.value.PaymentTermId ?? '',
                            dropDownElements: _controller.paymentTermsList,
                            onChanged: (dynamic newValue) {
                              if (newValue != null) {
                                _controller.order.value.PaymentTermId =
                                    newValue.Id;
                              }
                            },
                            isMandatory: _controller
                                .checkDynamicFieldValidaion('PaymentTerms'),
                            validator: (dynamic newValue) {
                              if (_controller
                                  .order.value.PaymentTermId.isEmpty) {
                                return 'Payment Terms'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                        ),
                        CommonDropDown(
                          visible: !_controller.isDealerUser,
                          label: 'Lead Source'.tr,
                          value: _controller.order.value.OrderSourceId ?? '',
                          dropDownElements: _controller.leadSourceData,
                          onChanged: (dynamic newSelectedValue) async {
                            try {
                              KIsLoading.value = true;
                              _controller.order.value.OrderSourceId =
                                  newSelectedValue.Id;
                              _controller.order.value.OrderOtherSource = null;
                              _controller.order.value.DealerId = null;
                              if (newSelectedValue.Name.toString()
                                      .toLowerCase() ==
                                  'Customer Reference'.toLowerCase()) {
                                _otherSourceName.value = 'CustomerReference'.tr;
                                _enableOtherSource.value = true;
                              }
                              // Commented below line for Ticket : T/24-25/4097 Point:1.
                              /* else if (newSelectedValue.Name.toString()
                                      .toLowerCase() ==
                                  'Advertisement'.toLowerCase()) {
                                _otherSourceName.value =
                                    'AdvertisementSource'.tr;
                                _enableOtherSource.value = true;
                              } */
                              else if (newSelectedValue.Name.toString()
                                      .toLowerCase() ==
                                  'Other'.toLowerCase()) {
                                _otherSourceName.value = 'OtherSource'.tr;
                                _enableOtherSource.value = true;
                              } else {
                                _otherSourceName.value = 'OtherSource'.tr;
                                _enableOtherSource.value = false;
                              }
                              _controller.isDealerMandatory.value =
                                  (newSelectedValue.SubValue.toString()
                                              .toLowerCase() ==
                                          'dealer'.toLowerCase()
                                      ? true
                                      : false);
                              _controller.order.refresh();

                              KIsLoading.value = false;
                              _controller.update();
                            } catch (ex) {
                              InsertLog(ex);
                            }
                          },
                          isMandatory:
                              _controller.convertFromOrderType == 'Task'
                                  ? false
                                  : true,
                          validator: (value) {
                            if (IsNullOrEmpty(
                                _controller.order.value.OrderSourceId)) {
                              return 'Lead Source'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                        CommonDropDown(
                          visible: !_controller.isDealerUser &&
                              !_controller.isDealer.value &&
                              ((kOrderType == 'CustomerOrderNew' ||
                                      kOrderType == 'Quotation') &&
                                  _controller.isDealerMandatory.isTrue),
                          label: 'Channel Partner'.tr,
                          value: _controller.order.value.DealerId ?? '',
                          dropDownElements: _controller.dealerDropDownList,
                          onChanged: (dynamic newSelectedValue) async {
                            _controller.order.value.DealerId =
                                newSelectedValue.Id;
                          },
                          isMandatory: true,
                          validator: (value) {
                            if (_controller.isDealerMandatory.value &&
                                IsNullOrEmpty(
                                    _controller.order.value.DealerId)) {
                              return 'Channel Partner'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                        CommonTextField(
                          visible: !_controller.isDealerUser,
                          label: _otherSourceName.string,
                          value: _controller.order.value.OrderOtherSource ?? '',
                          isEnable: _enableOtherSource.value,
                          onChanged: (String value) {
                            _controller.order.value.OrderOtherSource = value;
                          },
                          isMandatory: (_controller.checkDynamicFieldValidaion(
                                  'LeadSourceOther') ||
                              _controller.checkDynamicFieldValidaion(
                                  'CustomerReference')),
                          validator: (value) {
                            if (_controller.checkDynamicFieldValidaion(
                                    'LeadSourceOther') ||
                                _controller.checkDynamicFieldValidaion(
                                    'CustomerReference')) {
                              if (IsNullOrEmpty(
                                  _controller.order.value.OrderOtherSource)) {
                                return _otherSourceName.string +
                                    'Is Required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                      ],
                    ),

                    /////////////////////////////////////////
                    ///                                   ///
                    ///           Assign To               ///
                    ///                                   ///
                    /////////////////////////////////////////
                    Visibility(
                      visible: (checkRightWithVisibility('Quotation',
                                  'QUO_BASIC_INFO', 'EDITASSIGNTO') ||
                              checkRightWithVisibility('CustomerOrderNew',
                                  'CUSTNEW_BASIC_INFO', 'EDITASSIGNTO')) &&
                          _controller.isDealerUser.isFalse,
                      child: CardWiseStructure(
                          show: kShowCardWiseGroupView,
                          children: [
                            const GroupLabel(labelName: 'Assign To'),
                            Obx(
                              () => CommonDropDown(
                                isEnable:
                                    _controller.isTerritoryReadOnly.isFalse,
                                visible: _controller.isTerritoryExist.isTrue,
                                isMandatory: true,
                                label: 'Territory'.tr,
                                value:
                                    _controller.order.value.TerritoryId ?? '',
                                dropDownElements: _controller.territoryList,
                                onChanged: (dynamic newSelectedValue) async {
                                  _controller.order.value.TerritoryId =
                                      newSelectedValue.Id.toString();
                                },
                                validator: (dynamic value) {
                                  if (_controller.isTerritoryExist.isTrue) {
                                    if (IsNullOrEmpty(
                                        _controller.order.value.TerritoryId)) {
                                      return 'Territory'.tr + 'Is Required'.tr;
                                    }
                                  }
                                  return null;
                                },
                              ),
                            ),
                            Obx(
                              () => _controller.isAssignToLoading.value
                                  ? CommonDummyDropdown(
                                      label: 'Sales Person'.tr)
                                  : CommonMultiSelect(
                                      // label: 'Sales Person'.tr,
                                      initvalue: _controller.assignToList,
                                      listOfItem: _controller.userList,
                                      onConfirm: (List results) {
                                        _controller.assignToList.clear();
                                        for (var i in results) {
                                          _controller.assignToList.addIf(
                                              !_controller.assignToList
                                                  .contains(i.toString()),
                                              i.toString());
                                        }
                                      },
                                      directValidate: true,
                                      validator: (List? assignto) {
                                        if (_controller.onlySingleAssignTo) {
                                          if (assignto != null &&
                                              assignto.length > 1) {
                                            return 'Only 1 Assignee Is Allowed!';
                                          }
                                          return null;
                                        }
                                        return null;
                                      },
                                    ),
                            ),
                          ]),
                    ),
                    /////////////////////////////////////////
                    ///                                   ///
                    ///         Shipping Address          ///
                    ///                                   ///
                    /////////////////////////////////////////
                    Visibility(
                      visible:
                          _controller.checkShippingAddressHideForEditOrder(),
                      child: CardWiseStructure(
                        show: !kShowCardWiseGroupView,
                        child: ExpansionTile(
                          controller: _controller.shippingAddressTileController,
                          tilePadding: stInvertTilePadding,
                          title: const ExpansionTileTitle('Shipping Address'),
                          children: (_controller.isSALoading.value)
                              ? []
                              : [
                                  const ShippingAddressToggle(),
                                  CommonTextField(
                                    label: 'Consignee Name'.tr,
                                    value: _controller
                                        .address.value.ConsigneeName.value,
                                    onChanged: (String value) {
                                      _controller.address.value.ConsigneeName =
                                          value;
                                    },
                                    isMandatory:
                                        _controller.checkDynamicFieldValidaion(
                                            'ConsigneeName'),
                                    validator: (dynamic newValue) {
                                      if (_controller.address.value
                                          .ConsigneeName.isEmpty) {
                                        return 'Consignee Name'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonTextField(
                                    label: 'Contact No'.tr,
                                    value: _controller
                                        .address.value.ContactNo.value,
                                    onChanged: (String value) {
                                      _controller.address.value.ContactNo =
                                          value;
                                    },
                                    textInputType:
                                        const TextInputType.numberWithOptions(
                                            signed: true, decimal: true),
                                    directValidate: true,
                                    isMandatory:
                                        _controller.checkDynamicFieldValidaion(
                                            'ContactNumber'),
                                    validator: (String? contactNo) {
                                      if (_controller
                                              .checkDynamicFieldValidaion(
                                                  'ContactNumber') &&
                                          _controller.address.value.ContactNo
                                              .isEmpty) {
                                        return 'Contact No'.tr +
                                            'Is Required'.tr;
                                      }
                                      if (_controller.validateContactNo) {
                                        if (!IsNullOrEmpty(contactNo)) {
                                          if ((contactNo ?? '').length != 10) {
                                            return 'Contact No must be of 10 digit'
                                                .tr;
                                          }
                                        }
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonTextField(
                                    label: 'Address 1'.tr,
                                    value: _controller
                                        .address.value.AddressLine1.value,
                                    onChanged: (String value) {
                                      _controller.address.value.AddressLine1 =
                                          value;
                                    },
                                    isMandatory: _controller
                                        .checkDynamicFieldValidaion('Address1'),
                                    validator: (dynamic newValue) {
                                      if (_controller
                                          .address.value.AddressLine1.isEmpty) {
                                        return 'Address 1'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonTextField(
                                    label: 'Address 2'.tr,
                                    value: _controller
                                        .address.value.AddressLine2.value,
                                    onChanged: (String value) {
                                      _controller.address.value.AddressLine2 =
                                          value;
                                    },
                                    isMandatory: _controller
                                        .checkDynamicFieldValidaion('Address2'),
                                    validator: (dynamic newValue) {
                                      if (_controller
                                          .address.value.AddressLine1.isEmpty) {
                                        return 'Address 2'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonDropDown(
                                    visible: kIsInternationBusiness,
                                    label: kCountryLable,
                                    value:
                                        _controller.address.value.Country.value,
                                    dropDownElements: _controller.countryList,
                                    onChanged:
                                        (dynamic newSelectedValue) async {
                                      await onCountryChange(newSelectedValue);
                                    },
                                    isMandatory:
                                        _controller.checkDynamicFieldValidaion(
                                            kCountryLable.replaceAll(' ', '')),
                                    validator: (dynamic newValue) {
                                      if (_controller
                                          .address.value.Country.isEmpty) {
                                        return '$kCountryLable Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  Obx(
                                    () => _controller.isSDTCLoading.isTrue
                                        ? CommonDummyDropdown(
                                            label: kStateLable)
                                        : CommonDropDown(
                                            label: kStateLable,
                                            value: _controller
                                                .address.value.State.value,
                                            dropDownElements:
                                                _controller.stateList,
                                            onChanged: (dynamic
                                                newSelectedValue) async {
                                              await onStateChange(
                                                  newSelectedValue);
                                            },
                                            isMandatory: _controller
                                                .checkDynamicFieldValidaion(
                                                    kStateLable.replaceAll(
                                                        ' ', '')),
                                            validator: (dynamic newValue) {
                                              if (_controller.address.value
                                                  .State.isEmpty) {
                                                return '$kStateLable Is Required'
                                                    .tr;
                                              }
                                              return null;
                                            },
                                          ),
                                  ),
                                  Obx(
                                    () => _controller.isSDTCLoading.isTrue
                                        ? CommonDummyDropdown(
                                            label: kDistrictLable)
                                        : CommonDropDown(
                                            visible: !kHideDistrict,
                                            label: kDistrictLable,
                                            value: _controller
                                                .address.value.District.value,
                                            dropDownElements:
                                                _controller.districtList,
                                            onChanged: (dynamic
                                                newSelectedValue) async {
                                              await onDistrictChange(
                                                  newSelectedValue);
                                            },
                                            isMandatory: _controller
                                                .checkDynamicFieldValidaion(
                                                    kDistrictLable.replaceAll(
                                                        ' ', '')),
                                            validator: (dynamic newValue) {
                                              if (_controller.address.value
                                                  .District.isEmpty) {
                                                return '$kDistrictLable Is Required'
                                                    .tr;
                                              }
                                              return null;
                                            },
                                          ),
                                  ),
                                  Obx(
                                    () => _controller.isSDTCLoading.isTrue
                                        ? CommonDummyDropdown(
                                            label: kTalukaLable)
                                        : CommonDropDown(
                                            visible: !kHideTaluka,
                                            label: kTalukaLable,
                                            value: _controller
                                                .address.value.Taluka.value,
                                            dropDownElements:
                                                _controller.talukaList,
                                            onChanged: (dynamic
                                                newSelectedValue) async {
                                              await onTalukaChange(
                                                  newSelectedValue);
                                            },
                                            isMandatory: _controller
                                                .checkDynamicFieldValidaion(
                                                    kTalukaLable.replaceAll(
                                                        ' ', '')),
                                            validator: (dynamic newValue) {
                                              if (_controller.address.value
                                                  .Taluka.isEmpty) {
                                                return '$kTalukaLable Is Required'
                                                    .tr;
                                              }
                                              return null;
                                            },
                                          ),
                                  ),
                                  Obx(
                                    () => _controller.isSDTCLoading.isTrue
                                        ? CommonDummyDropdown(label: kCityLable)
                                        : CommonDropDown(
                                            label: kCityLable,
                                            value: _controller
                                                .address.value.City.value,
                                            dropDownElements:
                                                _controller.cityList,
                                            onChanged: (dynamic
                                                newSelectedValue) async {
                                              _controller.address.value.City =
                                                  newSelectedValue.Id;
                                            },
                                            isMandatory: _controller
                                                .checkDynamicFieldValidaion(
                                                    kCityLable.replaceAll(
                                                        ' ', '')),
                                            validator: (dynamic newValue) {
                                              if (_controller
                                                  .address.value.City.isEmpty) {
                                                return '$kCityLable Is Required'
                                                    .tr;
                                              }
                                              return null;
                                            },
                                          ),
                                  ),
                                  CommonTextField(
                                    label: kZipCode,
                                    value:
                                        _controller.address.value.ZipCode.value,
                                    textInputType: kZipCodeTextInput,
                                    onChanged: (String value) {
                                      _controller.address.value.ZipCode = value;
                                    },
                                    directValidate: true,
                                    isMandatory:
                                        _controller.checkDynamicFieldValidaion(
                                            kZipCode.replaceAll(' ', '')),
                                    validator: (value) {
                                      if (_controller
                                              .checkDynamicFieldValidaion(
                                                  kZipCode.replaceAll(
                                                      ' ', '')) &&
                                          _controller
                                              .address.value.ZipCode.isEmpty) {
                                        return '$kZipCode Is Required'.tr;
                                      }
                                      if (_controller
                                          .address.value.ZipCode.hasValue) {
                                        int zipCodeNumber = ValidateZipCode(
                                            _controller
                                                .zipCodeValidationCountryWise,
                                            _controller.address.value.Country ??
                                                '',
                                            _controller.countryList.toList(),
                                            _controller.address.value.ZipCode ??
                                                '');
                                        if (zipCodeNumber != 0) {
                                          return '$kZipCode must be of $zipCodeNumber digit';
                                        }
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonTextField(
                                    label: kLabelGSTNumber,
                                    value: _controller
                                        .address.value.GSTNumber.value,
                                    textInputType:
                                        const TextInputType.numberWithOptions(),
                                    onChanged: (String value) {
                                      _controller.address.value.GSTNumber =
                                          value;
                                    },
                                    isMandatory:
                                        _controller.checkDynamicFieldValidaion(
                                            kLabelGSTNumber.replaceAll(
                                                ' ', '')),
                                    validator: (dynamic newValue) {
                                      if (_controller
                                          .address.value.GSTNumber.isEmpty) {
                                        return '$kLabelGSTNumber Is Required'
                                            .tr;
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                        ),
                      ),
                    ),
                    /////////////////////////////////////////
                    ///                                   ///
                    ///           Other Details           ///
                    ///                                   ///
                    /////////////////////////////////////////
                    Visibility(
                      visible:
                          _controller.additionalFieldsWidgetList.isNotEmpty,
                      child: CardWiseStructure(
                        show: !kShowCardWiseGroupView,
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          tilePadding: stInvertTilePadding,
                          childrenPadding: stListViewPadding,
                          title: const ExpansionTileTitle('Other Details'),
                          children:
                              _controller.additionalFieldsWidgetList.toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      );
    });
  }

// #region on  country ,state ,district ,taluka change methods
  Future<void> onCountryChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      _controller.address.value.Country = newSelectedValue.Id;
      await _controller.onCountryChange();
      // await _controller.getAssigneeByorderRules();
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onStateChange(newSelectedValue) async {
    try {
      _controller.isSDTCLoading.value = true;
      KIsLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.address.value.State = newSelectedValue.Id;
        _controller.address.value.District = null;
        _controller.address.value.Taluka = null;
        _controller.address.value.City = null;
        await _controller.getDistrictData(newSelectedValue.Id);
        await _controller.getCityData(newSelectedValue.Id);
      }
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onDistrictChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.address.value.District = newSelectedValue.Id;
        _controller.address.value.City = null;
        _controller.address.value.Taluka = null;
        await _controller.getTalukaData(newSelectedValue.Id);
        await _controller.getCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onTalukaChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.address.value.Taluka = newSelectedValue.Id;
        await _controller.getCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }
// #endregion
}

class CustomerTab extends StatelessWidget {
  const CustomerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AutoScrollTag(
        key: const ValueKey(1),
        controller: _controller.singleChildScrollController,
        index: 1,
        child: IgnorePointer(
          ignoring:
              _controller.isDealerUser && !IsNullOrEmpty(KBasicInfoId.value),
          child: CollapsibleCard(
            controller: _controller.customerTileController,
            textStyle: stCCNonExpandedHeaderTextStyle,
            groupWiseCard: kShowCardWiseGroupView,
            initiallyExpanded: (IsNullOrEmpty(KBasicInfoId.value) &&
                _controller.showCustomerSaveButton.value),
            visible: !_controller.isCustomerLoading.value,
            onExpansionChanged: (ex) {
              if (ex) {
                _controller.showCustomerSaveButton.value = true;
              } else {
                _controller.showCustomerSaveButton.value = false;
              }
            },
            // showHeaderWidget: false,
            header: 'Customer Details',
            headerWidget: CardWiseStructure(
              show: kShowCardWiseGroupView &&
                  _controller.showCustomerSaveButton.value,
              children: [
                Visibility(
                  visible: _controller.showCustomerSaveButton.value ||
                      (IsNullOrEmpty(_controller.customer.value.EntityName) &&
                          IsNullOrEmpty(
                              _controller.customer.value.ContactName)),
                  child: OverflowBar(
                    alignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const IconWithText(
                        'Customer Details',
                        padding: EdgeInsets.only(top: 5),
                        style: TextStyle(
                          color: Colors.blue,
                        ),
                      ),
                      if (!kIsApprovalPending.value &&
                          _controller.showCustomerSaveButton.value)
                        IconButton(
                            color: (_controller.order.value.EntityId.hasValue &&
                                    _controller.customer.value.Id.hasValue)
                                ? Colors.green
                                : Colors.blue,
                            onPressed: () async {
                              if (_customerInfoKey.currentState!.validate()) {
                                await _controller.saveCustomer();
                              }
                            },
                            icon: const Icon(LineAwesome.save)),
                    ],
                  ),
                ),
                // if (_controller.showCustomerSaveButton.isFalse)
                CommonCustomerDetailsWidget(
                  companyName: _controller.customer.value.EntityName,
                  contactNo: _controller.customer.value.ContactNo,
                  customerName: _controller.customer.value.ContactName,
                  address: _controller.customer.value.FullAddress,
                ),
              ],
            ),
            child: FormBuilder(
              key: _customerInfoKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CardWiseStructure(
                    show: kShowCardWiseGroupView,
                    children: [
                      if (kShowCardWiseGroupView)
                        const GroupLabel(labelName: 'CustomerDetails'),
                      CommonTextField(
                          isMandatory:
                              _controller.doBussinessNameValidate.value,
                          label: 'Business Name'.tr,
                          value: _controller.customer.value.EntityName ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.EntityName = value,
                          icons: const Icon(Icons.search),
                          onIconTap: () {
                            _controller.showBusinessPopup(
                                _controller.customer.value.EntityName,
                                _controller.order.value.ProductLineId);
                          },
                          onFieldSubmitted: (a) {
                            _controller.showBusinessPopup(
                                _controller.customer.value.EntityName,
                                _controller.order.value.ProductLineId);
                          },
                          validator: (value) {
                            if (_controller.doBussinessNameValidate.value) {
                              if (IsNullOrEmpty(
                                  _controller.customer.value.EntityName)) {
                                return 'Business Name'.tr + 'Is Required'.tr;
                              }
                            }
                            return null;
                          }),
                      Row(
                        children: [
                          Expanded(
                              flex: 1,
                              child: CommonDropDown(
                                label: 'Title',
                                isCompact: true,
                                value: _controller
                                    .customer.value.Salutation.string,
                                dropDownElements: kSalutationList,
                                onChanged: (IDValuePair? newValue) {
                                  if (newValue != null) {
                                    _controller.customer.value.Salutation =
                                        int.tryParse(newValue.Id.value);
                                  }
                                },
                              )),
                          Expanded(
                            flex: 3,
                            child: CommonTextField(
                              label: 'Contact Name'.tr,
                              value:
                                  _controller.customer.value.ContactName ?? '',
                              onChanged: (value) => _controller
                                  .customer.value.ContactName = value,
                              isMandatory: true,
                              validator: (p0) {
                                if (IsNullOrEmpty(
                                    _controller.customer.value.ContactName)) {
                                  return 'Contact Name'.tr + 'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      CommonTextField(
                        label: 'Contact Number'.tr,
                        value: _controller.customer.value.ContactNo ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.ContactNo = value,
                        isMandatory: true,
                        textInputType: TextInputType.number,
                        validator: (String? contactNo) {
                          if (IsNullOrEmpty(contactNo)) {
                            return 'Contact Number'.tr + 'Is Required'.tr;
                          } else if (_controller.validateContactNo) {
                            if ((contactNo ?? '').length != 10) {
                              return 'Contact No must be of 10 digit'.tr;
                            }
                          }
                          return null;
                        },
                      ),
                      CommonTextField(
                        label: 'Alternate No'.tr,
                        value: _controller.customer.value.AlternateNo ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.AlternateNo = value,
                        directValidate: true,
                        textInputType: TextInputType.number,
                        validator: (String? contactNo) {
                          if (_controller.validateContactNo) {
                            if (!IsNullOrEmpty(contactNo)) {
                              if ((contactNo ?? '').length != 10) {
                                return 'Alternate No must be of 10 digit'.tr;
                              }
                            }
                          }
                          return null;
                        },
                      ),
                      CommonTextField(
                        label: 'Email'.tr,
                        value: _controller.customer.value.EmailId ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.EmailId = value,
                        directValidate: true,
                        validator: (value) {
                          if (!IsNullOrEmpty(value)) {
                            bool emailValid = validateEmailField(value);
                            if (emailValid) {
                              return null;
                            } else {
                              return 'Please Enter Valid Email Id';
                            }
                          }
                          return null;
                        },
                      ),
                    ],
                  ), // #region  Country,state,district,taluka,city ddropdowns
                  CardWiseStructure(
                    show: kShowCardWiseGroupView,
                    children: [
                      const GroupLabel(labelName: 'Address'),
                      Obx(
                        () => _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kStateLable)
                            : CommonDropDown(
                                visible: kIsInternationBusiness,
                                label: kCountryLable,
                                value: _controller.customer.value.Country ?? '',
                                dropDownElements:
                                    _controller.customerCountryList,
                                onChanged: (dynamic newSelectedValue) async {
                                  try {
                                    KIsLoading.value = true;
                                    _controller.isCustomerSDTCLoading.value =
                                        true;
                                    _controller.update();
                                    if (newSelectedValue != null) {
                                      _controller.customer.value.Country =
                                          newSelectedValue.Id;
                                      await _controller
                                          .onCustomerCountryChange();
                                      // await _controller.getAssigneeByorderRules();
                                    }
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  } catch (ex) {
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  }
                                },
                              ),
                      ),
                      Obx(
                        () => _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kStateLable)
                            : CommonDropDown(
                                label: kStateLable,
                                value: _controller.customer.value.State ?? '',
                                dropDownElements: _controller.customerStateList,
                                onChanged: (dynamic newSelectedValue) async {
                                  try {
                                    _controller.isCustomerSDTCLoading.value =
                                        true;
                                    KIsLoading.value = true;
                                    _controller.update();
                                    if (newSelectedValue != null) {
                                      _controller.customer.value.State =
                                          newSelectedValue.Id;
                                      _controller.customer.value.District =
                                          null;
                                      _controller.customer.value.Taluka = null;
                                      _controller.customer.value.City = null;
                                      await _controller.getCustomerDistrictData(
                                          newSelectedValue.Id);
                                      await _controller.getCustomerCityData(
                                          newSelectedValue.Id);
                                      if (_controller
                                              .isTerritoryReadOnly.isTrue &&
                                          _controller.isTerritoryExist.isTrue) {
                                        await _controller
                                            .getTerritoryIdByLocation(
                                                stateId: _controller
                                                    .customer.value.State);
                                      }
                                    }
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  } catch (ex) {
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  }
                                },
                              ),
                      ),
                      Obx(
                        () => _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kDistrictLable)
                            : CommonDropDown(
                                visible: !kHideDistrict,
                                label: kDistrictLable,
                                value:
                                    _controller.customer.value.District ?? '',
                                dropDownElements:
                                    _controller.customerDistrictList,
                                onChanged: (dynamic newSelectedValue) async {
                                  try {
                                    KIsLoading.value = true;
                                    _controller.isCustomerSDTCLoading.value =
                                        true;
                                    _controller.update();
                                    if (newSelectedValue != null) {
                                      _controller.customer.value.District =
                                          newSelectedValue.Id;
                                      _controller.customer.value.City = null;
                                      _controller.customer.value.Taluka = null;
                                      await _controller.getCustomerTalukaData(
                                          newSelectedValue.Id);
                                      await _controller.getCustomerCityData(
                                          newSelectedValue.Id);
                                    }
                                    KIsLoading.value = false;
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    _controller.update();
                                  } catch (ex) {
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  }
                                },
                              ),
                      ),
                      Obx(
                        () => _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kTalukaLable)
                            : CommonDropDown(
                                visible: !kHideTaluka,
                                label: kTalukaLable,
                                value: _controller.customer.value.Taluka ?? '',
                                dropDownElements:
                                    _controller.customerTalukaList,
                                onChanged: (dynamic newSelectedValue) async {
                                  try {
                                    KIsLoading.value = true;
                                    _controller.isCustomerSDTCLoading.value =
                                        true;
                                    _controller.update();
                                    if (newSelectedValue != null) {
                                      _controller.customer.value.Taluka =
                                          newSelectedValue.Id;
                                      await _controller.getCustomerCityData(
                                          newSelectedValue.Id);
                                    }
                                    KIsLoading.value = false;
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    _controller.update();
                                  } catch (ex) {
                                    _controller.isCustomerSDTCLoading.value =
                                        false;
                                    KIsLoading.value = false;
                                    _controller.update();
                                  }
                                },
                              ),
                      ),
                      Obx(
                        () => _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kCityLable)
                            : CommonDropDown(
                                label: kCityLable,
                                value: _controller.customer.value.City ?? '',
                                dropDownElements: _controller.customerCityList,
                                onChanged: (dynamic newSelectedValue) async {
                                  if (newSelectedValue != null) {
                                    _controller.customer.value.City =
                                        newSelectedValue.Id;

                                    if (_controller
                                            .isTerritoryReadOnly.isTrue &&
                                        _controller.isTerritoryExist.isTrue) {
                                      _controller.getTerritoryIdByLocation(
                                          stateId:
                                              _controller.customer.value.State,
                                          cityId:
                                              _controller.customer.value.City);
                                    }
                                  }
                                },
                              ),
                      ),
                      // #endregion
                      CommonTextField(
                        label: 'Address 1'.tr,
                        value: _controller.customer.value.Address1 ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.Address1 = value,
                      ),
                      CommonTextField(
                        label: 'Address 2'.tr,
                        value: _controller.customer.value.Address2 ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.Address2 = value,
                      ),
                      CommonTextField(
                        label: kZipCode,
                        value: _controller.customer.value.Zipcode ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.Zipcode = value,
                        directValidate: true,
                        textInputType: kZipCodeTextInput,
                        validator: (value) {
                          if (!IsNullOrEmpty(
                              _controller.customer.value.Zipcode)) {
                            int zipCodeNumber = ValidateZipCode(
                                _controller.zipCodeValidationCountryWise,
                                _controller.customer.value.Country ?? '',
                                _controller.customerCountryList.toList(),
                                _controller.customer.value.Zipcode ?? '');
                            if (zipCodeNumber != 0) {
                              return '$kZipCode must be of $zipCodeNumber digit';
                            }
                          }
                          return null;
                        },
                      ),
                      CommonTextField(
                        label: 'PAN Number'.tr,
                        value: _controller.customer.value.RegistrationNo ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.RegistrationNo = value,
                        directValidate: true,
                        validator: (String? p0) {
                          if (!IsNullOrEmpty(p0)) {
                            if (!checkPANValidation(p0 ?? '')) {
                              return 'Enter Valid PAN No.';
                            }
                          }
                          return null;
                        },
                      ),
                      CommonTextField(
                        label: kLabelGSTNumber,
                        value: _controller.customer.value.TaxNo ?? '',
                        onChanged: (value) =>
                            _controller.customer.value.TaxNo = value,
                      ),
                      // CommonDropDownUsingStringList(
                      //   label: 'Type',
                      //   isEnable: false,
                      //   value: _controller.customer.value.CustomerType ?? '',
                      //   dropDownElements: _controller.entityTypeList,
                      //   isMandatory: true,
                      //   onChanged: (String? newvalue) {
                      //     _controller.customer.value.CustomerType = newvalue;
                      //   },
                      //   validator: (p0) {
                      //     if (IsNullOrEmpty(_controller.customer.value.CustomerType)) {
                      //       return 'Customer Type'.tr + 'Is Required'.tr;
                      //     }
                      //     return null;
                      //   },
                      // )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class CompetitorPage extends StatelessWidget {
  const CompetitorPage({super.key});

  @override
  Widget build(BuildContext context) {
    var rightViewCompetitor =
        (checkRightWithVisibility('Quotation', 'QUO_Competitor', 'VIEW') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CUSTNEW_COMPETITOR', 'VIEW'));
    var rightAddCompetitor =
        (checkRightWithVisibility('Quotation', 'QUO_Competitor', 'EDIT') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CUSTNEW_COMPETITOR', 'EDIT'));
    return Obx(
      () => AutoScrollTag(
        key: const ValueKey(4),
        controller: _controller.singleChildScrollController,
        index: 4,
        child: CollapsibleCard(
          controller: _controller.competitorTileController,
          textStyle: stCCNonExpandedHeaderTextStyle,
          visible: !IsNullOrEmpty(KBasicInfoId.string) && rightViewCompetitor,
          onExpansionChanged: (isExpanded) async {
            if (isExpanded) {
              KIsLoading.value = true;
              _controller.update();
              _controller.competitorList.value = <CompetitorDataListModel>[];
              await _controller.getCompetetiorList();
              KIsLoading.value = false;
              _controller.update();
            }
          },
          header: 'Competitor'.tr,
          onPressedIconButton: () {
            _controller.onCompetitorTap(null);
          },
          showAddButton: !kIsApprovalPending.value && rightAddCompetitor,
          child: _controller.showCompLoading.isTrue
              ? const Center(child: CupertinoActivityIndicator())
              : _controller.competitorList.isNotEmpty
                  ? ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _controller.competitorList.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var item = _controller.competitorList[index];
                        return Competitor(competitor: item);
                      },
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(child: Text('No Records Found'.tr)),
                    ),
        ),
      ),
    );
  }
}

class Competitor extends StatelessWidget {
  const Competitor({super.key, required this.competitor});
  final CompetitorDataListModel competitor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.onCompetitorTap(competitor);
      },
      child: Card(
        elevation: 5,
        shape: stCardShape,
        child: ListTile(
          title: Text(competitor.CompetitorName ?? ''),
          trailing: Text('₹${competitor.Amount}'),
          subtitle: !IsNullOrEmpty(competitor.Remarks)
              ? Text(competitor.Remarks ?? '')
              : null,
        ),
      ),
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AutoScrollTag(
        key: const ValueKey(3),
        controller: _controller.singleChildScrollController,
        index: 3,
        child: CollapsibleCard(
          controller: _controller.productTileController,
          initiallyExpanded: _controller.isProductCardExpanded.value,
          textStyle: stCCNonExpandedHeaderTextStyle,
          groupWiseCard: kShowCardWiseGroupView,
          visible: (_controller.rightViewPRODUCT),
          onExpansionChanged: (expanded) async {
            if (expanded) {
              KIsLoading.value = true;
              // await _controller.getOrderProductById();
              await _controller.checkProductTabRights();
              await _controller.setProductRelatedData(true);
              KIsLoading.value = false;
            }
          },
          header: 'productsTab'.tr,
          child: _controller.showProdLoading.isTrue
              ? const Center(child: CupertinoActivityIndicator())
              : Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AmountSection(),
                    if (!kShowCardWiseGroupView)
                      const Divider(color: Colors.grey),
                    const ProductsTab(),
                    if (!kShowCardWiseGroupView)
                      const Divider(color: Colors.grey),
                    const TcsTdsTab(),
                    if (!kShowCardWiseGroupView)
                      if (_controller.showTDSAndTCS.isTrue)
                        const Divider(color: Colors.grey),
                    const ExtraChargeTab(),
                    if (!kShowCardWiseGroupView)
                      const Divider(color: Colors.grey),
                    // const CommissionTab(),
                    // const Divider(color: Colors.grey),
                    CardWiseStructure(
                      show: !kShowCardWiseGroupView,
                      child: CommonTextField(
                        label: 'Memo',
                        value: _controller.order.value.Memo ?? '',
                        onChanged: (value) =>
                            _controller.order.value.Memo = value,
                        maxLine: 3,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class AmountSection extends StatelessWidget {
  const AmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CardWiseStructure(
        show: kShowCardWiseGroupView,
        children: [
          // #region Titles like subtotal,total , totaltax, finalAmount
          OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              const IconWithText(
                'Sub Total :',
                padding: EdgeInsets.only(bottom: 5),
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
              ),
              IconWithText(
                getCurrencyFormat(_controller.currencySign,
                    _controller.finalSubTotal.toDouble()),
                padding: const EdgeInsets.only(bottom: 5),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              )
            ],
          ),
          OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              IconWithText(
                'Total ${_controller.taxHeader} :',
                padding: const EdgeInsets.only(bottom: 5),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black),
              ),
              IconWithText(
                getCurrencyFormat(_controller.currencySign,
                    _controller.finalTotalGST.toDouble()),
                padding: const EdgeInsets.only(bottom: 5),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black),
              )
            ],
          ),
          OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              const IconWithText(
                'Total :',
                padding: EdgeInsets.only(bottom: 5),
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
              ),
              IconWithText(
                getCurrencyFormat(_controller.currencySign,
                    _controller.finalTotal.toDouble()),
                padding: const EdgeInsets.only(bottom: 5),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black),
              )
            ],
          ),
          OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              const IconWithText(
                'Final Amount :',
                padding: EdgeInsets.only(bottom: 5),
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
              ),
              IconWithText(
                getCurrencyFormat(_controller.currencySign,
                    _controller.finalTotalCharge.toDouble()),
                padding: const EdgeInsets.only(bottom: 5),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black),
              )
            ],
          ),
          // #endregion
        ],
      ),
    );
  }
}

class ProductsTab extends StatelessWidget {
  const ProductsTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CardWiseStructure(
        show: !kShowCardWiseGroupView,
        child: ExpansionTile(
          initiallyExpanded: _controller.billingProductLists.length < 3,
          tilePadding: stTilePadding,
          childrenPadding: EdgeInsets.zero,
          title: const ExpansionTileTitle('Product List'),
          children: [
            if (_controller.rightEditPRODUCT)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  children: [
                    TextButton(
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
                            Text(' Add Product'.tr),
                          ],
                        )),
                      ),
                      onPressed: () async {
                        if (IsNullOrEmpty(kProductline)) {
                          showToastMessage('Please Select ProductLine',
                              Type: 3);
                          return;
                        }
                        int index = _controller.billingProductLists.length;
                        _controller.billingProductLists
                            .add(BillingProductListModel());
                        _controller.isProductCheckPassed = false;
                        var check = await showProductPopup(index);
                        if (check == true) {
                          _controller.isProductCheckPassed = true;
                        }
                        KIsLoading.value = true;
                        await Future.delayed(const Duration(milliseconds: 500),
                            () async {
                          if (_controller.isTextProduct &&
                              _controller.isProductCheckPassed &&
                              _controller.isAddCustomProductEnable) {
                            if (_controller
                                .billingProductLists[index].Name.isEmpty) {
                              _controller.billingProductLists.removeAt(index);
                            }
                          } else if (_controller.billingProductLists[index]
                              .ProductVariantId.isEmpty) {
                            _controller.billingProductLists.removeAt(index);
                          }
                          await _controller.finalAmount();
                          _controller.billingProductLists.refresh();
                          KIsLoading.value = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            if (_controller.billingProductLists.isNotEmpty)
              ListView.builder(
                padding: stListViewPadding,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _controller.billingProductLists.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  var item = _controller.billingProductLists[index];
                  return commonBillingProductsItemBuilder(
                    item,
                    currencysign: _controller.currencySign,
                    edit: () async {
                      Map<String, dynamic> currentIndex =
                          _controller.billingProductLists[index].toJson();
                      var check = await showProductPopup(index);
                      if (check != true) {
                        _controller.billingProductLists[index] =
                            BillingProductListModel.fromJson(currentIndex);
                      }
                    },
                    delete: () async {
                      if (!kIsApprovalPending.value) {
                        showDeleteAlert(() => _controller.deleteProduct(index));
                      }
                    },
                    showdescription: kIsTextProductDescriptionEnable,
                    editRight: _controller.rightEditPRODUCT,
                    deleteRight: _controller.rightDeletePRODUCT,
                  );
                },
              )
            else
              Text('No Records Found'.tr),
          ],
        ),
      ),
    );
  }
}

class TcsTdsTab extends StatelessWidget {
  const TcsTdsTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Visibility(
        visible: _controller.showTDSAndTCS.isTrue,
        child: CardWiseStructure(
          show: !kShowCardWiseGroupView,
          child: ExpansionTile(
            tilePadding: stTilePadding,
            title: const ExpansionTileTitle('TDS/TCS'),
            childrenPadding: EdgeInsets.zero,
            children: [
              Container(
                padding: stListViewPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: CommonDropDown(
                        label: 'TDS'.tr,
                        dropDownElements: _controller.orderTDSList,
                        value: _controller.order.value.TDSAccountId,
                        onChanged: (dynamic newvalue) async {
                          if (newvalue != null) {
                            _controller.order.value.TDSAccountId = newvalue.Id;
                            await _controller.calculateTDSAmount(null);
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: CommonTextField(
                        key: ObjectKey('TDSAmount${_controller.showTDSAndTCS}'),
                        label: 'TDS Amount'.tr,
                        value: (_controller.order.value.TDSAmount ?? 00)
                            .toString(),
                        textInputType: const TextInputType.numberWithOptions(
                            decimal: true, signed: true),
                        debounce: true,
                        onChanged: (String? newvalue) async {
                          _controller.order.value.TDSAmount =
                              double.tryParse(newvalue ?? '0');
                          await _controller.calculateTDSAmount(true);
                        },
                      ),
                    )
                  ],
                ),
              ),
              Container(
                padding: stListViewPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: CommonDropDown(
                        label: 'TCS'.tr,
                        dropDownElements: _controller.orderTCSList,
                        value: _controller.order.value.TCSAccountId,
                        onChanged: (dynamic newvalue) async {
                          if (newvalue != null) {
                            _controller.order.value.TCSAccountId = newvalue.Id;
                            await _controller.calculateTCSAmount(false);
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: CommonTextField(
                        key: ObjectKey('TCSAmount${_controller.showTDSAndTCS}'),
                        label: 'TCS Amount'.tr,
                        value: (_controller.order.value.TCSAmount ?? 00)
                            .toString(),
                        debounce: true,
                        textInputType: TextInputType.number,
                        onChanged: (String? newvalue) async {
                          _controller.order.value.TCSAmount =
                              double.tryParse(newvalue ?? '0');
                          await _controller.calculateTCSAmount(true);
                        },
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExtraChargeTab extends StatelessWidget {
  const ExtraChargeTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CardWiseStructure(
        show: !kShowCardWiseGroupView,
        child: ExpansionTile(
          // onExpansionChanged: (ex) async {
          //   if (ex) {
          //     await _controller.setExtraCharges();
          //   }
          // },
          initiallyExpanded: false,
          tilePadding: stTilePadding,
          childrenPadding: EdgeInsets.zero,
          title: ExpansionTileTitle('Extra Charges'.tr),
          children: [
            Visibility(
              visible: (checkRightWithVisibility(
                      'Quotation', 'QUO_EXTRACHARGE', 'ADD') ||
                  checkRightWithVisibility(
                      'CustomerOrderNew', 'CUSTNEW_EXTRACHARGE', 'ADD')),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  children: [
                    TextButton(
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
                              Text(
                                  ' ${'Add'.tr} ${'Extra Charge'.tr}'), // add Extra Charge
                            ],
                          ),
                        ),
                      ),
                      onPressed: () async {
                        if (IsNullOrEmpty(kProductline)) {
                          showToastMessage('Please Select ProductLine',
                              Type: 3);
                          return;
                        }
                        await _controller.getExtraChargesList();
                        int index = _controller.orderExtraCharges.length;
                        if (_controller.orderDetails.ExtrachargeList != null &&
                            _controller
                                .orderDetails.ExtrachargeList!.isNotEmpty) {
                          _controller.orderExtraCharges
                              .add(ExtraChargeDataViewModel());
                          _controller.orderExtraCharges[index].GSTStringData =
                              _controller.kGSTList
                                  .map((e) => e.Name ?? '')
                                  .toList();
                          _controller.orderExtraCharges[index].ExtraChargeList =
                              _controller.orderDetails.ExtrachargeList ?? [];
                          await openExtraChargeBottomSheet(index);
                        } else {
                          KIsLoading.value = false;
                          return;
                        }
                        KIsLoading.value = true;
                        await Future.delayed(const Duration(milliseconds: 500),
                            () async {
                          if (_controller.orderDetails.ExtrachargeList !=
                                  null &&
                              _controller
                                  .orderDetails.ExtrachargeList!.isNotEmpty) {
                            if (IsNullOrEmpty(_controller
                                    .orderExtraCharges[index].ExtraChargeId) &&
                                IsNullOrEmpty(_controller
                                    .orderExtraCharges[index].ChargeAmount)) {
                              _controller.orderExtraCharges.removeAt(index);
                            }
                          }
                          _controller.orderExtraCharges.refresh();
                          KIsLoading.value = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            if (_controller.orderExtraCharges.isNotEmpty)
              ListView.builder(
                padding: stListViewPadding,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: _controller.orderExtraCharges.length,
                itemBuilder: (BuildContext context, int index) {
                  ExtraChargeDataViewModel item =
                      _controller.orderExtraCharges[index];

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      item.Name ?? 'N/A',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color:
                              item.Name == null ? Colors.grey : Colors.black),
                    ),
                    subtitle: OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          item.ChargeAmount ?? '',
                        ),
                        IconWithText(
                          item.Tax ?? '0.0',
                        ),
                        IconWithText(
                          (item.ShowEffect ?? '') +
                              getCurrencyFormat(
                                  _controller.currencySign, item.ChargePrice),
                        ),
                      ],
                    ),
                    trailing: FittedBox(
                      fit: BoxFit.fill,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                FontAwesome.pencil_solid,
                                size: 20,
                                color: Colors.black,
                              ),
                              onPressed: () async {
                                await openExtraChargeBottomSheet(index);
                                _controller.orderExtraCharges.refresh();
                                _controller.update();
                              }),
                          const SizedBox(
                            width: 5,
                          ),
                          if (checkRightWithVisibility(
                                  'Quotation', 'QUO_EXTRACHARGE', 'DELETE') ||
                              checkRightWithVisibility('CustomerOrderNew',
                                  'CUSTNEW_EXTRACHARGE', 'DELETE'))
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                FontAwesome.trash_solid,
                                size: 20,
                                color: Colors.red,
                              ),
                              onPressed: () async {
                                showDeleteAlert(() async {
                                  await _controller.deleteExtraCharges(index);
                                });
                              },
                            ),
                        ],
                      ),
                    ),
                  );
                },
              )
            else
              Text('No Records Found'.tr),
          ],
        ),
      ),
    );
  }
}

class CommissionTab extends StatelessWidget {
  const CommissionTab({super.key});

  @override
  Widget build(BuildContext context) {
    RxString commissionAmount = ''.obs;
    return Obx(() {
      return CardWiseStructure(
        show: kShowCardWiseGroupView,
        children: [
          Visibility(
            visible: _controller.commissionViewRight ||
                _controller.commissionEditRight,
            child: FormBuilderSwitch(
              enabled: _controller.commissionEditRight,
              name: 'Commission',
              decoration: kShowCardWiseGroupView
                  ? const InputDecoration(border: InputBorder.none)
                  : const InputDecoration(),
              title: const ExpansionTileTitle('Commission'),
              initialValue: _controller.order.value.IsCommission,
              onChanged: (bool? isTrue) {
                _controller.showCommission.value = isTrue ?? false;
                _controller.order.value.IsCommission = isTrue;
                if (isTrue == false) {
                  _controller.order.value.CommissionType = null;
                  _controller.order.value.CommissionAmount = null;
                  _controller.order.value.CommissionTo = null;
                }
              },
            ),
          ),
          if (_controller.showCommission.value)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  CommonDropDown(
                      isEnable: _controller.commissionEditRight,
                      label: 'Commission Type',
                      dropDownElements: _controller.commissionTypeData,
                      validator: (dynamic p0) {
                        if (IsNullOrEmpty(
                            _controller.order.value.CommissionType)) {
                          return 'Commission Type${'Is Required'.tr}';
                        }
                        return null;
                      },
                      onChanged: (dynamic newSelectedValue) {
                        _controller.commissionTypeData = newSelectedValue.Id;
                      }),
                  CommonTextField(
                    isEnable: _controller.commissionEditRight,
                    label: 'Commission To',
                    value: _controller.order.value.CommissionTo ?? '',
                    onChanged: (value) =>
                        _controller.order.value.CommissionTo = value,
                    isMandatory: true,
                    validator: (String? value) {
                      if (IsNullOrEmpty(value)) {
                        return null;
                      }
                      return null;
                    },
                  ),
                  CommonTextField(
                    isEnable: _controller.commissionEditRight,
                    label: 'Commission Amount',
                    value: '${_controller.order.value.CommissionAmount ?? ''}',
                    onChanged: (value) {
                      _controller.order.value.CommissionAmount =
                          double.tryParse(value);
                      _controller.order.refresh();
                    },
                    isMandatory: true,
                    textInputType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                  ),
                  Obx(() {
                    commissionAmount.value = getCurrencyFormat(
                        _controller.currencySign,
                        (_controller.finalSubTotal.toDouble() -
                            (_controller.order.value.CommissionAmount ??
                                0.00)));
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const IconWithText(
                            'Revenue Amount :',
                            padding: EdgeInsets.only(bottom: 5),
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                          IconWithText(
                            key: ObjectKey(
                                'Commissionamount${commissionAmount.string}'),
                            commissionAmount.string,
                            padding: const EdgeInsets.only(bottom: 5),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          )
                        ],
                      ),
                    );
                  }),
                  const Divider(color: Colors.grey),
                ],
              ),
            ),
        ],
      );
    });
  }
}

showProductPopup(index) async {
  _controller.showProdPopupLoading.value = false;
  KIsLoading.value = true;
  final formKey = GlobalKey<FormBuilderState>();

  await _controller.getApplicableUomByProductId(
      _controller.billingProductLists[index].ProductId);
  _controller.billingProductLists[index].DiscountType ??= 2;
  await _controller.getTaxList();
  await _controller.getTaxListData();
  _controller.countAmount(index);
  KIsLoading.value = false;
  Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
  return Get.bottomSheet(
    barrierColor: Colors.black38,
    ignoreSafeArea: false,
    backgroundColor: Colors.white,
    isDismissible: false,
    isScrollControlled: true,
    shape: stCardShape,
    enableDrag: true,
    elevation: 5,
    Obx(() {
      return LoadingModel(
        child: SizedBox(
          height: Get.height * (GetPlatform.isIOS ? 0.55 : 0.6),
          child: _controller.showProdPopupLoading.value
              ? const Center(child: CupertinoActivityIndicator())
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconWithText('Total : ',
                              padding: EdgeInsets.zero,
                              showBoldAfterText: true,
                              boldText: getCurrencyFormat(
                                  _controller.currencySign,
                                  _controller
                                      .billingProductLists[index].TotalAmt)),
                          IconButton(
                              onPressed: () async {
                                if (formKey.currentState!.validate()) {
                                  if (Get.isBottomSheetOpen ?? false) {
                                    KIsLoading.value = true;
                                    await _controller.countAmount(index);
                                    await _controller.finalAmount();
                                    KIsLoading.value = false;
                                    Get.back(result: true);
                                  }
                                }
                              },
                              icon: const Icon(Icons.check)),
                        ],
                      ),
                    ),
                    const Divider(color: Colors.black),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                          child: FormBuilder(
                            key: formKey,
                            child: Column(children: [
                              const Text(
                                'Order save will save product details!',
                                style: TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                              CommonTextField(
                                key: ObjectKey(_controller.updateProductName),
                                isMandatory: true,
                                label: 'Product Name',
                                value: _controller
                                        .billingProductLists[index].Name ??
                                    '',
                                // onTap: () async { // commented as Custome Product can be added
                                //   await _controller.showProductNamePopup(index);
                                // },
                                onChanged: (String? newValue) {
                                  _controller.billingProductLists[index].Name =
                                      newValue;
                                },
                                icons: const Icon(Icons.search),
                                onIconTap: () async {
                                  await _controller.showProductNamePopup(index);
                                },
                                onFieldSubmitted: (a) async {
                                  await _controller.showProductNamePopup(index);
                                },
                                validator: (String? value) {
                                  if (_controller.isTextProduct &&
                                      _controller.isAddCustomProductEnable) {
                                    if (_controller.billingProductLists[index]
                                        .Name.isNotEmpty) {
                                      return null;
                                    }
                                    return 'Product Name'.tr + 'Is Required'.tr;
                                  } else if (_controller
                                          .billingProductLists[index]
                                          .Name
                                          .isEmpty ||
                                      _controller.billingProductLists[index]
                                          .ProductVariantId.isEmpty ||
                                      _controller.billingProductLists[index]
                                          .ProductId.isEmpty) {
                                    return 'Product Name'.tr + 'Is Required'.tr;
                                  }
                                  return null;
                                },
                              ),
                              CommonTextField(
                                visible: !_controller
                                    .customProductFieldNamesWithTokens,
                                label: 'HSN Code',
                                value: _controller.billingProductLists[index]
                                        .ItemHSNCode ??
                                    '',
                                onChanged: (value) => _controller
                                    .billingProductLists[index]
                                    .ItemHSNCode = value,
                              ),
                              CommonTextField(
                                visible: kIsTextProductDescriptionEnable,
                                label: 'Description',
                                value: _controller.billingProductLists[index]
                                        .ItemDescription ??
                                    '',
                                onChanged: (value) {
                                  _controller.billingProductLists[index]
                                      .ItemDescription = value;
                                },
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: CommonTextField(
                                        isMandatory: true,
                                        textInputType: const TextInputType
                                            .numberWithOptions(
                                            decimal: true, signed: true),
                                        label: 'Quantity',
                                        value:
                                            '${_controller.billingProductLists[index].Quantity ?? "0"}',
                                        debounce: true,
                                        onChanged: (value) async {
                                          _controller.billingProductLists[index]
                                                  .Quantity =
                                              double.tryParse(value) ?? 0.00;
                                          _controller.billingProductLists[index]
                                                  .NoOfUnit =
                                              _controller
                                                  .billingProductLists[index]
                                                  .Quantity;
                                          _controller.update();
                                          await _controller
                                              .onQtyChagneDecimalPoint(index);
                                        },
                                        validator: (String? value) {
                                          if (IsNullOrEmpty(value)) {
                                            return 'Quantity'.tr +
                                                'Is Required'.tr;
                                          } else if ((double.tryParse(
                                                      value ?? '0.00') ??
                                                  0.00) ==
                                              0.00) {
                                            return 'Enter Quantity more than zero !!';
                                          }
                                          return null;
                                        }),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: CommonDropDown(
                                      label: 'UOM',
                                      dropDownElements: _controller.listOfUOM,
                                      value: _controller
                                          .billingProductLists[index]
                                          .UnitConversionId,
                                      onChanged: (dynamic newvalue) {
                                        if (newvalue != null) {
                                          _controller.billingProductLists[index]
                                              .UnitConversionId = newvalue.Id;
                                          _controller.billingProductLists[index]
                                                  .UnitConversionUOM =
                                              newvalue.Name;
                                        }
                                      },
                                    ),
                                  )
                                ],
                              ),
                              CommonTextField(
                                visible: _controller.rightPRODUCT_PRICE,
                                // key: ObjectKey(
                                //     'rate ${_controller.billingProductLists[index].Rate}'),
                                isMandatory: true,
                                textInputType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true, signed: true),
                                label: _controller.rateHeader,
                                isEnable: _controller.editProductRate,
                                controller: TextEditingController.fromValue(
                                    TextEditingValue(
                                        text:
                                            '${_controller.billingProductLists[index].Rate ?? "0"}',
                                        selection: TextSelection.collapsed(
                                            offset:
                                                '${_controller.billingProductLists[index].Rate ?? "0"}'
                                                    .length))),

                                onChanged: (value) async {
                                  _controller.billingProductLists[index].Rate =
                                      double.tryParse(value);
                                  searchOnStoppedTyping.cancel();
                                  searchOnStoppedTyping = Timer(
                                    const Duration(
                                        seconds: 1, microseconds: 500),
                                    () async => await _controller
                                        .rateChangeDecimalPoint(index),
                                  );
                                },
                                validator: (String? value) {
                                  if (IsNullOrEmpty(value)) {
                                    return _controller.rateHeader +
                                        'Is Required'.tr;
                                  }
                                  if (((double.tryParse(value ?? '0.00') ??
                                              0.00) ==
                                          0.00) &&
                                      !_controller.allowZeroRateInProducts) {
                                    return 'Product Rate Should not be Zero';
                                  }
                                  return null;
                                },
                              ),
                              IconWithText(
                                '',
                                boldText:
                                    'MNRE : ${_controller.currencySign} ${_controller.billingProductLists[index].MNRERate ?? ""}',
                                alignment: Alignment.centerLeft,
                                visible: (_controller
                                        .billingProductLists[index].MNRERate !=
                                    null),
                              ),
                              if (_controller.isDiscountApply)
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 4,
                                      child: CommonTextField(
                                        textInputType: const TextInputType
                                            .numberWithOptions(
                                            decimal: true, signed: true),
                                        label: 'Discount',
                                        debounce: true,
                                        value:
                                            '${_controller.billingProductLists[index].DiscountAmount ?? "0.00"}',
                                        onChanged: (value) async {
                                          double check =
                                              double.tryParse(value) ?? 0.00;
                                          if (check > 100 &&
                                              _controller
                                                      .billingProductLists[
                                                          index]
                                                      .DiscountType ==
                                                  2) {
                                            showToastMessage(
                                                'Discount can not be more than 100%');
                                            return;
                                          } else {
                                            _controller
                                                .billingProductLists[index]
                                                .DiscountAmount = check;
                                          }
                                          await _controller
                                              .discountTaxChange(index);
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: CommonDropDown(
                                        label: 'Type',
                                        dropDownElements:
                                            _controller.discountTypeList,
                                        value: (_controller
                                                    .billingProductLists[index]
                                                    .DiscountType ??
                                                '2')
                                            .toString(),
                                        onChanged: (dynamic newvalue) async {
                                          if (newvalue != null) {
                                            _controller
                                                    .billingProductLists[index]
                                                    .DiscountType =
                                                int.parse(newvalue.Id);

                                            await _controller
                                                .discountTaxChange(index);
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              if (_controller.isDiscountApply &&
                                  _controller.rightPRODUCT_PRICE)
                                CommonDummyDropdown(
                                  key: ObjectKey(
                                      'DP ${_controller.billingProductLists[index].DiscountPrice}'),
                                  label: 'Discounted Price',
                                  isDisable: true,
                                  value: (_controller.billingProductLists[index]
                                              .DiscountPrice ??
                                          '0.00')
                                      .toString(),
                                ),
                              Row(
                                children: [
                                  if (_controller.rightEDIT_TAX)
                                    Expanded(
                                      flex: 2,
                                      child: CommonDropDownUsingStringList(
                                        label: '${_controller.taxHeader} %',
                                        dropDownElements:
                                            _controller.kInCardGSTList,
                                        value: (_controller
                                                    .billingProductLists[index]
                                                    .GSTString ??
                                                0)
                                            .toString(),
                                        onChanged: (String? newvalue) async {
                                          _controller.billingProductLists[index]
                                              .GSTString = newvalue;
                                          _controller.billingProductLists[index]
                                                  .GST =
                                              getDecimalFromPercentage(
                                                  newvalue);
                                          await _controller
                                              .discountTaxChange(index);
                                        },
                                      ),
                                    ),
                                  Expanded(
                                    flex: 2,
                                    child: CommonDummyDropdown(
                                      key: ObjectKey(
                                          'gst ${_controller.billingProductLists[index].GSTAmount}'),
                                      label: _controller.taxHeader,
                                      isDisable: true,
                                      value: (_controller
                                                  .billingProductLists[index]
                                                  .GSTAmount ??
                                              0.00)
                                          .toString(),
                                    ),
                                  ),
                                ],
                              ),
                            ]),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      );
    }),
  );
}

openExtraChargeBottomSheet(index) {
  RxBool popupLoading = false.obs;
  String amount = 'anytext';
  return Get.bottomSheet(
    ignoreSafeArea: false,
    backgroundColor: Colors.white,
    isDismissible: false,
    isScrollControlled: true,
    shape: stCardShape,
    enableDrag: true,
    elevation: 5,
    LoadingModel(
      child: SizedBox(
        height: Get.height * 0.6,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.topRight,
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: IconButton(
                  onPressed: () async {
                    if (Get.isBottomSheetOpen ?? false) {
                      Get.back();
                    }
                  },
                  icon: const Icon(Icons.check)),
            ),
            Expanded(
              child: Obx(() {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: popupLoading.value
                        ? const CupertinoActivityIndicator()
                        : Column(
                            children: [
                              CommonDropDown(
                                label: 'Charge Name',
                                value: _controller
                                    .orderExtraCharges[index].ExtraChargeId,
                                dropDownElements: _controller
                                    .orderExtraCharges[index].ExtraChargeList,
                                onChanged: (dynamic newValue) async {
                                  popupLoading.value = true;
                                  _controller.orderExtraCharges[index]
                                      .ExtraChargeId = newValue.Id;
                                  _controller.orderExtraCharges[index].Name =
                                      newValue.Name;
                                  await _controller.setExtraCharge(
                                      _controller.orderExtraCharges[index]
                                          .ExtraChargeId,
                                      index);
                                  popupLoading.value = false;
                                },
                              ),
                              CommonTextField(
                                key: ObjectKey(
                                    'amount${_controller.orderExtraCharges[index].ExtraChargeId}$amount'),
                                label: 'Charge Amount',
                                value: _controller.orderExtraCharges[index]
                                        .ChargeAmount ??
                                    '',
                                textInputType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                debounce: true,
                                onChanged: (String? newvalue) async {
                                  _controller.orderExtraCharges[index]
                                      .ChargeAmount = newvalue;
                                  amount = _controller
                                      .orderExtraCharges[index].ChargeAmount
                                      .toString();
                                  await _controller.chargeAmountChange(
                                      _controller.orderExtraCharges[index]
                                          .ChargeAmount,
                                      index);
                                },
                              ),
                              CommonDropDownUsingStringList(
                                label: '${_controller.taxHeader} %',
                                value: _controller.orderExtraCharges[index].Tax,
                                dropDownElements: _controller
                                    .orderExtraCharges[index].GSTStringData,
                                onChanged: (dynamic newValue) async {
                                  KIsLoading.value = true;
                                  _controller.orderExtraCharges[index].Tax =
                                      newValue;
                                  await _controller.extraChargeAmountChange(
                                      _controller.orderExtraCharges[index]
                                          .ChargeAmount,
                                      index,
                                      'true');
                                  KIsLoading.value = false;
                                },
                              ),
                              CommonDummyDropdown(
                                  key: ObjectKey(
                                      'ChargePrice${_controller.orderExtraCharges[index].ChargePrice ?? 0.0}'),
                                  label: 'Chargeble Price',
                                  boldValue: true,
                                  value: (_controller.orderExtraCharges[index]
                                              .ShowEffect ??
                                          '') +
                                      getCurrencyFormat(
                                          _controller.currencySign,
                                          _controller.orderExtraCharges[index]
                                              .ChargePrice))
                            ],
                          ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    ),
  );
}

class ShippingAddressToggle extends StatefulWidget {
  const ShippingAddressToggle({
    super.key,
  });

  @override
  State<ShippingAddressToggle> createState() => _ShippingAddressToggleState();
}

class _ShippingAddressToggleState extends State<ShippingAddressToggle> {
  bool switchState = false;
  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: const EdgeInsets.symmetric(horizontal: 5),
      title: const Text(
        'Same as Billing Address',
        style: TextStyle(
          fontSize: 15,
          color: Colors.blue,
        ),
      ),
      value: switchState,
      onChanged: (bool? isTrue) async {
        bool check =
            await _controller.onShippingAddressSwitchChanged(isTrue ?? false);
        if (!check) {
          setState(() {
            switchState = false;
          });
          await _controller.redirectToCustomerTab();
          showToastMessage('Please save Customer Details First');
        }
      },
    );
  }
}
