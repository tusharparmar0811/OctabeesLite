import 'dart:convert';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:form_builder_extra_fields/form_builder_extra_fields.dart';
import 'package:get/get.dart';
import 'package:hand_signature/signature.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:octabees/Modules/Job/View/survey_form_view.dart';
import 'package:octabees/Modules/Materials/Controller/qc_inward_form_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/all_models.dart';

late QCFormController _controller;

class QCForm extends StatefulWidget {
  const QCForm({super.key});

  @override
  State<QCForm> createState() => _QCFormState();
}

class _QCFormState extends State<QCForm> {
  @override
  void initState() {
    _controller = Get.put(QCFormController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<QCFormController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return LoadingModel(
          child: Scaffold(
            appBar: commonAppBar(_controller.title.value),
            body: const BodyWidget(),
            bottomNavigationBar: _controller.qcFormReadOnly.value
                ? null
                : BottomAppBar(
                    height: 60,
                    color: Colors.white,
                    shadowColor: Colors.transparent,
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextButton.icon(
                              style: const ButtonStyle(
                                  backgroundColor:
                                      MaterialStatePropertyAll(Colors.green)),
                              onPressed: () async {
                                if (_controller.formKey.currentState!
                                    .validate()) {
                                  await _controller.saveFeedBack(true);
                                } else {
                                  showToastMessage(
                                      'Please fill all the required fields.');
                                }
                              },
                              icon: const Icon(
                                Icons.check,
                                color: Colors.white,
                              ),
                              label: const Text(
                                'PASS',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 18),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextButton.icon(
                              style: const ButtonStyle(
                                  backgroundColor:
                                      MaterialStatePropertyAll(Colors.red)),
                              onPressed: () async {
                                if (_controller.formKey.currentState!
                                    .validate()) {
                                  await _controller.saveFeedBack(false);
                                } else {
                                  showToastMessage(
                                      'Please fill all the required fields.');
                                }
                              },
                              icon: const Icon(Icons.close_rounded,
                                  color: Colors.white),
                              label: const Text(
                                'FAILED',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 18),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}

class BodyWidget extends StatelessWidget {
  const BodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: FormBuilder(
          key: _controller.formKey,
          child: Container(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Card(
                  shape: stCardShapeMini,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      overflowAlignment: OverflowBarAlignment.center,
                      children: [
                        Text(
                          _controller.selectedQCItem.ProductVariantName.value,
                          style: const TextStyle(fontSize: 18),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            'QC Qty(${_controller.selectedQCItem.Qty.toStringAsFixed(_controller.uomDecimalPoint)} ${_controller.selectedQCItem.Uom})',
                            style: const TextStyle(fontSize: 18),
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                if (_controller.qcFormData.value.GroupList.value.isEmpty)
                  Container(
                    margin: const EdgeInsets.all(15.0),
                    child: const Center(
                      child: Text('No Question Found',
                          style:
                              TextStyle(fontSize: 15.0, color: Colors.black)),
                    ),
                  )
                else
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount:
                        _controller.qcFormData.value.GroupList.value.length,
                    itemBuilder: (BuildContext context, int index) {
                      GroupDetails parent =
                          _controller.qcFormData.value.GroupList.value[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        elevation: 10,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (parent.GroupName.hasValue)
                                GroupLabel(
                                    padding:
                                        const EdgeInsets.only(left: 8, top: 8),
                                    labelName: parent.GroupName ?? ''),
                              if (parent.GroupName.hasValue)
                                const Divider(color: Colors.grey),
                              ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: parent.QuestionList?.length,
                                itemBuilder: (BuildContext context, int index) {
                                  var childrens = parent.QuestionList![index];
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    // mainAxisAlignment:
                                    //     MainAxisAlignment.end,
                                    children: KIsLoading.value == true
                                        ? <Widget>[]
                                        : buildQcFormChildren(
                                            childrens, context),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                //add QC from Passed and Failed Qty Boxes

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 05.0, bottom: 10.0, left: 5.0),
                          child: _controller.updatePassFail.value
                              ? CommonDummyDropdown(
                                  label: 'Passed Qty',
                                  value: _controller
                                      .qcProductData.value.PassedQty
                                      .toStringAsFixed(
                                          _controller.uomDecimalPoint),
                                )
                              : CommonTextField(
                                  isEnable: _controller.qcFormReadOnly.isFalse,
                                  value: _controller
                                      .qcProductData.value.PassedQty
                                      .toStringAsFixed(
                                          _controller.uomDecimalPoint),
                                  label: 'Passed Qty',
                                  debounce: true,
                                  debounceDuration: const Duration(
                                      seconds: 1, milliseconds: 500),
                                  onChanged: (value) async {
                                    _controller.qcProductData.value.PassedQty =
                                        value.toDouble();
                                  },
                                  isMandatory: true,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  textInputType: stPriceTextInputType,
                                  validator: (p0) {
                                    if (_controller.qcProductData.value
                                                .PassedQty ==
                                            null ||
                                        p0.isEmpty) {
                                      return 'Passed Qty Is Required'.tr;
                                    } else if (p0.toDouble() >
                                        _controller.quantity) {
                                      return 'Enter Qty is greater than Qc Qty!';
                                    }
                                    return _controller.validatePassFailQty();
                                  },
                                ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 05.0, bottom: 10.0, left: 5.0),
                          child: _controller.updatePassFail.value
                              ? CommonDummyDropdown(
                                  label: 'Failed Qty',
                                  value: _controller
                                      .qcProductData.value.FailedQty
                                      .toStringAsFixed(
                                          _controller.uomDecimalPoint),
                                )
                              : CommonTextField(
                                  isEnable: _controller.qcFormReadOnly.isFalse,
                                  value: _controller
                                      .qcProductData.value.FailedQty
                                      .toStringAsFixed(
                                          _controller.uomDecimalPoint),
                                  label: 'Failed Qty',
                                  onChanged: (value) async {
                                    _controller.qcProductData.value.FailedQty =
                                        value.toDouble();
                                  },
                                  isMandatory: true,
                                  debounce: true,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  validator: (p0) {
                                    if (_controller.qcProductData.value
                                                .FailedQty ==
                                            null ||
                                        p0.isEmpty) {
                                      return 'Failed Qty Is Required'.tr;
                                    } else if (p0.toDouble() >
                                        _controller.quantity) {
                                      return 'Enter Qty is greater than Qc Qty!';
                                    }
                                    return _controller.validatePassFailQty();
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}

List<Widget> buildQcFormChildren(QuestionDetails childrens, context) {
  List<Widget> childrenList = <Widget>[];
  RxBool hideBasedOnCondition = (childrens.IsShowOn ?? false).obs;

  if (childrens.QuestionTypeName == 'label') {
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : Padding(
              padding:
                  const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 10.0),
              child: RichText(
                text: TextSpan(
                  text: childrens.QuestionText,
                  style: TextStyle(
                      color: _controller.qcFormReadOnly.isFalse
                          ? Colors.blue
                          : Colors.grey),
                  children: !(childrens.IsMandatory ?? false)
                      ? null
                      : const <TextSpan>[
                          TextSpan(
                              text: ' *',
                              style: TextStyle(color: kMandatoryColor)),
                        ],
                ),
              ),
            ),
    );
  } else if (childrens.QuestionTypeName == 'ShortText') {
    AutovalidateMode? validateMode =
        ((childrens.QuestionText == 'Passed Quantity') ||
                (childrens.QuestionText == 'Failed Quantity'))
            ? AutovalidateMode.always
            : null;
    if ((childrens.QuestionText ?? '')
        .toLowerCase()
        .replaceAll(' ', '')
        .contains('Latitude'.toLowerCase().replaceAll(' ', ''))) {
      childrenList.add(
        Obx(
          () => ((childrens.IsShowOn ?? false) ||
                  (childrens.Answer.isEmpty &&
                      _controller.qcFormData.value.SurveyId.isEmpty))
              ? Container()
              : _controller.showLoading.isTrue
                  ? Container(
                      height: 50,
                    )
                  : Padding(
                      padding: const EdgeInsets.only(
                          top: 05.0, bottom: 10.0, left: 5.0),
                      child: CommonTextField(
                        isEnable: _controller.qcFormReadOnly.isFalse,
                        textInputType: const TextInputType.numberWithOptions(
                            decimal: true, signed: true),
                        icons:
                            const Icon(Icons.location_on, color: Colors.blue),
                        onIconTap: () async =>
                            await _controller.onLatitudeClick((value) {
                          _controller.showLoading.value = true;
                          childrens.Answer = value.toString();
                          _controller.update();
                          _controller.showLoading.value = false;
                        }),
                        value: childrens.Answer ?? '',
                        label: childrens.QuestionText ?? '',
                        isMandatory: childrens.IsMandatory ?? false,
                        validator: (p0) {
                          if (childrens.Answer.isEmpty) {
                            return (childrens.QuestionText ?? '') +
                                'Is Required'.tr;
                          }

                          return null;
                        },
                        onChanged: (value) {
                          childrens.Answer = value;
                        },
                      ),
                    ),
        ),
      );
    } else if ((childrens.QuestionText ?? '')
        .toLowerCase()
        .replaceAll(' ', '')
        .contains('Longitude'.toLowerCase().replaceAll(' ', ''))) {
      childrenList.add(
        Obx(
          () => hideBasedOnCondition.value
              ? Container()
              : _controller.showLoading.isTrue
                  ? Container(
                      height: 50,
                    )
                  : Padding(
                      padding: const EdgeInsets.only(
                          top: 05.0, bottom: 10.0, left: 5.0),
                      child: CommonTextField(
                        isEnable: _controller.qcFormReadOnly.isFalse,
                        textInputType: const TextInputType.numberWithOptions(
                            decimal: true, signed: true),
                        icons:
                            const Icon(Icons.location_on, color: Colors.blue),
                        onIconTap: () async =>
                            await _controller.onLongitudeClick((value) {
                          _controller.showLoading.value = true;
                          childrens.Answer = value.toString();
                          _controller.update();
                          _controller.showLoading.value = false;
                        }),
                        value: childrens.Answer ?? '',
                        label: childrens.QuestionText ?? '',
                        isMandatory: childrens.IsMandatory ?? false,
                        validator: (p0) {
                          if (childrens.Answer.isEmpty) {
                            return (childrens.QuestionText ?? '') +
                                'Is Required'.tr;
                          }
                          return null;
                        },
                        onChanged: (value) {
                          childrens.Answer = value;
                        },
                      ),
                    ),
        ),
      );
    } else {
      childrenList.add(
        hideBasedOnCondition.value
            ? Container()
            : Padding(
                padding:
                    const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 5.0),
                child: CommonTextField(
                  isEnable: _controller.qcFormReadOnly.isFalse,
                  value: childrens.Answer ?? '',
                  label: childrens.QuestionText ?? '',
                  onChanged: (value) {
                    childrens.Answer = value;
                  },
                  isMandatory: childrens.IsMandatory ?? false,
                  autovalidateMode: validateMode,
                  validator: (p0) {
                    if (childrens.Answer.isEmpty) {
                      return (childrens.QuestionText ?? '') + 'Is Required'.tr;
                    }
                    return null;
                    // return _controller.checkFillAndValidateQC(childrens);
                  },
                ),
              ),
      );
    }
  } else if (childrens.QuestionTypeName == 'LongText') {
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : Padding(
              padding:
                  const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 5.0),
              child: CommonTextField(
                isEnable: _controller.qcFormReadOnly.isFalse,
                value: childrens.Answer ?? '',
                label: childrens.QuestionText ?? '',
                isMandatory: childrens.IsMandatory ?? false,
                maxLine: 3,
                onChanged: (value) {
                  childrens.Answer = value;
                },
                validator: (p0) {
                  if (childrens.Answer.isEmpty) {
                    return (childrens.QuestionText ?? '') + 'Is Required'.tr;
                  }
                  return null;
                },
              ),
            ),
    );
  } else if (childrens.QuestionTypeName == 'Dropdown') {
    try {
      childrenList.add(
        hideBasedOnCondition.value
            ? Container()
            : CommonDropDownUsingStringList(
                isEnable: _controller.qcFormReadOnly.isFalse,
                label: childrens.QuestionText ?? '',
                value: childrens.Answer,
                isMandatory: childrens.IsMandatory ?? false,
                dropDownElements:
                    ((childrens.Options ?? '').split(',')).toList(),
                onChanged: (String? newValue) {
                  childrens.Answer = newValue.toString();
                  _controller.showDropdownBasedDependentQuestion(
                      childrens, true);
                },
                validator: (dynamic p0) {
                  if (childrens.Answer.isEmpty) {
                    return (childrens.QuestionText ?? '') + 'Is Required'.tr;
                  }
                  return null;
                },
              ),
      );
    } catch (ex) {
      childrenList.add(Text(childrens.Answer ?? ''));
    }
  } else if (childrens.QuestionTypeName == 'DropdownwithMultiSelect') {
    String oldAns = '';
    List<MultiSelectItem<String>> section = [];
    if (childrens.Options.hasValue) {
      var outputs = ((childrens.Options ?? '').split(',')).toList();
      for (var items in outputs) {
        // section.map((outputs)=> MultiSelectItem<String>(items, items),).toList();
        section.add(MultiSelectItem<String>(items, items));
      }
    }
    // .map((element) => MultiSelectItem(
    // element, element))
    // .toList();
    var initvalue =
        (childrens.Answer ?? '') != '' ? childrens.Answer?.split(',') : null;
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : Padding(
              padding:
                  const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: childrens.QuestionText,
                      style: TextStyle(
                          color: _controller.qcFormReadOnly.isFalse
                              ? Colors.blue
                              : Colors.grey),
                      children: !(childrens.IsMandatory ?? false)
                          ? null
                          : const <TextSpan>[
                              TextSpan(
                                  text: ' *',
                                  style: TextStyle(color: kMandatoryColor)),
                            ],
                    ),
                  ),
                  MultiSelectDialogField(
                    items: section,
                    // onSelectionChanged: (List results) {
                    //   oldAns = (child.Answer ?? '').toString();
                    //   child.Answer = results.join(',');
                    // },
                    // onSaved: (List<dynamic>? selectedValue) {
                    //   oldAns = (child.Answer ?? '').toString();
                    //   child.Answer = selectedValue?.join(',');
                    // },
                    confirmText: _controller.qcFormReadOnly.isFalse
                        ? null
                        : const Text(''),
                    cancelText: _controller.qcFormReadOnly.isFalse
                        ? null
                        : const Text(''),
                    buttonIcon: const Icon(Icons.expand_circle_down_outlined,
                        color: Colors.blue),
                    dialogHeight: 300,
                    title: const Text('Select any value',
                        style: TextStyle(color: Colors.black)),
                    selectedColor: Colors.blue,
                    buttonText: const Text('Select any value',
                        style: TextStyle(color: Colors.black)),
                    selectedItemsTextStyle:
                        const TextStyle(fontWeight: FontWeight.bold),
                    onConfirm: _controller.qcFormReadOnly.isFalse
                        ? (List results) async {
                            oldAns = (childrens.Answer ?? '').toString();
                            childrens.Answer = results.join(',');
                            await _controller
                                .showDropdownBasedDependentQuestion(
                                    childrens, true,
                                    oldAnswer: oldAns);
                          }
                        : (List results) {
                            //do nothing as this will suggest that this is read only
                            Fluttertoast.showToast(
                              msg: 'This field is readOnly You can not change',
                              toastLength: Toast.LENGTH_LONG,
                              gravity: ToastGravity.TOP,
                              timeInSecForIosWeb: 1,
                              backgroundColor: Colors.grey,
                              textColor: Colors.white,
                              fontSize: 16.0,
                            );
                          },
                    initialValue: initvalue ?? [],
                    searchable: true,
                    validator: !(childrens.IsMandatory ?? false)
                        ? null
                        : (List<dynamic>? p0) {
                            if (childrens.Answer.isEmpty) {
                              return (childrens.QuestionText ?? '') +
                                  'Is Required'.tr;
                            }
                            return null;
                          },
                  ),
                ],
              ),
            ),
    );
  } else if (childrens.QuestionTypeName == 'SerialNo' ||
      childrens.QuestionTypeName == 'SerialNoWithwarranty') {
    final serialNoController = TextEditingController();
    RxList<String> ansList = <String>[].obs;

    String modelAns = '';
    if ((childrens.Answer ?? '') != '') {
      ansList.value =
          ((childrens.Answer ?? '').trimLeft().trimRight().split(',')).toList();
    }
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextForSerialNo(
                  isEnable: _controller.qcFormReadOnly.isFalse,
                  controller: serialNoController,
                  label: childrens.QuestionText ?? '',
                  prefixIcon: const Icon(FontAwesome.barcode_solid),
                  suffixIcon: const Icon(Icons.add),
                  isMandatory: (childrens.IsMandatory ?? false),
                  onSubmitted: (v) {
                    modelAns = serialNoController.text;
                    if (modelAns != '') {
                      ansList.add(modelAns);
                    }
                    childrens.Answer = ansList.join(',');

                    serialNoController.clear();
                    ansList.refresh();
                    _controller.update();
                  },
                  onSuffixIconTap: () {
                    modelAns = serialNoController.text;
                    if (modelAns != '') {
                      ansList.add(modelAns);
                    }
                    childrens.Answer = ansList.join(',');
                    ansList.refresh();
                    serialNoController.clear();
                    _controller.update();
                  },
                  onPrefixIconTap: () async {
                    var ans = await _controller.scanCode();
                    if (ans.hasValue) {
                      ansList.add(ans);
                      childrens.Answer = ansList.join(',');
                    }
                    ansList.refresh();
                    serialNoController.clear();
                    _controller.update();
                  },
                  validator: (p0) {
                    modelAns = serialNoController.text;
                    if (modelAns != '') {
                      ansList.add(modelAns);
                    }
                    childrens.Answer = ansList.join(',');
                    serialNoController.clear();
                    if (childrens.Answer.isEmpty) {
                      return childrens.QuestionText.toString() +
                          'Is Required'.tr;
                    }
                    return null;
                  },
                ),
                Obx(
                  () => Container(
                    padding: const EdgeInsets.all(08),
                    child: Table(columnWidths: const {
                      0: FlexColumnWidth(10),
                      1: FlexColumnWidth(1),
                    }, children: [
                      for (int i = ansList.length; i > 0; i--)
                        TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(ansList[i - 1]),
                            ),
                            if (_controller.qcFormReadOnly.isFalse)
                              GestureDetector(
                                onTap: () {
                                  showDeleteAlert(() {
                                    _controller.qcFormData.refresh();
                                    ansList.removeAt(i - 1);
                                    childrens.Answer = ansList.join(',');
                                    ansList.refresh();
                                    _controller.update();
                                  });
                                },
                                child: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                          ],
                        )
                    ]),
                  ),
                ),
              ],
            ),
    );
  } else if (childrens.QuestionTypeName == 'Rating') {
    double initVal = double.tryParse(childrens.Answer ?? '0.00') ?? 0.00;
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : Padding(
              padding:
                  const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: childrens.QuestionText,
                      style: TextStyle(
                          color: _controller.qcFormReadOnly.isFalse
                              ? Colors.blue
                              : Colors.grey),
                      children: !(childrens.IsMandatory ?? false)
                          ? null
                          : const <TextSpan>[
                              TextSpan(
                                  text: ' *',
                                  style: TextStyle(color: kMandatoryColor)),
                            ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  RatingBar(
                    glow: true,
                    glowColor: Colors.blue,
                    glowRadius: 3.0,
                    initialRating: initVal,
                    allowHalfRating: true,
                    updateOnDrag: true,
                    unratedColor: Colors.black,
                    ignoreGestures: _controller.qcFormReadOnly.isTrue,
                    ratingWidget: RatingWidget(
                      half: const Icon(Icons.star_half_outlined,
                          color: Colors.amber),
                      empty: const Icon(Icons.star_border, color: Colors.blue),
                      full:
                          const Icon(Icons.star_outlined, color: Colors.amber),
                    ),
                    itemCount: 5,
                    itemSize: 30.0,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    onRatingUpdate: (rating) {
                      childrens.Answer = rating.toString();
                    },
                  ),
                  // const SizedBox(
                  //   height: 10,
                  // ),
                  // Text(childrens.Answer ?? '',
                  //     style: const TextStyle(color: Colors.black, fontSize: 15.0)),
                ],
              ),
            ),
    );
  } else if (childrens.QuestionTypeName == 'Signature') {
    HandSignatureControl control = HandSignatureControl(
      threshold: 0.01,
      smoothRatio: 0.65,
      velocityRange: 2.0,
    );
    try {
      RxBool imageLoading = false.obs;
      Uint8List? exportImage;
      if (childrens.Answer.hasValue) {
        var answer = childrens.Answer.toString().split(',')[1];
        exportImage = base64Decode(answer);
      }

      showSignaturepad() {
        if (_controller.qcFormReadOnly.isFalse) {
          return Get.bottomSheet(
              Container(
                padding: const EdgeInsets.all(8),
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.only(top: 10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.all(10),
                          decoration:
                              BoxDecoration(border: Border.all(width: 1)),
                          alignment: Alignment.center,
                          child: AspectRatio(
                            aspectRatio: 16 / 9,
                            child: HandSignature(
                              control: control,
                              type: SignatureDrawType.arc,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: CommonButton(
                                label: 'Clear',
                                backgoundColor: Colors.red,
                                onPressed: () {
                                  control.clear();
                                },
                              ),
                            ),
                            Expanded(
                              child: CommonButton(
                                label: 'Submit',
                                onPressed: () async {
                                  KIsLoading.value = true;
                                  imageLoading.value = true;
                                  ByteData? byteData =
                                      await control.toImage(fit: true);
                                  if (byteData != null) {
                                    exportImage = byteData.buffer.asUint8List(
                                        byteData.offsetInBytes,
                                        byteData.lengthInBytes);
                                    childrens.Answer =
                                        uint8ListTob64(exportImage!);
                                  } else {
                                    exportImage = null;
                                    childrens.Answer = '';
                                  }

                                  imageLoading.value = false;
                                  KIsLoading.value = false;
                                  _controller.update();
                                  Get.back();
                                },
                              ),
                            ),
                          ],
                        ),
                        CommonButton(
                          label: 'Back',
                          onPressed: () {
                            control.clear();
                            Get.back();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              backgroundColor: Colors.white,
              enableDrag: false,
              isDismissible: false,
              shape: stCardShape,
              elevation: 10);
        }
      }

      childrenList.add(
        hideBasedOnCondition.value
            ? Container()
            : Obx(
                () => Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 05.0,
                      bottom: 10.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: childrens.QuestionText,
                            style: TextStyle(
                                color: _controller.qcFormReadOnly.isFalse
                                    ? Colors.blue
                                    : Colors.grey),
                            children: !(childrens.IsMandatory ?? false)
                                ? null
                                : const <TextSpan>[
                                    TextSpan(
                                        text: ' *',
                                        style:
                                            TextStyle(color: kMandatoryColor)),
                                  ],
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        GestureDetector(
                          onTap: () {
                            showSignaturepad();
                          },
                          child: imageLoading.isFalse
                              ? exportImage != null
                                  ? AspectRatio(
                                      aspectRatio: 16 / 9,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(),
                                        ),
                                        child: Image.memory(exportImage!,
                                            fit: BoxFit.fitWidth),
                                      ),
                                    )
                                  : Container(
                                      height: 80,
                                      padding: const EdgeInsets.all(10.0),
                                      decoration: BoxDecoration(
                                        border: Border.all(),
                                      ),
                                      width: double.maxFinite,
                                      child: const Text('Click Here To Sign'),
                                    )
                              : const Center(
                                  child: CircularProgressIndicator.adaptive(),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      );
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  } else if (childrens.QuestionTypeName == 'FileUpload') {
    try {
      RxBool showDocumentLoading = false.obs;
      childrenList.add(
        hideBasedOnCondition.value
            ? Container()
            : Padding(
                padding: const EdgeInsets.only(top: 05.0, left: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: childrens.QuestionText,
                        style: const TextStyle(color: Colors.blue),
                        children: !(childrens.IsMandatory ?? false)
                            ? null
                            : const <TextSpan>[
                                TextSpan(
                                    text: ' *',
                                    style: TextStyle(color: kMandatoryColor)),
                              ],
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // if()
                        OutlineButtonIcon(
                          buttonName: 'Upload Document',
                          iconName: Icons.upload_file_outlined,
                          onPressed: () async {
                            showDocumentLoading.value = true;
                            await _controller.uploadDocument(childrens);
                            showDocumentLoading.value = false;
                            _controller.update();
                          },
                          iconSize: 15.0,
                        ),
                      ],
                    ),
                    if (showDocumentLoading.isTrue)
                      const Center(child: CircularProgressIndicator.adaptive())
                    else
                      (childrens.Documents!.isEmpty)
                          ? const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.0),
                              child: Center(
                                child: Text('No Records Found',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15.0,
                                        fontWeight: FontWeight.w500)),
                              ),
                            )
                          : SizedBox(
                              height: 150,
                              width: double.maxFinite,
                              child: Scrollbar(
                                controller: documentController,
                                radius: const Radius.circular(10),
                                thumbVisibility: true,
                                interactive: true,
                                child: ListView(
                                  physics: const BouncingScrollPhysics(),
                                  controller: documentController,
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  children: childrens.Documents!.map((item) {
                                    // var docpath = '${KURL}/Content/images/icons/${KTenantId}/';
                                    var index =
                                        childrens.Documents!.indexOf(item);
                                    return Container(
                                      padding: const EdgeInsets.all(5),
                                      width: 130,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          CachedNetworkImage(
                                            width: 50,
                                            imageUrl: getIconByExtension(
                                                item.DocumentType ?? ''),
                                            // documentLocation +
                                            //     (item.UniqueDocumentName ?? '') +(item.DocumentType ?? ''),
                                            progressIndicatorBuilder: (context,
                                                    url, downloadProgress) =>
                                                Center(
                                              child: LinearProgressIndicator(
                                                color: Colors.grey.shade100,
                                                backgroundColor:
                                                    Colors.transparent,
                                                minHeight: 50,
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(Icons.error),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            item.DocumentName ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              OutlinedButton(
                                                onPressed: () {
                                                  showDeleteAlert(() async {
                                                    await _controller
                                                        .removeDocument(
                                                            childrens,
                                                            item.Id ?? '');
                                                    childrens.Documents
                                                        ?.removeAt(index);
                                                    childrens.Documents =
                                                        await _controller
                                                            .getImageList(
                                                                childrens
                                                                    .QuestionId,
                                                                false);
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
                                                  side:
                                                      MaterialStateProperty.all(
                                                    const BorderSide(
                                                        color: Colors.blue,
                                                        width: 0.5),
                                                  ),
                                                ),
                                                child: const Icon(
                                                  LineAwesome.trash_alt_solid,
                                                  size: 15,
                                                  color: Colors.blue,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              OutlinedButton(
                                                onPressed: () async {
                                                  KIsLoading.value = true;
                                                  String fileName =
                                                      '${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}';
                                                  String url =
                                                      '$documentLocation$fileName';
                                                  // var path = Uri.parse(url);
                                                  // await launchUrl(path,
                                                  //     mode: LaunchMode
                                                  //         .externalApplication);

                                                  bool downloaded =
                                                      await downloadAFileService(
                                                          url,
                                                          item.DocumentName ??
                                                              fileName);
                                                  KIsLoading.value = false;

                                                  if (downloaded) {
                                                    Fluttertoast.showToast(
                                                      msg:
                                                          'File Downloaded Successfully',
                                                      toastLength:
                                                          Toast.LENGTH_LONG,
                                                      gravity: ToastGravity.TOP,
                                                      timeInSecForIosWeb: 1,
                                                      backgroundColor:
                                                          Colors.green,
                                                      textColor: Colors.white,
                                                      fontSize: 16.0,
                                                    );
                                                  }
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
                                                  side:
                                                      MaterialStateProperty.all(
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
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                  ],
                ),
              ),
      );
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  } else if (childrens.QuestionTypeName == 'Image') {
    // RxBool showDocumentLoading = false.obs;
    // childrenList.add(
    //   hideBasedOnCondition.value
    //       ? Container()
    //       : Padding(
    //           padding:
    //               const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 10.0),
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               RichText(
    //                 text: TextSpan(
    //                   text: childrens.QuestionText,
    //                   style: const TextStyle(color: Colors.blue),
    //                   children: !(childrens.IsMandatory ?? false)
    //                       ? null
    //                       : const <TextSpan>[
    //                           TextSpan(
    //                               text: ' *',
    //                               style: TextStyle(color: kMandatoryColor)),
    //                         ],
    //                 ),
    //               ),
    //               const SizedBox(
    //                 height: 15,
    //               ),
    //               Row(
    //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                 children: [
    //                   OutlineButtonIcon(
    //                     iconSize: 15.0,
    //                     buttonName: 'Take A Photo',
    //                     iconName: Icons.camera_alt_outlined,
    //                     onPressed: () async {
    //                       try {
    //                         KIsLoading.value = true;
    //                         bool check =
    //                             await _controller.takeAPhoto(childrens);
    //                         showDocumentLoading.value = true;
    //                         if (check) {
    //                           childrens.DocumentList = await _controller
    //                               .getImageList(childrens.QuestionId, false);
    //                         }
    //                         showDocumentLoading.value = false;
    //                         KIsLoading.value = false;
    //                         _controller.update();
    //                       } catch (ex) {
    //                         KIsLoading.value = false;
    //                       }
    //                     },
    //                   ),
    //                   OutlineButtonIcon(
    //                     buttonName: 'Upload Photo',
    //                     iconName: Icons.upload_file_outlined,
    //                     iconSize: 15.0,
    //                     onPressed: () async {
    //                       try {
    //                         KIsLoading.value = true;
    //                         bool check =
    //                             await _controller.uploadPhoto(childrens);
    //                         showDocumentLoading.value = true;
    //                         if (check) {
    //                           childrens.DocumentList = await _controller
    //                               .getImageList(childrens.QuestionId, false);
    //                         }
    //                         showDocumentLoading.value = false;
    //                         KIsLoading.value = false;
    //                         _controller.update();
    //                       } catch (ex) {
    //                         KIsLoading.value = false;
    //                       }
    //                     },
    //                   ),
    //                 ],
    //               ),
    //               if (showDocumentLoading.isTrue)
    //                 const Center(child: CircularProgressIndicator.adaptive())
    //               else
    //                 (childrens.DocumentList!.isEmpty)
    //                     ? const Padding(
    //                         padding: EdgeInsets.only(top: 10.0),
    //                         child: Center(
    //                           child: Text('No Records Found',
    //                               style: TextStyle(
    //                                   color: Colors.black,
    //                                   fontSize: 15.0,
    //                                   fontWeight: FontWeight.w500)),
    //                         ),
    //                       )
    //                     : SizedBox(
    //                         height: 200,
    //                         width: double.maxFinite,
    //                         child: Scrollbar(
    //                           controller: imageController,
    //                           radius: const Radius.circular(10),
    //                           thumbVisibility: true,
    //                           interactive: true,
    //                           child: ListView(
    //                             physics: const BouncingScrollPhysics(),
    //                             controller: imageController,
    //                             scrollDirection: Axis.horizontal,
    //                             shrinkWrap: true,
    //                             children: childrens.DocumentList!.map((item) {
    //                               var imagePath =
    //                                   '$KURL/Uploads/images/$KTenantId/${item.UniqueImageName ?? ""}${item.ImageType ?? ""}';

    //                               if (isVideo(item.ImageType)) {
    //                                 imagePath = '${KURL}images/PlayImage.png';
    //                               }
    //                               var index =
    //                                   childrens.DocumentList!.indexOf(item);

    //                               return Container(
    //                                 margin: const EdgeInsets.symmetric(
    //                                     horizontal: 10, vertical: 5),
    //                                 width: 140,
    //                                 child: Column(
    //                                   mainAxisAlignment:
    //                                       MainAxisAlignment.center,
    //                                   // crossAxisAlignment:
    //                                   //     CrossAxisAlignment.center,
    //                                   children: [
    //                                     GestureDetector(
    //                                       onTap: () => Get.to(() =>
    //                                           ImageZoomPage(
    //                                               imageUrl: imagePath)),
    //                                       child: CachedNetworkImage(
    //                                         height: 100,
    //                                         width: double.maxFinite,
    //                                         imageUrl: imagePath,
    //                                         // '$location${item.UniqueImageName ?? ""}${item.ImageType ?? ""}'
    //                                         //     .toLowerCase(),
    //                                         progressIndicatorBuilder: (context,
    //                                                 url, downloadProgress) =>
    //                                             Center(
    //                                           child: LinearProgressIndicator(
    //                                             color: Colors.grey.shade100,
    //                                             backgroundColor:
    //                                                 Colors.transparent,
    //                                             minHeight: 50,
    //                                           ),
    //                                         ),
    //                                         errorWidget:
    //                                             (context, url, error) =>
    //                                                 const Icon(Icons.error),
    //                                       ),
    //                                     ),
    //                                     const SizedBox(height: 10),
    //                                     Text(
    //                                       item.ImageName ?? '',
    //                                       maxLines: 1,
    //                                       overflow: TextOverflow.ellipsis,
    //                                     ),
    //                                     const SizedBox(height: 10),
    //                                     Row(
    //                                       mainAxisAlignment:
    //                                           MainAxisAlignment.center,
    //                                       children: [
    //                                         OutlinedButton(
    //                                           onPressed: () {
    //                                             showDeleteAlert(() async {
    //                                               await _controller.removeImage(
    //                                                   childrens, item.Id ?? '');
    //                                               childrens.DocumentList
    //                                                   ?.removeAt(index);
    //                                             });
    //                                           },
    //                                           style: ButtonStyle(
    //                                             minimumSize:
    //                                                 MaterialStateProperty.all(
    //                                                     const Size(0, 30)),
    //                                             overlayColor:
    //                                                 MaterialStateProperty.all(
    //                                                     Colors.transparent),
    //                                             shape:
    //                                                 MaterialStateProperty.all(
    //                                                     RoundedRectangleBorder(
    //                                               borderRadius:
    //                                                   BorderRadius.circular(
    //                                                       5.0),
    //                                             )),
    //                                             side: MaterialStateProperty.all(
    //                                               const BorderSide(
    //                                                   color: Colors.blue,
    //                                                   width: 0.5),
    //                                             ),
    //                                           ),
    //                                           child: const Icon(
    //                                             LineAwesome.trash_alt,
    //                                             size: 15,
    //                                             color: Colors.blue,
    //                                           ),
    //                                         ),
    //                                         const SizedBox(width: 10),
    //                                         OutlinedButton(
    //                                           onPressed: () async {
    //                                             KIsLoading.value = true;
    //                                             String fileName =
    //                                                 '${item.UniqueImageName ?? ""}${item.ImageType ?? ""}';
    //                                             String url =
    //                                                 '$location$fileName';
    //                                             // var path = Uri.parse(url);

    //                                             // await launchUrl(path,
    //                                             //     mode: LaunchMode
    //                                             //         .externalApplication);
    //                                             bool downloaded =
    //                                                 await downloadAFileService(
    //                                                     url,
    //                                                     item.ImageName ??
    //                                                         fileName);
    //                                             KIsLoading.value = false;

    //                                             if (downloaded) {
    //                                               showToastMessage(
    //                                                   'File Downloaded Successfully',
    //                                                   Type: 1);
    //                                             } else {
    //                                               showToastMessage(
    //                                                   'Error While Downloading!',
    //                                                   Type: 2);
    //                                             }
    //                                           },
    //                                           style: ButtonStyle(
    //                                             minimumSize:
    //                                                 MaterialStateProperty.all(
    //                                                     const Size(0, 30)),
    //                                             overlayColor:
    //                                                 MaterialStateProperty.all(
    //                                                     Colors.transparent),
    //                                             shape:
    //                                                 MaterialStateProperty.all(
    //                                                     RoundedRectangleBorder(
    //                                               borderRadius:
    //                                                   BorderRadius.circular(
    //                                                       5.0),
    //                                             )),
    //                                             side: MaterialStateProperty.all(
    //                                               const BorderSide(
    //                                                   color: Colors.blue,
    //                                                   width: 0.5),
    //                                             ),
    //                                           ),
    //                                           child: const Icon(
    //                                             LineAwesome.download_solid,
    //                                             size: 15,
    //                                             color: Colors.blue,
    //                                           ),
    //                                         ),
    //                                       ],
    //                                     ),
    //                                   ],
    //                                 ),
    //                               );
    //                             }).toList(),
    //                           ),
    //                         ),
    //                       ),
    //             ],
    //           ),
    //         ),
    // );
  } else if (childrens.QuestionTypeName == 'Date') {
    bool showTime = false;
    DateTime? answer;
    if (childrens.Answer != null && childrens.Answer!.isNotEmpty) {
      // answer = DateTime.tryParse(childrens.Answer!);
      answer = DateFormat('dd/MM/yyyy').parse(childrens.Answer!);
    }
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : CommonDateTimePicker(
              label: childrens.QuestionText ?? '',
              value: answer,
              time: showTime,
              onChanged: (DateTime? value) {
                childrens.Answer =
                    GetDateInFormat(value, showDateTime: showTime);
              },
              isMandatory: childrens.IsMandatory ?? false,
              isEnable: _controller.qcFormReadOnly.isFalse,
              validator: (p0) {
                if (p0 == null) {
                  return (childrens.QuestionText ?? '') + 'Is Required'.tr;
                }
                return null;
              },
            ),
    );
  }
  return childrenList;
}
