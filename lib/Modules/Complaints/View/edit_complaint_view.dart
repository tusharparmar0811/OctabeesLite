import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/View/tasks_view.dart';
import 'package:octabees/Modules/Complaints/Controller/edit_complaint_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../CommonModules/View/notes_tab_view.dart';
import '../../Documents/View/documents_view.dart';
import '../../MediaGallary/View/media_gallary_view.dart';

late EditComplaintController _controller;
RxBool isCountryDependentLoading = false.obs;
RxBool orderNoDependent = false.obs;
RxBool orderDependentFields = false.obs;
RxBool isProductLineDependentLoading = false.obs;

class EditComplaintView extends StatefulWidget {
  const EditComplaintView({super.key});

  @override
  State<EditComplaintView> createState() => _EditComplaintViewState();
}

class _EditComplaintViewState extends State<EditComplaintView> {
  @override
  void initState() {
    // kOrderType = 'Complaint';

    isCountryDependentLoading.value = false;
    orderNoDependent.value = false;
    orderDependentFields.value = false;
    isProductLineDependentLoading.value = false;
    _controller = Get.put(EditComplaintController());
    super.initState();
  }

  @override
  void dispose() {
    isCountryDependentLoading.value = false;
    orderNoDependent.value = false;
    orderDependentFields.value = false;
    isProductLineDependentLoading.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        floatingActionButton: _controller.multiFloatingActionButton(),
        bottomNavigationBar: Container(
          margin: const EdgeInsets.only(bottom: 5),
          height: 40,
          child: Obx(
            () => Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Center(child: Text('Cancel'.tr)),
                    ),
                  ),
                ),
                Visibility(
                  visible: !kIsApprovalPending.value &&
                      (hasRights('COMPAINT_BASIC', 'EDIT') ||
                          hasRights('COMPAINT_BASIC', 'ADD') ||
                          hasRole('Administrator')),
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
                          final isvalid =
                              _controller.complaintKey.currentState!.validate();
                          if (isvalid) {
                            if (!_controller.showLoading.value) {
                              await _controller.saveTicket();
                              _controller.update();
                            }
                          } else {
                            showToastMessage('Please Fill Required Details');
                            return;
                          }
                          _controller.update();
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        appBar: commonAppBar(
          'Complaint',
          actions: <Widget>[
            Obx(
              () => Visibility(
                visible: !kIsApprovalPending.value &&
                    ((hasRights('COMPAINT_BASIC', 'DELETE') ||
                            hasRole('Administrator')) &&
                        KBasicInfoId.value.hasValue),
                child: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    showDeleteAlert(() async {
                      await _controller.deleteTicketById(KBasicInfoId.value);

                      _controller.update();
                    });
                  },
                ),
              ),
            ),
          ],
        ),
        body: const ComplaintDetailPage(),
      ),
    );
  }
}

class ComplaintDetailPage extends StatefulWidget {
  const ComplaintDetailPage({super.key});

  @override
  State<ComplaintDetailPage> createState() => _ComplaintDetailPageState();
}

