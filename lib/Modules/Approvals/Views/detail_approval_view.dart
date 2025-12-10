import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Approvals/Controllers/detail_approval_controller.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/CommonModules/View/notes_tab_view.dart';
import 'package:octabees/Modules/Expense/expense_edit/Controller/edit_expense_controller.dart';
import 'package:octabees/Modules/Expense/expense_edit/View/edit_expense_view.dart';
import 'package:octabees/Modules/Order/View/view_order_view.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Others/app.dart';
import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

late ApprovalDetailController _controller;

final _formKey = GlobalKey<FormBuilderState>();
final ScrollController _singleChildScrollController = ScrollController();
ScrollController documentController = ScrollController();
late EditExpenseController _editExpenseController;

class ApprovalDetail extends StatefulWidget {
  const ApprovalDetail({super.key});

  @override
  State<ApprovalDetail> createState() => _ApprovalDetailState();
}

class _ApprovalDetailState extends State<ApprovalDetail> {
  @override
  void initState() {
    _controller = Get.put(ApprovalDetailController());
    _controller.percentageController = TextEditingController();
    _controller.amountController = TextEditingController();
    // _editExpenseController = Get.lazyPut(EditExpenseController() as InstanceBuilderCallback);
    // try {
    //   _editExpenseController = Get.put(EditExpenseController());
    // } catch (e) {
    //   print(e);
    // }
    // _editExpenseController = Get.find<EditExpenseController>();
    // _editExpenseController = Get.lazyPut(EditExpenseController() as InstanceBuilderCallback);
    // Get.lazyPut(() => EditExpenseController());
    // _editExpenseController = Get.put(EditExpenseController());
    // Get.lazyPut<EditExpenseController>(() => EditExpenseController());
    super.initState();
    // _editExpenseController = Get.find<EditExpenseController>();
    _editExpenseController = EditExpenseController();
  }

  @override
  void dispose() {
    _controller.percentageController.dispose();
    _controller.amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('${_controller.title} Details'),
        body: Obx(
          () => _controller.showLoading.value
              ? const SizedBox.shrink()
              : const DetailPage(),
        ),
        resizeToAvoidBottomInset: true,
        bottomNavigationBar: const BottomNavigationBar(),
      ),
    );
  }
}

class BottomNavigationBar extends StatefulWidget {
  const BottomNavigationBar({super.key});

  @override
  State<BottomNavigationBar> createState() => _BottomNavigationBarState();
}

