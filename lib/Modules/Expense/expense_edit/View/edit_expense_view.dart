import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Expense/expense_edit/Controller/edit_expense_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';
import 'package:universal_io/io.dart';
import 'package:url_launcher/url_launcher.dart';

// final EditExpenseController _controller = Get.find<EditExpenseController>();
late EditExpenseController _controller;

class EditExpense extends StatefulWidget {
  const EditExpense({super.key});

  @override
  State<EditExpense> createState() => _EditExpenseState();
}

class _EditExpenseState extends State<EditExpense> {
  ScrollController documentController = ScrollController();

  @override
  void initState() {
    _controller = Get.put(EditExpenseController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<EditExpenseController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar(
          'Expense',
          actions: <Widget>[
            Obx(
              () => Visibility(
                visible: KBasicInfoId.value.hasValue &&
                    _controller.deleteRight.value &&
                    (((_controller.objExpense.value.StatusName ?? '')
                                .toLowerCase()
                                .replaceAll(' ', '') ==
                            'Sent Back'.toLowerCase().replaceAll(' ', '')) ||
                        ((_controller.objExpense.value.StatusName ?? '')
                                    .toLowerCase()
                                    .replaceAll(' ', '') !=
                                'Rejected'
                                    .toString()
                                    .toLowerCase()
                                    .replaceAll(' ', '')) &&
                            !_controller.isOneLevelApproved.value),
                child: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    // if(_controller.objExpense.value.)

                    showDeleteAlert(() async {
                      await _controller.RemoveExpense(
                          _controller.objExpense.value.Id ?? '');
                    });
                    _controller.update();
                  },
                ),
              ),
            )
          ],
        ),
        bottomNavigationBar: Obx(() {
          double height = Get.height;
          return Container(
            padding: const EdgeInsets.all(5),
            height:
                _controller.showSubmit.value && _controller.hideButton.isFalse
                    ? (height / 11) + 20
                    : height / 15,
            color: Colors.white,
            child: Column(
              children: [
                Visibility(
                  visible: _controller.showSubmit.value &&
                      _controller.hideButton.isFalse,
                  child: Expanded(
                    child: Container(
                      width: double.maxFinite,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: ElevatedButton(
                        style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.green),
                        child: Text(
                          'Save & Submit'.tr,
                          textAlign: TextAlign.center,
                        ),
                        onPressed: () async {
                          _controller.objExpense.value.IsSubmitted = true;
                          await _controller.validateAndSave(false, false, true);
                          await _controller.getExpenseById();
                        },
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(
                              left: 10, right: 10, top: 5),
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
                        visible: _controller.editRight.value &&
                            _controller.hideButton.isFalse &&
                            !_controller.isOneLevelApproved.value,
                        child: Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(
                                left: 10, right: 10, top: 5),
                            decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5))),
                            child: ElevatedButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.green,
                              ),
                              child: Center(
                                child: Text('save'.tr),
                              ),  
                              onPressed: () async {
                                await _controller.getMaxAmountEmployeeUser();
                                if(_controller.capping.isTrue){
                                  showAlertDialog(
                                    'Confirmation !',
                                    'The expense exceeds ${_controller.baseCurrency}${_controller.difference} above the balance cap. amount ${_controller.baseCurrency}${_controller.amount} from ${_controller.expenseCappingAmount} per ${_controller.duration}',
                                    cancelColor: Colors.red,
                                    onConfirm: () async{
                                      Get.back();
                                      await _controller.validateAndSave(false, false, true);
                                    }
                                  );
                                } else{
                                  await _controller.validateAndSave(false, false, true);
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const BouncingScrollPhysics(),
          child: Obx(
            () => FormBuilder(
              key: _controller.expenseFormKey,
              child: Container(
                margin: const EdgeInsets.all(10),
                child: _controller.initloading.value
                    ? Container()
                    : Column(
                        children: [
                          Visibility(
                              visible: _controller
                                      .objExpense.value.Id.hasValue &&
                                  ((_controller.objExpense.value.StatusName !=
                                              'Approved' &&
                                          _controller.objExpense.value
                                                  .StatusName !=
                                              'Rejected') &&
                                      _controller.objExpense.value
                                              .LastApprovedAmount !=
                                          null),
                              child: const ApprovalPage(
                                msg: 'Approval Is Pending For Expense',
                                margin: EdgeInsets.all(5),
                              )),
                          Card(
                            shape: stCardShape,
                            elevation: 10,
                            child: Container(
                              margin: const EdgeInsets.all(5),
                              padding: const EdgeInsets.all(5),
                              child: Column(
                                children: [
                                  CommonTextField(
                                      key: ObjectKey(
                                          'ExpensePrefix-${_controller.objExpense.value.ExpensePrefix}'),
                                      label: 'Expense #',
                                      isEnable: false,
                                      visible: _controller
                                          .objExpense.value.Id.hasValue,
                                      value: _controller
                                              .objExpense.value.ExpensePrefix ??
                                          ''),
                                  CommonDropDown(
                                    // key: ObjectKey(
                                    //     'ExpenseCategoryId-${_controller.objExpense.value.ExpenseCategoryId}'),
                                    isMandatory: true,
                                    value: _controller
                                        .objExpense.value.ExpenseCategoryId,
                                    label: 'Expense Category'.tr,
                                    dropDownElements: _controller.categoryList,
                                    onChanged: (dynamic newValue) {
                                      _controller
                                          .onExpenseCategoryChange(newValue);
                                    },
                                    validator: (value) {
                                      if (value == null &&
                                          (_controller.objExpense.value
                                                      .ExpenseCategoryId ??
                                                  '') ==
                                              '') {
                                        return 'Expense Category'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonDropDown(
                                    // key: ObjectKey(
                                    //     'ParentCategoryId-${_controller.objExpense.value.ParentCategoryId}'),
                                    value: _controller
                                        .objExpense.value.ParentCategoryId,
                                    label: 'Parent Category',
                                    dropDownElements:
                                        _controller.parentCategoryList,
                                    onChanged: (dynamic newValue) async {
                                      _controller.objExpense.value
                                          .ParentCategoryId = newValue.Id;

                                      // Code commented for resolving the Ticket T/24-25/1624 Point 1.
                                      //await _controller.showTravellingField(newValue.Id);
                                    },
                                  ),
                                  Visibility(
                                    //KM Textfield
                                    visible: _controller.enableSubField.isTrue,
                                    child: CommonTextField(
                                      isMandatory:
                                          _controller.kmparRateValdation.value,
                                      textInputType: stPriceTextInputType,
                                      value: (_controller.objExpense.value.Km ??
                                              '')
                                          .toString(),
                                      debounce: true,
                                      debounceDuration:
                                          const Duration(seconds: 2),
                                      label: _controller.subvalue.string,
                                      onChanged: (value) async {
                                        _controller.objExpense.value.Km =
                                            double.tryParse(value);
                                        await _controller.calculateKmRate();
                                      },
                                      validator: (value) {
                                        if (value.isEmpty &&
                                            _controller.objExpense.value.Km
                                                .string.isEmpty) {
                                          return '${_controller.subvalue}${'Is Required'.tr}';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  Visibility(
                                    visible: _controller.enableSubField.isTrue,
                                    child: CommonTextField(
                                      isMandatory:
                                          _controller.kmparRateValdation.value,
                                      isEnable:
                                          _controller.isDisableRate.isFalse,
                                      onChanged: (value) async {
                                        _controller.objExpense.value.RatePerKm =
                                            double.tryParse(value);
                                        await _controller.calculateKmRate();
                                      },
                                      debounce: true,
                                      debounceDuration: const Duration(
                                          seconds: 1, milliseconds: 500),
                                      textInputType: stPriceTextInputType,
                                      value: (_controller
                                                  .objExpense.value.RatePerKm ??
                                              '')
                                          .toString(),
                                      label: 'Rate/'.tr +
                                          _controller.subvalue.string,
                                      validator: (value) {
                                        if (value.isEmpty &&
                                            _controller.objExpense.value
                                                .RatePerKm.string.isEmpty) {
                                          return '${'Rate/'.tr}${_controller.subvalue}${'Is Required'.tr}';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),

                                  CommonDateTimePicker(
                                    // key: ObjectKey(
                                    //     'ExpenseDate${_controller.objExpense.value.ExpenseDate?.day.toString()}'),
                                    validator: (value) {
                                      if (value == null &&
                                          (_controller.objExpense.value
                                                      .ExpenseDate ??
                                                  '') ==
                                              '') {
                                        return 'Expense Date'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                    isMandatory: true,
                                    label: 'Expense Date',
                                    time: false,
                                    value: _controller
                                        .objExpense.value.ExpenseDate,
                                    onChanged: (DateTime? newValue) {
                                      _controller.objExpense.value.ExpenseDate =
                                          newValue;
                                    },
                                  ),
                                  Obx(
                                    () => Visibility(
                                      visible: _controller
                                          .kmparRateValdation.isFalse,
                                      child: CommonTextField(
                                          key: ObjectKey(
                                              'ExpenseAmountField${_controller.objExpense.value.Amount}'),
                                          textInputType: stPriceTextInputType,
                                          label: 'Amount',
                                          isMandatory: true,
                                          validator: (value) {
                                            if (value.isEmpty &&
                                                _controller.objExpense.value
                                                    .Amount.string.isEmpty) {
                                              return 'Amount'.tr +
                                                  'Is Required'.tr;
                                            } else {
                                              if ((_controller.objExpense.value
                                                          .Amount ??
                                                      0.00) ==
                                                  0) {
                                                return 'Amount Can Not Be Zero';
                                              }
                                            }
                                            return null;
                                          },
                                          isEnable: _controller
                                              .kmparRateValdation.isFalse,
                                          value: (_controller.objExpense.value
                                                      .Amount ??
                                                  '')
                                              .toString(),
                                          onChanged: (value) {
                                            _controller
                                                    .objExpense.value.Amount =
                                                double.tryParse(value);
                                            // _controller.amount.value = value;
                                          }),
                                    ),
                                  ),
                                  Obx(
                                    () => Visibility(
                                      key: ObjectKey(_controller
                                          .objExpense.value.Amount
                                          .toString()),
                                      visible:
                                          _controller.kmparRateValdation.isTrue,
                                      child: CommonDummyDropdown(
                                        label: 'Amount'.tr,
                                        isDisable: true,
                                        value: getCurrencyFormat(
                                            _controller.baseCurrency,
                                            _controller
                                                .objExpense.value.Amount),
                                        boldValue: true,
                                      ),
                                    ),
                                  ),
                                  CommonTextField(
                                    label: 'Reference',
                                    value: _controller
                                            .objExpense.value.Reference ??
                                        '',
                                    onChanged: (value) => _controller
                                        .objExpense.value.Reference = value,
                                  ),
                                  CommonDropDown(
                                    isEnable: !hasRights('EXP_BASIC', 'ISOWN'),
                                    label: 'Employee Name'.tr,
                                    value:
                                        _controller.objExpense.value.EmployeeId,
                                    dropDownElements: _controller.employeeList,
                                    onChanged: (dynamic newValue) {
                                      _controller.objExpense.value.EmployeeId =
                                          newValue.Id;
                                    },
                                    isMandatory: true,
                                    validator: (value) {
                                      if (value == null &&
                                          (_controller.objExpense.value
                                                      .EmployeeId ??
                                                  '') ==
                                              '') {
                                        return 'Employee Name'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  CommonDropDown(
                                    value: _controller
                                        .objExpense.value.PaymentTypeID,
                                    label: 'Payment Type'.tr,
                                    dropDownElements:
                                        _controller.paymentTypeList.toList(),
                                    onChanged: (dynamic newValue) {
                                      _controller.objExpense.value
                                          .PaymentTypeID = newValue.Id;
                                    },
                                    isMandatory: true,
                                    validator: (value) {
                                      if (value == null &&
                                          (_controller.objExpense.value
                                                      .PaymentTypeID ??
                                                  '') ==
                                              '') {
                                        return 'Payment Type'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  Visibility(
                                    visible: (hasRights('TRIP_BASIC', 'VIEW') ||
                                            hasRights('TRIP_BASIC', 'EDIT') ||
                                            hasRole('Administrator')) &&
                                        isModuleVisible('TRIP_BASIC'),
                                    child: CommonDropDown(
                                      value:
                                          _controller.objExpense.value.TripId,
                                      label: 'Trip',
                                      dropDownElements: _controller.tripList,
                                      onChanged: (dynamic newValue) {
                                        _controller.objExpense.value.TripId =
                                            newValue.Id;
                                      },
                                    ),
                                  ),

                                  CommonTextField(
                                    key: const ObjectKey('description'),
                                    // key: ObjectKey(
                                    //     'description${_controller.objExpense.value.Description}'),
                                    onChanged: (value) {
                                      _controller.objExpense.value.Description =
                                          value;
                                    },
                                    value: _controller
                                            .objExpense.value.Description ??
                                        '',
                                    maxLine: 3,
                                    label: 'Description'.tr,
                                    isMandatory:
                                        _controller.validateDescription,
                                    validator: (value) {
                                      if (value.isEmpty &&
                                          _controller.objExpense.value
                                              .Description.isEmpty) {
                                        return 'Description'.tr +
                                            'Is Required'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                  // // buildProjects(),
                                  if (kOrderType == 'Expense')
                                    _controller.isLoading.isTrue
                                        ? Container(
                                            height: 50,
                                          )
                                        : CommonTextField(
                                            key: ObjectKey(
                                                'PCL${_controller.objExpense.value.OrderName}'),
                                            isTextDisable: true,
                                            value: _controller.objExpense.value
                                                    .OrderName ??
                                                '',
                                            label:
                                                'Project / CO / Lead / Beneficiary',
                                            icons: const Icon(Icons.search),
                                            onChanged: null,
                                            onTap: () {
                                              _controller.showProjectPopup('');
                                            },
                                          ),
                                ],
                              ),
                            ),
                          ),
                          buildDocuments(context),
                          if (KBasicInfoId.value.hasValue)
                            const ExpenseHistory(),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDocuments(context) {
    ScrollController documentController = ScrollController();
    // if (IsNullOrEmpty(KBasicInfoId.value)) {
    //   return Container();
    // } else {
    return FormBuilder(
      // key: _controller.expenseFormKey,
      child: CollapsibleCard(
        header: 'Documents',
        addLabel: 'Upload Bill',
        showAddButton: !_controller.isOneLevelApproved.value &&
            _controller.hideButton.isFalse,
        textStyle: stCCNonExpandedHeaderTextStyle,
        onExpansionChanged: (expanded) async {
          if (expanded && (_controller.objExpense.value.Id ?? '') != '') {
            await _controller.getDocumentByReferenceId();
          } /*else if (expanded) {
            showToastMessage('Save Expense First', Type: 4);
          }*/
        },
        onPressedIconButton: () {
          showUploadOptions(context);
          _controller.update();
        },
        // textStyle: const TextStyle(color: Colors.grey),
        child: Obx(
          () => _controller.docLoading.isTrue
              ? const Center(child: CircularProgressIndicator.adaptive())
              : SizedBox(
                  height: _controller.expenseDocumentList.isEmpty ? 50 : 150.0,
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
                                int index = _controller.expenseDocumentList
                                    .indexOf(item);
                                return GestureDetector(
                                  onTap: () async {
                                    var path = Uri.parse(
                                        '$kExpenseLocation${item.UniqueDocumentName.value}${item.DocumentType.value}');
                                    await launchUrl(path,
                                        mode: LaunchMode.externalApplication);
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
                                                  url, downloadProgress) =>
                                              Center(
                                                  child:
                                                      LinearProgressIndicator(
                                            color: Colors.grey.shade100,
                                            backgroundColor: Colors.transparent,
                                            minHeight: 50,
                                          )),
                                          errorWidget: (context, url, error) =>
                                              const Icon(Icons.error),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            item.DocumentName ?? '',
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            OutlinedButton(
                                              onPressed: () {
                                                showDeleteAlert(() async {
                                                  await _controller
                                                      .RemoveExpenseDocument(
                                                          item.Id ?? '', item.DocumentName);
                                                  _controller
                                                      .expenseDocumentList
                                                      .removeAt(index);
                                                });
                                                _controller.update();
                                              },
                                              style: ButtonStyle(
                                                minimumSize:
                                                    MaterialStateProperty.all(
                                                        const Size(0, 30)),
                                                overlayColor:
                                                    MaterialStateProperty.all(
                                                        Colors.transparent),
                                                shape:
                                                    MaterialStateProperty.all(
                                                        RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          5.0),
                                                )),
                                                side: MaterialStateProperty.all(
                                                  const BorderSide(
                                                      color: Colors.blue,
                                                      width: 0.5),
                                                ),
                                              ),
                                              child: const Icon(
                                                LineAwesome.trash_alt,
                                                size: 15,
                                                color: Colors.blue,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            OutlinedButton(
                                              onPressed: () async {
                                                var path = Uri.parse(
                                                    '$kExpenseLocation${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}');
                                                await launchUrl(path,
                                                    mode: LaunchMode
                                                        .externalApplication);
                                              },
                                              style: ButtonStyle(
                                                minimumSize:
                                                    MaterialStateProperty.all(
                                                        const Size(0, 30)),
                                                overlayColor:
                                                    MaterialStateProperty.all(
                                                        Colors.transparent),
                                                shape:
                                                    MaterialStateProperty.all(
                                                        RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          5.0),
                                                )),
                                                side: MaterialStateProperty.all(
                                                  const BorderSide(
                                                      color: Colors.blue,
                                                      width: 0.5),
                                                ),
                                              ),
                                              child: const Icon(
                                                LineAwesome.download_solid,
                                                size: 15,
                                                color: Colors.blue,
                                              ),
                                            ),
                                          ],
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
    );
  }

  showUploadOptions(context) async {
    // if (((_controller.objExpense.value.Amount ?? 0.00) == 0.00) ||
    //     IsNullOrEmpty(_controller.objExpense.value.Description)) {
    //   await _controller.validateAndSave(false, false);
    // } else {

    if (_controller.expenseFormKey.currentState!.validate()) {
      Get.bottomSheet(
          Container(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    if (Platform.isIOS || Platform.isAndroid) {
                      Navigator.pop(context);
                      await _controller.takeAPhoto();
                      _controller.update();
                    } else {
                      showToastMessage(
                          "Take a Photo Feature isn's supported on you device",
                          Type: 3);
                    }
                    // Get.back();
                  },
                  child: const ListTile(
                    title: Text('Take Photo'),
                    leading: Icon(Icons.camera),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    Navigator.pop(context);
                    await _controller.uploadFile();
                    _controller.update();
                  },
                  child: const ListTile(
                    title: Text('Upload File'),
                    leading: Icon(Icons.file_copy),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: const ListTile(
                    title: Text('Cancel'),
                    leading: Icon(Icons.cancel),
                  ),
                ),
              ],
            ),
          ),
          elevation: 20.0,
          enableDrag: false,
          backgroundColor: Colors.white,
          isDismissible: false
          // shape: const RoundedRectangleBorder(
          //   borderRadius: BorderRadius.only(
          //     topLeft: Radius.circular(30.0),
          //     topRight: Radius.circular(30.0),
          //   ),
          // ),
          );

      // if ((_controller.objExpense.value.Id ?? '') != '') {
      //   await _controller.uploadFile();
      //   _controller.update();
      // } else {
      //   showToastMessage('Save Expense First.');
      //   return;
      // }
    } else {
      showToastMessage('Please Fill Required Details First');
    }
  }
}

class ExpenseHistory extends StatefulWidget {
  const ExpenseHistory({super.key});

  @override
  State<ExpenseHistory> createState() => _ExpenseHistoryState();
}

class _ExpenseHistoryState extends State<ExpenseHistory> {
  var expenseHistoryList = <HistoryDetails>[];
  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      visible: KBasicInfoId.value.hasValue,
      textStyle: stCCNonExpandedHeaderTextStyle,
      header: 'History',
      initiallyExpanded: false,
      onExpansionChanged: (p0) async {
        expenseHistoryList.clear();
        if (p0) {
          KIsLoading.value = true;
          try {
            var response = await APIRepository().GetDetailsById(
                'Expense', 'getExpenseHistory', KBasicInfoId.value);
            setState(() {
              expenseHistoryList = List<HistoryDetails>.from(
                  response.map((x) => HistoryDetails.fromJson(x)));
            });
          } catch (e) {
            InsertLog(e);
            showToastMessage('Error while fetching History.', Type: 2);
          }
          KIsLoading.value = false;
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: expenseHistoryList.isEmpty
            ? const Center(
                child: Text('No History Found'),
              )
            : ListView.separated(
                reverse: true,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: expenseHistoryList.length,
                separatorBuilder: (BuildContext context, int index) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Divider(
                      height: 0,
                      thickness: 2,
                      color: Colors.grey,
                    ),
                  );
                },
                itemBuilder: (BuildContext context, int index) {
                  if (expenseHistoryList.isEmpty) {
                    return const Center(
                      child: Text('No History Found'),
                    );
                  } else {
                    var item = expenseHistoryList[index];
                    item.StatusName = '';
                    if (item.IsSendBack == true) {
                      item.StatusName = 'Sent Back';
                    } else if (item.ExpenseIsSubmited == '1') {
                      item.StatusName = 'Submitted';
                    } else if (item.ApprovalStatus == true) {
                      item.StatusName = 'Approved';
                    } else {
                      item.StatusName = 'Rejected';
                    }
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonOrderNoAndDateWidget(
                          orderNo: item.Name,
                          orderNoIcon: FontAwesome.user_large_solid,
                          orderDateString: item.UpdatedDate,
                          orderNoTextStyle: const TextStyle(
                              color: Colors.blue, fontSize: header4),
                          orderNoIconColor: Colors.blue,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: IconWithText('Status: ',
                                  showBoldAfterText: true,
                                  boldText: item.StatusName,
                                  boldStyle: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: GetStatusColor(item.StatusName))),
                            ),
                            IconWithText(
                              'Amount: ',
                              showBoldAfterText: true,
                              boldText: getCurrencyFormat(
                                  '₹',
                                  double.tryParse(item.ApprovalValue ?? '0')),
                            ),
                          ],
                        ),
                        IconWithText(
                          item.Comments,
                          visible: item.Comments.hasValue,
                          icon: FontAwesome.comment_dots,
                          textAlign: TextAlign.justify,
                          padding: stPaddingZero,
                        ),
                      ],
                    );
                  }
                },
              ),
      ),
    );
  }
}