class _ComplaintDetailPageState extends State<ComplaintDetailPage> {
  final ScrollController _singleChildScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        var complaint = _controller.complaint;
        if (_controller.showLoading.value) {
          return const SizedBox.shrink();
        } else {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            controller: _singleChildScrollController,
            physics: const BouncingScrollPhysics(),
            child: Container(
              margin: const EdgeInsets.fromLTRB(5, 10, 5, 10),
              child: Column(
                children: [
                  ApprovalPage(
                      margin: const EdgeInsets.all(5),
                      approvalDetail:
                          _controller.complaint.value.LastApprovalDetails),
                  Card(
                    shape: stCardShape,
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: FormBuilder(
                        key: _controller.complaintKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Visibility(
                              visible: KBasicInfoId.value.isEmpty,
                              child: CommonDropDown(
                                isMandatory: true,
                                label: 'Complaint Type',
                                value: complaint.value.OrderType,
                                onChanged: (dynamic value) async {
                                  KIsLoading.value = true;
                                  complaint.value.OrderType = value.Id ?? '';
                                  complaint.value.OrderId = null;
                                  complaint.value.OrderNo = null;
                                  orderNoDependent.value = true;
                                  await _controller
                                      .getSearchOrderListForComplaint(
                                          complaint.value.OrderType ?? '');
                                  orderNoDependent.value = false;
                                  KIsLoading.value = false;
                                  _controller.update();
                                },
                                dropDownElements: _controller.complaintTypeList,
                                validator: (value) {
                                  if (complaint.value.OrderType.isEmpty) {
                                    return 'Complaint Type'.tr +
                                        'Is Required'.tr;
                                  }
                                  return null;
                                },
                              ),
                            ),

                            if (complaint.value.Id.hasValue)
                              CommonDummyDropdown(
                                isDisable: true,
                                value: complaint.value.TicketPrefixNo ?? '',
                                label: 'Complaint No.',
                              ),

                            CommonTextField(
                              isEnable: KBasicInfoId.isEmpty ||
                                  complaint.value.OrderType == 'Customer',
                              controller: TextEditingController(
                                  text: complaint.value.CompanyName ?? ''),
                              label: 'Customer Name',
                              isMandatory: true,
                              icons: const Icon(Icons.search),
                              onChanged: (val) {
                                complaint.value.CompanyName = val;
                                if (val.isEmpty) {
                                  complaint.value.CompanyId = '';
                                  complaint.value.ContactNumber = '';
                                  complaint.value.ContactNo = '';
                                  complaint.value.EmailAddress = '';
                                }
                              },
                              onFieldSubmitted: (v) {
                                _controller.showBusinessPopup(
                                    complaint.value.CompanyName);
                              },
                              onIconTap: () {
                                _controller.showBusinessPopup(
                                    complaint.value.CompanyName);
                              },
                              validator: (value) {
                                if (complaint.value.CompanyId.isEmpty) {
                                  return 'Customer Name Is Required';
                                }
                                return null;
                              },
                            ),

                            CommonTextField(
                              isEnable: KBasicInfoId.isEmpty ||
                                  complaint.value.OrderType == 'Customer',
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('ContactNumber'),
                              directValidate: true,
                              textInputType: TextInputType.number,
                              controller: TextEditingController(
                                  text: complaint.value.ContactNo ?? ''),
                              label: 'Contact Number',
                              onChanged: (value) {
                                complaint.value.ContactNo = value;
                              },
                              validator: (String? contactNo) {
                                if (complaint.value.ContactNo.isEmpty) {
                                  return 'Contact Number'.tr + 'Is Required'.tr;
                                }
                                if (contactNo.hasValue &&
                                    _controller.validateContactNo) {
                                  if ((contactNo ?? '').length != 10) {
                                    return 'Contact Number must be of 10 digit'
                                        .tr;
                                  }
                                }
                                return null;
                              },
                            ),

                            //new add  case Order no
                            Obx(
                              () => Visibility(
                                child: orderNoDependent.value
                                    ? const CommonDummyDropdown(
                                        label: 'Order No')
                                    : CommonDropDown(
                                        isEnable: KBasicInfoId.isEmpty,
                                        visible: complaint.value.OrderType !=
                                            'Customer',
                                        value: complaint.value.OrderId ?? '',
                                        label: 'Order #',
                                        isMandatory: true,
                                        dropDownElements:
                                            _controller.orderComplaintList,
                                        onChanged: (dynamic newValue) async {
                                          orderDependentFields.value = true;
                                          _controller
                                              .onOrderNoChanged(newValue);
                                          orderDependentFields.value = false;
                                        },
                                        validator: (dynamic value) {
                                          if (complaint.value.OrderId.isEmpty) {
                                            return 'Order # Is Required';
                                          }
                                          return null;
                                        },
                                      ),
                              ),
                            ),

                            Obx(
                              () => isProductLineDependentLoading.value
                                  ? const CommonDummyDropdown(
                                      label: 'Product Line')
                                  : CommonDropDown(
                                      isMandatory: true,
                                      validator: (value) {
                                        if (complaint
                                            .value.ProductLineId.isEmpty) {
                                          return '${'Product Line'.tr}${'Is Required'.tr}';
                                        }
                                        return null;
                                      },
                                      value:
                                          complaint.value.ProductLineId ?? '',
                                      label: 'Product Line',
                                      dropDownElements: _controller.productLine,
                                      onChanged: (dynamic newValue) async {
                                        isProductLineDependentLoading.value =
                                            true;
                                        _controller.onProductLineChange(
                                            newValue.Id ?? '');
                                        isProductLineDependentLoading.value =
                                            false;
                                        _controller.update();
                                      },
                                    ),
                            ),
                            Obx(
                              () => isProductLineDependentLoading.value
                                  ? const CommonDummyDropdown(
                                      label: 'Product Category')
                                  : CommonDropDown(
                                      value:
                                          complaint.value.ProductCategory ?? '',
                                      label: 'Product Category',
                                      dropDownElements:
                                          _controller.productCategoryList,
                                      onChanged: (dynamic newValue) async {
                                        KIsLoading.value = true;
                                        isProductLineDependentLoading.value =
                                            true;
                                        complaint.value.ProductCategory =
                                            newValue.Id;
                                        complaint.value.SubProductCategory = '';
                                        complaint.value.ProductVariantId = '';
                                        complaint.value.ProductName = '';
                                        _controller.productSubCategory.clear();
                                        _controller.productVariant.clear();
                                        await _controller
                                            .getProductCategoryByParentId(
                                                newValue.Id ?? '');
                                        isProductLineDependentLoading.value =
                                            false;
                                        KIsLoading.value = false;
                                        _controller.update();
                                      },
                                      isMandatory: _controller
                                          .checkDynamicFieldValidaion(
                                              'ProductCategory'),
                                      validator: (value) {
                                        if (_controller
                                            .checkDynamicFieldValidaion(
                                                'ProductCategory')) {
                                          if (complaint
                                              .value.ProductCategory.isEmpty) {
                                            return 'Product Category'.tr +
                                                'Is Required'.tr;
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                            ),
                            Obx(
                              () => isProductLineDependentLoading.value
                                  ? const CommonDummyDropdown(
                                      label: 'Product Sub Catedgory')
                                  : CommonDropDown(
                                      value:
                                          complaint.value.SubProductCategory ??
                                              '',
                                      label: 'Product Sub Category',
                                      dropDownElements:
                                          _controller.productSubCategory,
                                      onChanged: (dynamic newValue) {
                                        KIsLoading.value = true;
                                        isProductLineDependentLoading.value =
                                            true;

                                        complaint.value.ProductSubCategory =
                                            newValue.Id;
                                        complaint.value.SubProductCategory =
                                            newValue.Id;
                                        complaint.value.ProductVariantId = '';
                                        complaint.value.ProductName = '';
                                        _controller.productVariant.clear();

                                        KIsLoading.value = false;
                                        isProductLineDependentLoading.value =
                                            false;

                                        _controller.update();
                                      },
                                      isMandatory: _controller
                                          .checkDynamicFieldValidaion(
                                              'ProductSubCategory'),
                                      validator: (value) {
                                        if (_controller
                                            .checkDynamicFieldValidaion(
                                                'ProductSubCategory')) {
                                          if (complaint.value.ProductSubCategory
                                              .isEmpty) {
                                            return 'Product Sub Category'.tr +
                                                'Is Required'.tr;
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                            ),
                            Obx(
                              () => isProductLineDependentLoading.value
                                  ? const CommonDummyDropdown(
                                      label: 'Product Variant')
                                  : CommonTextField(
                                      value: complaint.value.ProductName ?? '',
                                      label: 'Product Variant',
                                      onChanged: (value) {
                                        complaint.value.ProductVariantId =
                                            value;
                                      },
                                      onTap: () async {
                                        await _controller.onProductItemTap();
                                        // _controller.update();
                                      },
                                      isMandatory: _controller
                                          .checkDynamicFieldValidaion(
                                              'ProductVariant'),
                                      validator: (value) {
                                        if (_controller
                                            .checkDynamicFieldValidaion(
                                                'ProductVariant')) {
                                          if (complaint
                                              .value.ProductVariantId.isEmpty) {
                                            return 'Product Variant'.tr +
                                                'Is Required'.tr;
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                            ),
                            CommonMultiSelect(
                              label: 'Complaint Category',
                              initvalue: _controller.multComplaintCategory,
                              listOfItem: _controller.complaintCategoryDropDown,
                              onConfirm: (List<dynamic> results) {
                                KIsLoading.value = true;
                                _controller.multComplaintCategory.clear();
                                for (var item in results) {
                                  _controller.multComplaintCategory.addIf(
                                      !_controller.multComplaintCategory
                                          .contains(item.toString()),
                                      item.toString());
                                }
                                _controller.getComplaintSubCategoryById();
                                KIsLoading.value = false;
                              },
                              isMandatory:
                                  _controller.checkDynamicFieldValidaion(
                                      'ComplaintCategory'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'ComplaintCategory')) {
                                  if (_controller
                                      .multComplaintCategory.isEmpty) {
                                    return 'Complaint Category'.tr +
                                        'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            Obx(
                              () => _controller.updateComplaintSubCategory.value
                                  ? const CommonDummyDropdown(
                                      label: 'Complaint Sub Category')
                                  : CommonDropDown(
                                      value: complaint
                                              .value.ComplaintSubCategory ??
                                          '',
                                      label: 'Complaint Sub Category',
                                      dropDownElements:
                                          _controller.complaintSubCategoryList,
                                      onChanged: (dynamic newValue) {
                                        complaint.value.ComplaintSubCategory =
                                            newValue.Id;
                                      },
                                      isMandatory: _controller
                                          .checkDynamicFieldValidaion(
                                              'ComplaintSubCategory'),
                                      validator: (value) {
                                        if (_controller
                                            .checkDynamicFieldValidaion(
                                                'ComplaintSubCategory')) {
                                          if (complaint.value
                                              .ComplaintSubCategory.isEmpty) {
                                            return 'Complaint Sub Category'.tr +
                                                'Is Required'.tr;
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                            ),

                            Obx(
                              () => orderDependentFields.value
                                  ? CommonDummyDropdown(label: 'Assign To'.tr)
                                  : CommonMultiSelect(
                                      visible: hasRights('COMPAINT_BASIC',
                                              'EDITASSIGNTO') ||
                                          hasRole('Administrator'),
                                      label: 'Assign To'.tr,
                                      initvalue: _controller.assigneeList,
                                      listOfItem: _controller.userListComplaint,
                                      onConfirm: (List<dynamic> results) {
                                        _controller.assigneeList.clear();
                                        for (var item in results) {
                                          _controller.assigneeList.addIf(
                                              !_controller.assigneeList
                                                  .contains(item.toString()),
                                              item.toString());
                                        }
                                      },
                                      isMandatory: _controller
                                          .checkDynamicFieldValidaion(
                                              'AssignTo'),
                                      validator: (value) {
                                        if (_controller
                                            .checkDynamicFieldValidaion(
                                                'AssignTo')) {
                                          if (_controller
                                              .assigneeList.isEmpty) {
                                            return 'Assign To'.tr +
                                                'Is Required'.tr;
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                            ),
                            CommonDateTimePicker(
                              label: 'Service Date',
                              value: complaint.value.ServiceDate,
                              time: true,
                              onChanged: (DateTime? newValue) {
                                if (newValue != DateTime.now()) {
                                  complaint.value.ServiceDate = newValue;
                                }
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('ServiceDate'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'ServiceDate')) {
                                  if (complaint.value.ServiceDate == null) {
                                    return 'Service Date'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            Obx(
                              () => CommonDropDown(
                                isMandatory: true,
                                validator: (value) {
                                  if (value == null) {
                                    var validatenullvalue =
                                        IsNullOrEmpty(value);

                                    if (validatenullvalue &&
                                        complaint.value.Status.isEmpty) {
                                      return '${'Status'.tr}${'Is Required'.tr}';
                                    }
                                    return null;
                                  }
                                  if (value == 'processStatusView') {
                                    var validatevalue =
                                        IsNullOrEmpty(value.ProcessStatusId);
                                    if (validatevalue &&
                                        complaint.value.Status.isEmpty) {
                                      return '${'Status'.tr}${'Is Required'.tr}';
                                    }
                                    return null;
                                  }
                                  return null;
                                },
                                value: complaint.value.Status ?? '',
                                label: 'Status',
                                dropDownElements: _controller.statusList,
                                onChanged: (dynamic newValue) {
                                  complaint.value.Status = newValue.Id;
                                },
                              ),
                            ),
                            // CommonTextField(
                            //   value: complaint.value.SerialNo ?? '',
                            //   label: 'Serial Number',
                            //   onChanged: (value) {
                            //     complaint.value.SerialNo = value;
                            //   },
                            // ),
                            CommonDropDown(
                              visible: _controller.showPartnerName,
                              value: complaint.value.DealerId ?? '',
                              label: 'Partner Name',
                              dropDownElements: _controller.dealerList,
                              onChanged: (dynamic newValue) {
                                complaint.value.DealerId = newValue.Id;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('PartnerName'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'PartnerName')) {
                                  if (complaint.value.DealerId.isEmpty) {
                                    return 'Partner Name'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonDropDown(
                              value: complaint.value.ErrorMessageId ?? '',
                              label: 'Error Message',
                              dropDownElements: _controller.errorMessage,
                              onChanged: (dynamic newValue) {
                                complaint.value.ErrorMessageId = newValue.Id;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('ErrorMessage'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'ErrorMessage')) {
                                  if (complaint.value.ErrorMessageId.isEmpty) {
                                    return 'Error Message'.tr +
                                        'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              value: complaint.value.Description ?? '',
                              maxLine: 3,
                              label: 'Description',
                              onChanged: (value) {
                                complaint.value.Description = value;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('Description'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'Description')) {
                                  if (complaint.value.Description.isEmpty) {
                                    return 'Description'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonDropDown(
                              value: complaint.value.Priority ?? '',
                              label: 'Priority',
                              dropDownElements: _controller.priorityList,
                              onChanged: (dynamic newValue) {
                                complaint.value.Priority = newValue.Id;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('Priority'),
                              validator: (value) {
                                if (_controller
                                    .checkDynamicFieldValidaion('Priority')) {
                                  if (complaint.value.Priority.isEmpty) {
                                    return 'Priority'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              value: complaint.value.RequestedBy ?? '',
                              label: 'Requested By',
                              onChanged: (value) {
                                complaint.value.RequestedBy = value;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('RequestedBy'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'RequestedBy')) {
                                  if (complaint.value.RequestedBy.isEmpty) {
                                    return 'Requested By'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              value: complaint.value.ContactNumber ?? '',
                              label: 'Phone Number',
                              textInputType: TextInputType.number,
                              onChanged: (value) {
                                complaint.value.ContactNumber = value;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('PhoneNumber'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'PhoneNumber')) {
                                  if (complaint.value.ContactNumber.isEmpty) {
                                    return 'Phone Number'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              value: complaint.value.EmailAddress ?? '',
                              label: 'Email Address',
                              onChanged: (value) {
                                complaint.value.EmailAddress = value;
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('EmailAddress'),
                              validator: (value) {
                                if (_controller.checkDynamicFieldValidaion(
                                    'EmailAddress')) {
                                  if (complaint.value.EmailAddress.isEmpty) {
                                    return 'Email Address'.tr +
                                        'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            CommonDateTimePicker(
                              label: 'Close Date',
                              value: complaint.value.CloseDate,
                              time: true,
                              onChanged: (DateTime? newValue) {
                                if (newValue != DateTime.now()) {
                                  complaint.value.CloseDate = newValue;
                                }
                              },
                              isMandatory: _controller
                                  .checkDynamicFieldValidaion('CloseDate'),
                              validator: (value) {
                                if (_controller
                                    .checkDynamicFieldValidaion('CloseDate')) {
                                  if (complaint
                                      .value.ProductVariantId.isEmpty) {
                                    return 'Close Date'.tr + 'Is Required'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                            /////////////////////////////////////////
                            ///                                   ///
                            ///           Other Details           ///
                            ///                                   ///
                            /////////////////////////////////////////
                            Visibility(
                              visible: _controller
                                  .additionalFieldsWidgetList.isNotEmpty,
                              child:
                                  const GroupLabel(labelName: 'Other Details'),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _controller.additionalFieldsWidgetList
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _controller.loadExtraModules.value
                      ? Column(
                          children: [
                            const ImagesBuilder(),
                            const DocumentLibrary(),
                            NotesTab(),
                            CommonTaskList(callback: () async {
                              await Future.delayed(
                                  const Duration(milliseconds: 300));
                              _singleChildScrollController.animateTo(
                                _singleChildScrollController
                                    .position.maxScrollExtent,
                                curve: Curves.easeOut,
                                duration: const Duration(milliseconds: 300),
                              );
                            }),
                          ],
                        )
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