class _BottomNavigationBarState extends State<BottomNavigationBar> {
  final _rejectKey = GlobalKey<FormBuilderState>();
  var height = Get.height;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      height: kOrderType == 'Expense' ||
              kOrderType == 'CustomerOrderNew' ||
              kOrderType == 'Quotation'
          ? (height / 11) + 20
          : kOrderType == 'PurchaseOrder'
              ? height / 6
              : height / 15,
      color: Colors.white,
      child: Obx(() {
        if (!_controller.showApprovalButtons.value) {
          return const SizedBox.shrink();
        } else {
          return Column(
            children: [
              ShowFinalTotalAmountForOrder(
                currencySign: _controller.orderDetails.OrderList?.CurrencySign,
                totalAmount: _controller.order.value.TotalAmount,
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //approve Button
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10, right: 10),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _controller.getMaxAmountEmployeeUser();
                            onApproveButtonPressed();
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.green,
                          ),
                          icon: const Icon(Icons.check),
                          label: Text(
                            'Approve'.tr,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    //reject Button
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10, right: 10),
                        child: ElevatedButton.icon(
                          onPressed: () => onRejectButtonPressed(),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.red,
                          ),
                          icon: const Icon(Icons.close),
                          label: Text('Reject'.tr),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (kOrderType == 'PurchaseOrder')
                Expanded(
                  child: Container(
                    width: double.maxFinite,
                    margin: const EdgeInsets.only(left: 10, right: 10, top: 5),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ElevatedButton.icon(
                      onPressed: () async => await onQueryButtonPressed(),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.grey,
                      ),
                      icon: const Icon(Icons.question_mark_rounded),
                      label: Text('Query'.tr),
                    ),
                  ),
                ),

              //Send Back Button
              if (kOrderType == 'Expense')
                Expanded(
                  child: Container(
                    width: double.maxFinite,
                    margin: const EdgeInsets.only(left: 10, right: 10, top: 5),
                    child: ElevatedButton.icon(
                      onPressed: () => onSendBackButtonPressed(),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.blue,
                      ),
                      icon: const Icon(
                        IonIcons.arrow_undo,
                        size: 18,
                      ),
                      label: Text('Send Back'.tr),
                    ),
                  ),
                ),
            ],
          );
        }
      }),
    );
  }

  Future<void> onQueryButtonPressed() async {
    _controller.saveNoteForRaiseAQuery = Note();
    _controller.saveNoteForRaiseAQuery.Assignto =
        _controller.order.value.CreatedBy;
    await _controller.getNoteListasync();
    final formKey = GlobalKey<FormBuilderState>();
    Get.bottomSheet(
      Container(
        margin: const EdgeInsets.only(top: 50),
        height: Get.height / 1.2,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(() {
            return FormBuilder(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (_controller.noteListForRaiseAQuery.isNotEmpty)
                    Expanded(
                      child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: _controller.noteListForRaiseAQuery.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return NotesTree(
                              dateNote:
                                  _controller.noteListForRaiseAQuery[index],
                            );
                          }),
                    ),
                  const Divider(color: Colors.orange, height: 20),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: RichText(
                      text: const TextSpan(children: [
                        TextSpan(
                          text: 'Query Raised',
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20),
                        ),
                        TextSpan(
                          text: '*',
                          style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 20),
                        )
                      ]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      minLines: 3,
                      maxLines: 3,
                      decoration: const InputDecoration(
                          hintText: 'Add Comment Here...'),
                      onChanged: (String? noteContent) {
                        _controller.saveNoteForRaiseAQuery.NoteContent =
                            noteContent.value;
                      },
                      validator: (String? newSelectedValue) {
                        if (_controller
                            .saveNoteForRaiseAQuery.NoteContent.isEmpty) {
                          return 'Comment Is Required';
                        }
                        return null;
                      },
                    ),
                  ),
                  CommonDropDown(
                      label: 'Assign To',
                      dropDownElements: _controller.userList,
                      value: _controller.saveNoteForRaiseAQuery.Assignto,
                      validator: (dynamic newSelectedValue) {
                        if (_controller
                            .saveNoteForRaiseAQuery.Assignto.isEmpty) {
                          return 'Assign To Is Required';
                        }
                        return null;
                      },
                      onChanged: (dynamic newSelectedValue) async {
                        if (newSelectedValue != null) {
                          _controller.saveNoteForRaiseAQuery.Assignto =
                              newSelectedValue.Id;
                        }
                      }),
                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            var check = await _controller.saveNote();
                            if (Get.isBottomSheetOpen ?? false) {
                              Get.back();
                            }
                            if (check) {
                              showToastMessage('Query Raised Successfully',
                                  Type: 1);
                            }
                          }
                        },
                        child: const Text('Raise a Query')),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
      isDismissible: true,
      isScrollControlled: true,
      enableDrag: true,
      elevation: 5,
      ignoreSafeArea: false,
    );
  }

  void onSendBackButtonPressed() {
    showAlertDialog(
      'Approval',
      '',
      titleColor: Colors.black,
      content: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'Are you sure you want to Send Back?',
            ),
            FormBuilder(
              key: _rejectKey,
              child: CommonTextField(
                isMandatory: true,
                label: 'Comments'.tr,
                value: _controller.approvalDetails.Comments ?? '',
                onChanged: (String value) {
                  _controller.approvalDetails.Comments = value;
                },
                validator: (value) {
                  if (value.isEmpty) {
                    return 'Comment'.tr + 'Is Required'.tr;
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ),
      confirmColor: Colors.green,
      cancelText: 'Cancel',
      onCancel: () {
        _controller.approvalDetails.Comments = '';
      },
      confirmText: 'Send Back',
      onConfirm: () async {
        if (_rejectKey.currentState!.validate()) {
          Get.back();
          await _controller.saveApproval(null);
        } else {
          showToastMessage('Please Fill Required Detail.'.tr);
        }
      },
    );
  }

  void onRejectButtonPressed() {
    if (kOrderType == 'PurchaseOrder' ||
        kOrderType == 'Quotation' ||
        kOrderType == 'CustomerOrderNew' ||
        kOrderType == 'Leave' ||
        kOrderType == 'Expense' ||
        kOrderType == 'PurchaseRequisition' ||
        kOrderType == 'WorkOrder' ||
        kOrderType == 'Regularization') {
      if (kOrderType == 'PurchaseRequisition' &&
          _controller.rejectedStatusData.isEmpty) {
        showAlertDialog('Approval', '',
            titleColor: Colors.black,
            content: const SingleChildScrollView(
              child: Text(
                'The Purchase Requisition has no Rejected Status. Are you sure, you want to Reject it?',
                textAlign: TextAlign.justify,
              ),
            ),
            cancelColor: Colors.red,
            confirmColor: Colors.green,
            cancelText: 'No',
            onCancel: () {},
            confirmText: 'Yes', onConfirm: () async {
          Get.back();
          // rejectedAlertBox();
          approvedAlertBox(false);
        });
      } else {
        showAlertDialog(
          'Approval',
          '',
          titleColor: Colors.black,
          content: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  'Are you sure you want to Reject?',
                ),
                FormBuilder(
                  key: _rejectKey,
                  child: CommonTextField(
                    isMandatory: true,
                    label: 'Comments'.tr,
                    value: _controller.approvalDetails.Comments ?? '',
                    onChanged: (String value) {
                      _controller.approvalDetails.Comments = value;
                    },
                    validator: (value) {
                      if (value.isEmpty) {
                        return 'Comment'.tr + 'Is Required'.tr;
                      }
                      return null;
                    },
                  ),
                ),
                Visibility(
                  visible: kOrderType == 'PurchaseOrder' ||
                      kOrderType == 'CustomerOrderNew' ||
                      kOrderType == 'Quotation' ||
                      kOrderType == 'WorkOrder',
                  child: CommonDropDown(
                      label: 'Assign To',
                      dropDownElements: _controller.userList,
                      onChanged: (dynamic newSelectedValue) async {
                        _controller.approvalDetails.AssignTo =
                            newSelectedValue.Id;
                      }),
                ),
              ],
            ),
          ),
          confirmColor: Colors.red,
          cancelText: 'Cancel',
          onCancel: () {
            _controller.approvalDetails.Comments = '';
          },
          confirmText: 'Reject',
          onConfirm: () async {
            if (_rejectKey.currentState!.validate()) {
              Get.back();
              await _controller.saveApproval(false);
            } else {
              showToastMessage('Please Fill Required Detail.'.tr);
            }
          },
        );
      }
    }
    if (kOrderType == 'PaymentRequest' || kOrderType == 'Receive_Stock') {
      showAlertDialog(
        'Approval',
        '',
        titleColor: Colors.black,
        content: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'Are you sure you want to Reject?',
              ),
              FormBuilder(
                key: _rejectKey,
                child: CommonTextField(
                  isMandatory: true,
                  label: 'Comments'.tr,
                  value: _controller.approvalDetails.Comments ?? '',
                  onChanged: (String value) {
                    _controller.approvalDetails.Comments = value;
                  },
                  validator: (value) {
                    if (value.isEmpty) {
                      return 'Comment'.tr + 'Is Required'.tr;
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
        ),
        confirmColor: Colors.red,
        cancelText: 'Cancel',
        onCancel: () {},
        confirmText: 'Reject',
        onConfirm: () async {
          if (_rejectKey.currentState!.validate()) {
            Get.back();
            await _controller.saveApproval(false);
          } else {
            showToastMessage('Please Fill Required Detail.'.tr);
          }
        },
      );
    }
  }

  void onApproveButtonPressed() {
    if (kOrderType == 'PaymentRequest') {
      if (_formKey.currentState!.validate()) {
        showAlertDialog(
          'Approval',
          '',
          titleColor: Colors.black,
          content: const SingleChildScrollView(
            child: Text(
              'Are you sure you want to Approve?',
            ),
          ),
          confirmColor: Colors.green,
          cancelText: 'Cancel',
          onCancel: () {},
          confirmText: 'Approve',
          onConfirm: () async {
            Get.back();
            await _controller.saveApproval(true);
          },
        );
      } else {
        showToastMessage('Please Fill Required Detail.'.tr);
      }
    } else if (kOrderType == 'PurchaseRequisition') {
      if (_controller.approvedStatusData.isEmpty) {
        showAlertDialog('Approval', '',
            titleColor: Colors.black,
            content: const SingleChildScrollView(
              child: Text(
                'The Purchase Requisition has no Approved Status. Are you sure, you want to approve it?',
                textAlign: TextAlign.justify,
              ),
            ),
            cancelColor: Colors.red,
            confirmColor: Colors.green,
            cancelText: 'No',
            onCancel: () {},
            confirmText: 'Yes', onConfirm: () async {
          Get.back();
          approvedAlertBox(true);
        });
      } else {
        approvedAlertBox(true);
      }
    } else {
      showAlertDialog(
        'Approval',
        '',
        titleColor: Colors.black,
        content: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'Are you sure you want to Approve?',
              ),
              Visibility(
                visible: kOrderType == 'WorkOrder' ||
                    kOrderType == 'PurchaseOrder' ||
                    kOrderType == 'Quotation' ||
                    kOrderType == 'CustomerOrderNew' ||
                    kOrderType == 'Leave' ||
                    kOrderType == 'Receive_Stock' ||
                    kOrderType == 'Regularization',
                child: CommonTextField(
                  label: 'Comments'.tr,
                  value: _controller.approvalDetails.Comments ?? '',
                  onChanged: (String value) {
                    _controller.approvalDetails.Comments = value;
                  },
                  validator: (value) {
                    if (value.isEmpty) {
                      return 'Comment'.tr + 'Is Required'.tr;
                    }
                    return null;
                  },
                ),
              ),
              Visibility(
                visible: kOrderType == 'Expense',
                child: FormBuilder(
                  key: _formKey,
                  child: Column(
                    children: [
                      CommonTextField(
                        textInputType: stPriceTextInputType,
                        autovalidateMode: AutovalidateMode.always,
                        isMandatory: true,
                        label: 'Approved Amount'.tr,
                        value:
                            '${_controller.expenseDetail.value.LastApprovedAmount ?? _controller.expenseDetail.value.Amount}',
                        onChanged: (String value) {
                          _controller.approvalDetails.ApprovalValue = value;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Amount'.tr + 'Is Required'.tr;
                          } else if (value == '0' || value == '0.0') {
                            return 'Amount'.tr + ' can not be Zero'.tr;
                          }
                          return checkAmount(value);
                        },
                      ),
                      CommonTextField(
                        isMandatory: true,
                        label: 'Comments'.tr,
                        value: _controller.approvalDetails.Comments ?? '',
                        onChanged: (String value) {
                          _controller.approvalDetails.Comments = value;
                        },
                        validator: (value) {
                          if (value.isEmpty) {
                            return 'Comment'.tr + 'Is Required'.tr;
                          }
                          return null;
                        },
                      ),
                      // if((_controller.expenseDetail.value.Amount ?? 0) > (_editExpenseController.expenseCappingAmount.value))
                      // Obx((){

                      // }
                      //   child: Container(
                      //     child: Text('expense'),
                      //   ),
                      // )
                      Obx(
                        () {
                          if (_controller.showCapping.isTrue) {
                            return Container(
                              decoration: BoxDecoration(
                                border:
                                    Border.all(width: 1, color: Colors.grey),
                                color: const Color.fromARGB(255, 243, 84, 84),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey[400]!.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Center(
                                  child: Text(
                                    'The expense exceeds ${_controller.currencySign}${_controller.difference} above the balance cap. amount ${_controller.currencySign}${_controller.amount} from ${_controller.expenseCappingAmount} per ${_controller.duration}.',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return Container();
                          }
                        },
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        confirmColor: Colors.green,
        cancelText: 'Cancel',
        onCancel: () {
          _controller.approvalDetails.Comments = '';
        },
        confirmText: 'Approve',
        onConfirm: () async {
          if (kOrderType == 'Expense') {
            if (_formKey.currentState!.validate()) {
              Get.back();
              await _controller.saveApproval(true);
            } else {
              showToastMessage('Please Fill Required Detail.'.tr);
            }
          } else {
            Get.back();
            await _controller.saveApproval(true);
          }
        },
      );
    }
  }
}

class ShowFinalTotalAmountForOrder extends StatelessWidget {
  const ShowFinalTotalAmountForOrder(
      {super.key, this.currencySign, this.totalAmount});
  final String? currencySign;
  final double? totalAmount;
  @override
  Widget build(BuildContext context) {
    if (kOrderType == 'PurchaseOrder' ||
        kOrderType == 'CustomerOrderNew' ||
        kOrderType == 'Quotation') {
      return Expanded(
        child: Container(
          margin: const EdgeInsets.only(left: 10, right: 10, top: 5),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          child: OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Final Total Amount: ',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue)),
              Text(
                getCurrencyFormat(currencySign, totalAmount),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ],
          ),
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      controller: _singleChildScrollController,
      physics: const BouncingScrollPhysics(),
      child: Builder(builder: (context) {
        if (kOrderType == 'PurchaseOrder' ||
            kOrderType == 'WorkOrder' ||
            kOrderType == 'Quotation' ||
            kOrderType == 'CustomerOrderNew') {
          return const OrderDetailPage();
        }
        if (kOrderType == 'PaymentRequest') {
          return const PaymentRequestDetailPage();
        }
        if (kOrderType == 'Leave') {
          return const LeaveDetailPage();
        }
        if (kOrderType == 'Expense') {
          return const ExpenseDetailPage();
        }
        if (kOrderType == 'PurchaseRequisition') {
          return const PurchaseRequisitionDetailPage();
        }
        if (kOrderType == 'Receive_Stock') {
          return const ReceiveStockDetailPage();
        }
        if (kOrderType == 'Regularization') {
          return const RegularizationDetailPage();
        }
        return Center(child: Text(_controller.underDevelopment.value));
      }),
    );
  }
}

class PurchaseRequisitionDetailPage extends StatelessWidget {
  const PurchaseRequisitionDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonCustomerDetails(
              primaryId: '',
              visible: (_controller.purchaseRequisition.VendorName.hasValue),
              customerName: _controller.purchaseRequisition.VendorName ??
                  _controller.purchaseRequisition.CustomerName,
              email: _controller.purchaseRequisition.EmailId,
              address: _controller.purchaseRequisition.FullAddress,
              emailCallBack: () {
                launchURL(
                    url: _controller.purchaseRequisition.EmailId.value,
                    action: 'mailto');
              },
            ),
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    CommonOrderNoAndDateWidget(
                      orderNo:
                          '${_controller.purchaseRequisition.PurchaseRequisitionPrefixNo}',
                      orderDate: _controller.purchaseRequisition.RequestedDate,
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        CommonAddressWidget(
                            fullAddress: _controller.purchaseRequisition
                                    .ProjectBillingAddress ??
                                ''),
                      ],
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        CommonAddressWidget(
                            fullAddress: _controller.purchaseRequisition
                                    .ProjectShippingAddress ??
                                ''),
                      ],
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          visible: _controller.purchaseRequisition.RequiredOn !=
                              null,
                          'Required On : ',
                          boldText: GetDateInFormat(
                              _controller.purchaseRequisition.RequiredOn),
                          showBoldAfterText: true,
                          padding: const EdgeInsets.only(bottom: 5.0),
                          style: const TextStyle(
                            fontSize: header3,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    IconWithText(
                      alignment: Alignment.topLeft,
                      visible:
                          _controller.purchaseRequisition.AssignToName.hasValue,
                      'Assign To : ${_controller.purchaseRequisition.AssignToName}',
                      padding: const EdgeInsets.only(bottom: 5.0),
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        IconWithText(
                          visible:
                              _controller.purchaseRequisition.Note.hasValue,
                          'Note : ${_controller.purchaseRequisition.Note}',
                          padding: const EdgeInsets.only(bottom: 5.0),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconWithText(
                          '${_controller.purchaseRequisition.CreatedBy ?? 'N/A'} on ${GetDateInFormat(_controller.purchaseRequisition.RequestedDate, showDateTime: true)}',
                          iconColor: Colors.grey,
                          iconSize: header5,
                          icon: FontAwesome.pen_solid,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: header5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              shape: stCardShapeMini,
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              elevation: 5,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(10),
                child: const Text(
                  'Product',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                ),
              ),
            ),
            (_controller.requestedProductList.isEmpty)
                ? const Center(child: Text('No Records Found'))
                : ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _controller.requestedProductList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var item = _controller.requestedProductList[index];

                      return Card(
                        shape: stCardShape,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 5),
                        elevation: 5,
                        child: Container(
                          margin: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconWithText(
                                item.ProductName ?? '',
                                padding: stPaddingZero,
                              ),
                              CommonDescriptionWidget(
                                  description: item.ItemDescription.value),
                              OverflowBar(
                                alignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconWithText(
                                    '${item.Quantity ?? ""} ${item.UnitConversionUOM ?? ""}',
                                    boldText: 'Qty : ',
                                  ),
                                  IconWithText(
                                    '${item.Rate}',
                                    boldText: 'Price : ',
                                  ),
                                ],
                              ),
                              OverflowBar(
                                alignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconWithText(
                                    '${item.POQty ?? ""} ',
                                    boldText: 'PO Qty : ',
                                  ),
                                  IconWithText(
                                    '${item.RFQQty}',
                                    boldText: 'RFQ Qty : ',
                                  ),
                                ],
                              ),
                              IconWithText(
                                visible: item.AssignToName.hasValue,
                                '${item.AssignToName ?? ""} ',
                                boldText: 'Assign To : ',
                              ),
                              IconWithText(
                                visible: item.Remarks.hasValue,
                                '${item.Remarks}',
                                boldText: 'Remarks: ',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
          ],
        ),
      );
    });
  }
}

class ExpenseDetailPage extends StatelessWidget {
  const ExpenseDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          children: [
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonOrderNoAndDateWidget(
                      orderNo:
                          '${_controller.expenseDetail.value.ExpensePrefix}',
                      orderDate: _controller.expenseDetail.value.ExpenseDate,
                    ),
                    if (_controller.expenseDetail.value.TripName.hasValue ||
                        _controller.expenseDetail.value.Amount != null)
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconWithText(
                            _controller.expenseDetail.value.CategoryName ?? '',
                            visible: _controller
                                .expenseDetail.value.CategoryName.hasValue,
                            icon: FontAwesome.money_check_dollar_solid,
                            customSpace: '  ',
                            style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 15,
                                fontWeight: FontWeight.w700),
                          ),
                          IconWithText(
                            getCurrencyFormat(
                                '₹', _controller.expenseDetail.value.Amount),

                            // '${_controller.expenseDetail.value.Amount ?? 0.0}',
                            padding: const EdgeInsets.all(4.0),
                            //icon: FontAwesome.indian_rupee_sign,
                            iconColor: Colors.black,
                          ),
                        ],
                      ), //Amount and created date
                    IconWithText(
                      _controller.expenseDetail.value.ApprovedBy ?? '',
                      visible:
                          _controller.expenseDetail.value.ApprovedBy.hasValue,
                      icon: Icons.verified,
                    ),
                    if (_controller.expenseDetail.value.RequestedBy.hasValue ||
                        _controller.expenseDetail.value.StatusName.hasValue)
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconWithText(
                            _controller.expenseDetail.value.RequestedBy ?? '',
                            visible: _controller
                                .expenseDetail.value.RequestedBy.hasValue,
                            icon: FontAwesome.user_large_solid,
                            iconSize: 13,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                        ],
                      ), //Emp name and Status

                    IconWithText(
                      'Trip Name: ${_controller.expenseDetail.value.TripName ?? ''}',
                      // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                      visible:
                          _controller.expenseDetail.value.TripName.hasValue,
                      icon: FontAwesome.plane_departure_solid,
                      customSpace: '   ',
                    ),
                    IconWithText(
                      _controller.expenseDetail.value.OrderName ?? '',
                      // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                      customSpace: '  ',
                      icon: FontAwesome.link_solid,
                      visible:
                          _controller.expenseDetail.value.OrderName.hasValue,
                    ),
                    IconWithText(
                      _controller.expenseDetail.value.Description ?? '',
                      icon: Icons.chat,
                      visible:
                          _controller.expenseDetail.value.Description.hasValue,
                    ),
                    IconWithText(
                      'Created by ${_controller.expenseDetail.value.CreatedByName ?? 'N/A'} on ${GetDateInFormat(_controller.expenseDetail.value.CreatedDate, showDateTime: true)}',
                      // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                      padding: EdgeInsets.zero,
                      iconColor: Colors.grey,
                      iconSize: header5,
                      icon: FontAwesome.pen_solid,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: header5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Card(
            //   shape: cardShape,
            //   elevation: 10,
            //   color: Colors.white,
            //   child: Container(
            //       width: double.maxFinite,
            //       margin: const EdgeInsets.all(15),
            //       child: OverflowBar(
            //         children: [
            //           const Text(
            //             'Description: ',
            //             style: TextStyle(
            //                 fontSize: 15,
            //                 fontWeight: FontWeight.w400,
            //                 color: Colors.blue),
            //           ),
            //           Text(
            //             _controller.expenseDetail.value.Description ?? '',
            //             style: const TextStyle(
            //               fontSize: 15,
            //               fontWeight: FontWeight.w400,
            //             ),
            //           ),
            //         ],
            //       )),
            // ),
            CollapsibleCard(
              header: 'Documents',
              textStyle: stCCNonExpandedHeaderTextStyle,
              child: Obx(
                () => _controller.docLoading.isTrue
                    ? const Center(child: CircularProgressIndicator.adaptive())
                    : SizedBox(
                        height: _controller.expenseDocumentList.isEmpty
                            ? 50
                            : 150.0,
                        child: _controller.expenseDocumentList.isEmpty
                            ? Center(child: Text('No Records Found'.tr))
                            : Scrollbar(
                                controller: documentController,
                                radius: const Radius.circular(10),
                                interactive: true,
                                thumbVisibility: true,
                                child: ListView(
                                  controller: documentController,
                                  physics: const BouncingScrollPhysics(),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  children: _controller.expenseDocumentList.map(
                                    (item) {
                                      return GestureDetector(
                                        onTap: () {
                                          if (isImage(item.DocumentType)) {
                                            var imageUrl =
                                                '$kExpenseLocation${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}';

                                            Get.to(() => ImageZoomPage(
                                                imageUrl: imageUrl));
                                          } else {
                                            // var path = Uri.parse(
                                            //     '${KURL}Documents/Expense/${KTenantId}/${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}');
                                            var path = Uri.parse(
                                                '$kExpenseLocation${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}');
                                            launchUrl(path,
                                                mode: LaunchMode
                                                    .externalApplication);
                                            // Get.to(() => ImageZoomPage(
                                            //     imageUrl: path));
                                          }
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 120,
                                          padding: const EdgeInsets.all(5),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              CachedNetworkImage(
                                                height: 50,
                                                width: 50,
                                                imageUrl: getIconByExtension(
                                                    item.DocumentType ?? ''),
                                                progressIndicatorBuilder: (context,
                                                        url,
                                                        downloadProgress) =>
                                                    Center(
                                                        child:
                                                            LinearProgressIndicator(
                                                  color: Colors.grey.shade100,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  minHeight: 50,
                                                )),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Icon(Icons.error),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Text(
                                                  item.DocumentName ?? '',
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ).toList(),
                                ),
                              ),
                      ),
              ),
            ),
            const ExpenseHistory(),
          ],
        ),
      );
    });
  }
}

class LeaveDetailPage extends StatelessWidget {
  const LeaveDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          children: [
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconWithText(
                      _controller.leaveDetails.value.EmpName ?? '',
                      showOverflow: true,
                      icon: FontAwesome.user_large_solid,
                      iconSize: header2,
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: header1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          'Leave Type : ',
                          boldText:
                              ' ${_controller.leaveDetails.value.LeaveType ?? ''}',
                          showBoldAfterText: true,
                        ),
                        IconWithText(
                          (_controller.leaveDetails.value.ActualLeaves ?? 0) < 2
                              ? 'Day'
                              : 'Days',
                          boldText:
                              '${_controller.leaveDetails.value.ActualLeaves ?? ''} ',
                        ),
                      ],
                    ),
                    IconWithText(
                      'Applied Date: ',
                      boldText: GetDateInFormat(
                          _controller.leaveDetails.value.AppliedDate),
                      showBoldAfterText: true,
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        IconWithText(
                          'From: ',
                          boldText: GetDateInFormat(
                              _controller.leaveDetails.value.FromDate),
                          showBoldAfterText: true,
                        ),
                        IconWithText(
                          ' To: ',
                          boldText: GetDateInFormat(
                              _controller.leaveDetails.value.ToDate),
                          showBoldAfterText: true,
                        ),
                      ],
                    ),
                    OverflowBar(
                      children: [
                        const Text('Remarks: ',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                          '${_controller.leaveDetails.value.Comments ?? ''} ',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Colors.blue,
              // color: const Color.fromARGB(146, 33, 149, 243),
              elevation: 5,
              shape: stCardShapeMini,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        _controller.leaveDetails.value.LeaveType ?? '',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                    Text(
                      '${_controller.leaveDetails.value.ActualLeaves ?? ''}'
                      ' ${(_controller.leaveDetails.value.ActualLeaves ?? 0) < 2 ? 'Day' : 'Days'}',
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'LEAVE BALANCE ',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                          fontSize: 17),
                    ),
                    const SizedBox(
                      height: 8.0,
                    ),
                    Table(
                      border: const TableBorder(
                        horizontalInside: BorderSide(
                            width: 1,
                            color: Colors.grey,
                            style: BorderStyle.solid),
                        bottom: BorderSide(
                            width: 1,
                            color: Colors.grey,
                            style: BorderStyle.solid),
                      ),
                      children: [
                        TableRow(
                          children: [
                            TableCell(
                              child: Container(
                                alignment: Alignment.centerLeft,
                                child: const IconWithText(
                                  '',
                                  boldText: 'Leave Type',
                                ),
                              ),
                            ),
                            TableCell(
                              child: Container(
                                alignment: Alignment.center,
                                child: const IconWithText(
                                  '',
                                  boldText: 'Available Days',
                                ),
                              ),
                            ),
                          ],
                        ),
                        ..._controller.leaveBalanceList.map(
                          (element) => TableRow(
                            children: [
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  child: Text(element.Name ?? ''),
                                ),
                              ),
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Container(
                                  height: 30,
                                  alignment: Alignment.center,
                                  child: Text(element.Value ?? ''),
                                ),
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
          ],
        ),
      );
    });
  }
}

class PaymentRequestDetailPage extends StatelessWidget {
  const PaymentRequestDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          children: [
            Visibility(
              visible:
                  _controller.paymentReqDetails.value.OrderType != 'Expense',
              child: CommonCustomerDetails(
                primaryId: '',
                companyName: _controller.paymentReqDetails.value.EntityName,
                contactNo: _controller.paymentReqDetails.value.ContactNo,
                customerName: _controller.paymentReqDetails.value.ContactName,
                email: _controller.paymentReqDetails.value.EmailId,
                address: _controller.paymentReqDetails.value.FullAddress,
                emailCallBack: () {
                  launchURL(
                      url: _controller.paymentReqDetails.value.EmailId.value,
                      action: 'mailto');
                },
              ),
            ),
            Visibility(
              visible:
                  _controller.paymentReqDetails.value.OrderType != 'Expense',
              child: Card(
                shape: stCardShape,
                elevation: 10,
                color: Colors.white,
                child: Container(
                  width: double.maxFinite,
                  margin: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'PO Details',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: Colors.blue),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              await _controller.getPDFToDownload();
                            },
                            child: const Text(
                              'Show Details',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8.0,
                      ),
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'PO Amount: ',
                          ),
                          Text(
                            getCurrencyFormat(
                                _controller.currencySign,
                                _controller
                                    .paymentReqDetails.value.TotalOrderAmount),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Due Amount: ',
                          ),
                          Text(
                            getCurrencyFormat(
                                _controller.currencySign,
                                _controller
                                    .paymentReqDetails.value.OrderDueAmount),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Outstanding amount:  ',
                          ),
                          Text(
                            getCurrencyFormat(_controller.currencySign,
                                _controller.outstandingAmount),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Requested Details',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.blue),
                    ),
                    const SizedBox(
                      height: 8.0,
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Percentage:  ',
                        ),
                        Text(
                          '${_controller.paymentReqDetails.value.RequestedPercentage ?? 0} %',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Amount:  ',
                        ),
                        Text(
                          getCurrencyFormat(
                              _controller.currencySign,
                              _controller
                                  .paymentReqDetails.value.RequestedAmount),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Request Type:  ',
                        ),
                        Text(
                          '${_controller.paymentReqDetails.value.RequestType ?? 0}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    IconWithText(
                      _controller.paymentReqDetails.value.Description ?? '',
                      icon: Icons.chat,
                      visible: _controller
                          .paymentReqDetails.value.Description.hasValue,
                    ),
                  ],
                ),
              ),
            ),
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                margin: const EdgeInsets.all(15),
                child: FormBuilder(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        ' Approved Details',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Colors.blue),
                      ),
                      Visibility(
                        visible:
                            _controller.paymentReqDetails.value.OrderType !=
                                'Expense',
                        child: CommonTextField(
                          autovalidateMode: AutovalidateMode.always,
                          controller: _controller.percentageController,
                          textInputType: const TextInputType.numberWithOptions(
                              signed: true, decimal: true),
                          isMandatory: true,
                          labelColor: Colors.black,
                          label: 'Approved Percentage',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Percentage'.tr + 'Is Required'.tr;
                            } else if (value == '0' || value == '0.0') {
                              return 'Percentage'.tr + ' can not be Zero'.tr;
                            }

                            return null;
                          },
                          onChanged: (percent) {
                            _controller.pay.ApprovedPercentage =
                                double.tryParse(percent);
                            _onTextChanged(percent, '');
                          },
                          decoration: const InputDecoration(
                            suffix: Text(
                              '%',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      CommonTextField(
                        textInputType: const TextInputType.numberWithOptions(
                            signed: true, decimal: true),
                        autovalidateMode: AutovalidateMode.always,
                        controller: _controller.amountController,
                        isMandatory: true,
                        labelColor: Colors.black,
                        label: 'Approved Amount',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Amount'.tr + 'Is Required'.tr;
                          } else if (value == '0' || value == '0.0') {
                            return 'Amount'.tr + ' can not be Zero'.tr;
                          }
                          // return null;
                          return checkPaymentRequestAmount(value);
                        },
                        onChanged: (amount) {
                          // _controller.paymentReqDetails.value
                          //     .ApprovedAmount = double.tryParse(amount);
                          _controller.approvalDetails.ApprovalValue = amount;

                          if (_controller.paymentReqDetails.value.OrderType !=
                              'Expense') {
                            _onTextChanged('', amount);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          children: [
            //Basic Details
            const BasicDetails(),
            Card(
              shape: stCardShape,
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              elevation: 5,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.all(10),
                child: const Text(
                  'Product',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                ),
              ),
            ),
            if (_controller.showProductTabLoading.isTrue)
              Card(
                  shape: stCardShape,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  elevation: 5,
                  child: Container(
                    margin: const EdgeInsets.all(20),
                    width: double.maxFinite,
                    child: const Column(
                      children: [
                        CircularProgressIndicator.adaptive(),
                      ],
                    ),
                  ))
            else
              ShowStaticBillingProductList(
                billingProductList: _controller.billingProductList.toList(),
                currencySign: _controller.currencySign,
                taxHeader: _controller.taxHeader,
                isDiscountApply: _controller.isDiscountApply.value,
              ),
            if (_controller.showProductTabLoading.isFalse)
              TDSTCSWidget(
                listTDSTCS: _controller.listTDSTCS,
                showTDSTCS: _controller.showTDSAndTCS.value,
                currencySign: _controller.currencySign,
              ),
            if (_controller.showProductTabLoading.isFalse)
              ExtraChargeInProducts(
                extraChargeDetails: _controller.extraChargeDetails.toList(),
                currencySign: _controller.currencySign,
                textHeader: _controller.taxHeader,
                initiallyExpanded: true,
              ),
            ShowOtherDetailsForOrder(
                additionalFieldAnswers:
                    _controller.additionalFieldAnswers.toList()),
          ],
        ),
      );
    });
  }
}

class ReceiveStockDetailPage extends StatelessWidget {
  const ReceiveStockDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(children: [
        Card(
          shape: stCardShape,
          elevation: 10,
          color: Colors.white,
          child: Container(
            width: double.maxFinite,
            margin: const EdgeInsets.all(15),
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonOrderNoAndDateWidget(
                  orderNo:
                      '${_controller.invDetails.value.InventoryViewModel?.ReceiptNumber}${_controller.invDetails.value.InventoryViewModel?.InventoryNo}',
                  orderDate: _controller
                      .invDetails.value.InventoryViewModel?.InventoryDate,
                ),
                IconWithText(
                  _controller
                      .invDetails.value.InventoryViewModel?.WarehouseName,
                  padding: const EdgeInsets.only(bottom: 5),
                  style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.w500),
                ),
                IconWithText(
                  _controller
                          .invDetails.value.InventoryViewModel?.PoOrderNumber ??
                      '',
                  visible: !IsNullOrEmpty(_controller
                      .invDetails.value.InventoryViewModel?.PoOrderNumber),
                  customSpace: '  ',
                  // textAlign: TextAlign.justify,
                  icon: FontAwesome.money_bills_solid,
                  iconSize: 14,
                  showOverflow: true,
                  maxLine: 2,
                ),
                IconWithText(
                  _controller.invDetails.value.InventoryViewModel
                          ?.ReturnInvoiceReceiptNo ??
                      '',
                  visible: !IsNullOrEmpty(_controller.invDetails.value
                      .InventoryViewModel?.ReturnInvoiceReceiptNo),
                  customSpace: '  ',
                  // textAlign: TextAlign.justify,
                  icon: FontAwesome.money_bills_solid,
                  iconSize: 14,
                  showOverflow: true,
                  maxLine: 2,
                ),
                IconWithText(
                  _controller.invDetails.value.InventoryViewModel
                          ?.SearchCompanyName ??
                      '',
                  visible: !IsNullOrEmpty(_controller
                      .invDetails.value.InventoryViewModel?.SearchCompanyName),
                  customSpace: '  ',
                  // textAlign: TextAlign.justify,
                  icon: FontAwesome.store_solid,
                  iconSize: 14,
                  showOverflow: true,
                  maxLine: 2,
                ),
              ],
            ),
          ),
        ),
        CollapsibleCard(
          onExpansionChanged: (isOpening) => {
            if (isOpening) {_controller.getAllInventoryReceivedInfo()}
          },
          header: 'Documents',
          textStyle: stCCNonExpandedHeaderTextStyle,
          child: Obx(
            () => _controller.docLoading.isTrue
                ? const Center(child: CircularProgressIndicator.adaptive())
                : SizedBox(
                    height: _controller.inventoryReceivedModalInfo.isEmpty
                        ? 50
                        : 150.0,
                    child: _controller.inventoryReceivedModalInfo.isEmpty
                        ? Center(child: Text('No Records Found'.tr))
                        : Scrollbar(
                            controller: documentController,
                            radius: const Radius.circular(10),
                            interactive: true,
                            thumbVisibility: true,
                            child: ListView(
                              controller: documentController,
                              physics: const BouncingScrollPhysics(),
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              children:
                                  _controller.inventoryReceivedModalInfo.map(
                                (item) {
                                  return GestureDetector(
                                    onTap: () {
                                      if (isImage(item.ImageType)) {
                                        var imageUrl =
                                            ('${KURL}Uploads/Images/$KTenantId/${item.ImageName.value}');

                                        Get.to(() =>
                                            ImageZoomPage(imageUrl: imageUrl));
                                      } else {
                                        // var path = Uri.parse(
                                        //     '${KURL}Documents/Expense/${KTenantId}/${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}');
                                        var path = Uri.parse(
                                            '$kExpenseLocation${item.ImageName ?? ""}');
                                        launchUrl(path,
                                            mode:
                                                LaunchMode.externalApplication);
                                        // Get.to(() => ImageZoomPage(
                                        //     imageUrl: path));
                                      }
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      width: 120,
                                      padding: const EdgeInsets.all(5),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          CachedNetworkImage(
                                            height: 50,
                                            width: 50,
                                            imageUrl: getIconByExtension(
                                                item.ImageType ?? ''),
                                            progressIndicatorBuilder: (context,
                                                    url, downloadProgress) =>
                                                Center(
                                                    child:
                                                        LinearProgressIndicator(
                                              color: Colors.grey.shade100,
                                              backgroundColor:
                                                  Colors.transparent,
                                              minHeight: 50,
                                            )),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(Icons.error),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              item.ImageName ?? '',
                                              softWrap: false,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ).toList(),
                            ),
                          ),
                  ),
          ),
        ),
        CollapsibleCard(
            header: 'Product(s)',
            textStyle: stCCNonExpandedHeaderTextStyle,
            child: ShowStaticProductList(
              billingProductList: _controller.productList.toList(),
              currencySign: _controller.currencySign,
            )),
      ]);
    });
  }
}

class ShowOtherDetailsForOrder extends StatelessWidget {
  const ShowOtherDetailsForOrder({
    super.key,
    required this.additionalFieldAnswers,
  });
  final List<AdditionalFieldAnswerList> additionalFieldAnswers;
  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      header: 'Other Details',
      textStyle: stCCNonExpandedHeaderTextStyle,
      child: additionalFieldAnswers.isNotEmpty
          ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: additionalFieldAnswers.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                var additionalItem = additionalFieldAnswers[index];

                return Container(
                  padding: const EdgeInsets.only(left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        additionalItem.FieldName?.trimLeft() ?? '',
                        style: const TextStyle(
                            fontSize: header2, fontWeight: FontWeight.w500),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(5, 5, 0, 5),
                        child: Text(additionalItem.Answer ?? '',
                            style: const TextStyle(
                                fontSize: 13, color: Colors.grey),
                            textAlign: TextAlign.justify),
                      ),
                    ],
                  ),
                );
              },
            )
          : Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(8.0),
              child: Text('No Records Found'.tr),
            ),
    );
  }
}

class BasicDetails extends StatelessWidget {
  const BasicDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          CommonCustomerDetails(
            primaryId: (_controller.orderDetails.OrderList?.Id) ?? '',
            companyName: _controller.orderDetails.OrderList?.EntityName,
            contactNo: _controller.orderDetails.OrderList?.ContactNo,
            customerName: _controller.orderDetails.OrderList?.ContactName,
            email: _controller.orderDetails.OrderList?.EmailId,
            address: _controller.orderDetails.OrderList?.FullAddress ??
                _controller.orderDetails.OrderList?.CompAddress ??
                '',
            emailCallBack: () {
              launchURL(
                  url: _controller.orderDetails.OrderList?.EmailId.value ?? '',
                  action: 'mailto');
            },
          ),
          Card(
            shape: stCardShape,
            elevation: 10,
            color: Colors.white,
            child: Container(
              width: double.maxFinite,
              margin: const EdgeInsets.all(15),
              child: Column(
                // mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonOrderNoAndDateWidget(
                    orderNo:
                        '${_controller.orderDetails.OrderList?.OrderPrefixNo.value}',
                    orderDate: _controller.order.value.OrderDate,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: IconWithText(
                          getFormatedProductLineCategoryName(
                            _controller.orderDetails.OrderList?.ProductLineName,
                            _controller.orderDetails.OrderList?.CategoryName,
                            _controller.orderDetails.OrderList?.SubCategoryName,
                          ),
                          customSpace: '  ',
                          icon: FontAwesome.cubes_solid,
                          padding: stPaddingZero,
                          iconSize: 14,
                        ),
                      ),
                      StatusWidget(
                        _controller.orderDetails.OrderList?.StatusName ?? '',
                        colorCode:
                            _controller.orderDetails.OrderList?.ColorCode,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child:  commonConvertedOrderNumberCard(
                        number: '',
                        orderNumber: _controller
                                .orderDetails.OrderList?.ConvertPrefixNo ??
                            '',
                        orderName: _controller
                                .orderDetails.OrderList?.ConvertedEntityName ??
                            '',
                        show: true,
                      )),
                      if (kOrderType == 'PurchaseOrder')
                        ElevatedButton(
                          onPressed: () async {
                            await _controller.getPDFToDownload();
                          },
                          child: const Text(
                            'Show Details',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                    ],
                  ),
                  IconWithText(
                    _controller.orderDetails.OrderList?.OrderAssignees ?? '',
                    visible: _controller
                            .orderDetails.OrderList?.OrderAssignees.hasValue ??
                        false,
                    customSpace: ' ',
                    // textAlign: TextAlign.justify,
                    icon: FontAwesome.user_large_solid,
                    iconSize: 14,
                    showOverflow: true,
                    maxLine: 2,
                  ),
                  CommonAddressWidget(
                    fullAddress:
                        ' ${_controller.orderDetails.ShippingAddress?.FullAddress.value}',
                    addressIcon: FontAwesome.truck_arrow_right_solid,
                  ),
                  IconWithText(
                    'Created by ${_controller.orderDetails.OrderList?.CreatedByName ?? 'N/A'} on ${GetDateInFormat(_controller.order.value.CreatedDate, showDateTime: true)}',
                    iconColor: Colors.grey,
                    iconSize: header5,
                    icon: FontAwesome.pen_solid,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: header5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}

class ShowStaticProductList extends StatelessWidget {
  const ShowStaticProductList(
      {super.key,
      required this.billingProductList,
      required this.currencySign});

  final List<ProductAttributeListModel> billingProductList;
  final String currencySign;

  @override
  Widget build(BuildContext context) {
    if (billingProductList.isEmpty) {
      return Card(
          shape: stCardShape,
          margin:
              const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 5),
          elevation: 5,
          child: Container(
              width: double.maxFinite,
              padding: const EdgeInsets.all(10),
              alignment: Alignment.center,
              child: Text('No Records Found'.tr)));
    } else {
      return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: billingProductList.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          var item = billingProductList[index];
          return Card(
            shape: stCardShape,
            margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            elevation: 5,
            child: Container(
              margin: const EdgeInsets.all(10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${item.Variants}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.5,
                      ),
                    ),
                    Text(
                      'Current Stock : ${item.CurrentStock} ${item.ProductUom}',
                    ),
                    Visibility(
                        visible: item.TotalBookStock != null,
                        child: Text(
                          'Total Booked Stock : ${item.TotalBookStock} ${item.ProductUom}',
                        )),
                    Visibility(
                        visible: item.Adjustment != null,
                        child: Text(
                          'Receive Quantity : ${item.Adjustment} ${item.ProductUom}',
                        )),
                    Visibility(
                        visible: item.ProductPrice != null,
                        child: Text(
                          'Price : ${item.ProductPrice}',
                        )),
                    Visibility(
                        visible: item.WarehouseLocationName != null,
                        child: Text(
                          'Location : ${item.WarehouseLocationName}',
                        ))
                  ]),
            ),
          );
        },
      );
    }
  }
}

class RegularizationDetailPage extends StatelessWidget {
  const RegularizationDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          children: [
            Card(
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                width: double.maxFinite,
                margin: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconWithText(
                      _controller.regularizationListModel.value.FullName ?? '',
                      showOverflow: true,
                      icon: FontAwesome.user_large_solid,
                      iconSize: header2,
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: header1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        IconWithText(
                          'Check-In : ',
                          boldText: GetDateInFormat(
                              _controller
                                  .regularizationListModel.value.NewCheckIn,
                              showDateTime: true),
                          showBoldAfterText: true,
                        ),
                        IconWithText(
                          'Check-Out : ',
                          boldText: GetDateInFormat(
                              _controller
                                  .regularizationListModel.value.NewCheckOut,
                              showDateTime: true),
                          showBoldAfterText: true,
                        ),
                      ],
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        IconWithText(
                          'From: ',
                          boldText: GetDateInFormat(_controller
                              .regularizationListModel.value.FromDate),
                          showBoldAfterText: true,
                        ),
                        IconWithText(
                          ' To: ',
                          boldText: GetDateInFormat(
                              _controller.regularizationListModel.value.ToDate),
                          showBoldAfterText: true,
                        ),
                      ],
                    ),
                    OverflowBar(
                      children: [
                        const Text(
                          'Reason: ',
                        ),
                        Text(
                            '${_controller.regularizationListModel.value.Comments ?? ''} ',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

void _onTextChanged(percent, amount) {
  String value1 = percent;
  String value2 = amount;
  if (amount == '') {
    double number1 = double.tryParse(value1) ?? 0;
    if (number1 > 0.0) {
      double number2 =
          (_controller.paymentReqDetails.value.TotalOrderAmount ?? 0) *
              number1 /
              100;
      _controller.amountController.text = number2.toPrecision(4).toString();
    }
  } else if (percent == '') {
    double number2 = double.tryParse(value2) ?? 0;
    if (number2 > 0.0) {
      double number1 = number2 *
          100 /
          (_controller.paymentReqDetails.value.TotalOrderAmount ?? 0);
      _controller.percentageController.text = number1.toPrecision(2).toString();
    }
  }
}

String? checkAmount(String? expenseAmount) {
  try {
    double amount = expenseAmount.toDouble();
    if (amount < 0) {
      return 'enter positive value';
    }
    if (_controller.expenseDetail.value.LastApprovedAmount != null) {
      if (amount > _controller.expenseDetail.value.LastApprovedAmount.value) {
        return 'Enter Amount Less than Last Approval Amount.\n${_controller.expenseDetail.value.LastApprovedAmount.string}';
      }
    } else {
      if (amount > _controller.expenseDetail.value.Amount.value) {
        return ' Enter Approved Amount Less than Amount';
      }
    }
  } catch (ex) {
    InsertLog(ex);
    return 'Error Occured While Validating Field';
  }
  return null;
}

String? checkPaymentRequestAmount(String? approvedAmount) {
  try {
    double amount = approvedAmount.toDouble();
    if (amount < 0) {
      return 'enter positive value';
    }
    if (_controller.paymentReqDetails.value.ApprovedAmount != null) {
      if (amount > _controller.paymentReqDetails.value.ApprovedAmount.value) {
        return 'Enter Amount Less than Last Approval Amount.\n${_controller.paymentReqDetails.value.ApprovedAmount.string}';
      }
    }
    if (amount > _controller.paymentReqDetails.value.RequestedAmount.value) {
      return 'Enter Amount Less than Requested Amount.';
    }
  } catch (ex) {
    InsertLog(ex);
    return 'Error Occured While Validating Field';
  }
  return null;
}

approvedAlertBox(bool? flag) {
  showAlertDialog(
    'Approval',
    '',
    titleColor: Colors.black,
    content: SingleChildScrollView(
      child: Column(
        children: [
          Visibility(
            visible: flag == false,
            child: const Text(
              'Are you sure you want to Reject?',
            ),
          ),
          FormBuilder(
            key: _formKey,
            child: CommonTextField(
              isMandatory: (flag == true) ? false : true,
              label: 'Comments'.tr,
              value: _controller.approvalDetails.Comments ?? '',
              onChanged: (String value) {
                _controller.approvalDetails.Comments = value;
              },
              validator: (value) {
                if (value.isEmpty) {
                  return 'Comment'.tr + 'Is Required'.tr;
                }
                return null;
              },
            ),
          ),
        ],
      ),
    ),
    confirmColor: (flag == true) ? Colors.green : Colors.red,
    cancelText: 'Cancel',
    onCancel: () {
      _controller.approvalDetails.Comments = '';
    },
    confirmText: (flag == true) ? 'Approve' : 'reject',
    onConfirm: () async {
      if (flag == true) {
        Get.back();

        await _controller.saveApproval(true);
      } else {
        if (_formKey.currentState!.validate()) {
          Get.back();

          await _controller.saveApproval(false);
        } else {
          showToastMessage('Please Fill Required Detail.'.tr);
        }
      }
    },
  );
}
