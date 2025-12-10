import 'dart:convert';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_extra_fields/form_builder_extra_fields.dart';
import 'package:get/get.dart';
import 'package:hand_signature/signature.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:octabees/Modules/Job/Controller/survey_form_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';

late SurveyFormController _controller;
ScrollController imageController = ScrollController();
ScrollController documentController = ScrollController();

String location = '$KURL/Uploads/Images/$KTenantId/';
String documentLocation = '$KURL/Uploads/Documents/$KTenantId/';

class SurveyFormView extends StatefulWidget {
  const SurveyFormView({super.key});

  @override
  State<SurveyFormView> createState() => _SurveyFormViewState();
}

class _SurveyFormViewState extends State<SurveyFormView> {
  @override
  void initState() {
    _controller = Get.put(SurveyFormController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<SurveyFormController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Survey Form', actions: [
          IconButton(
              onPressed: () {
                 _controller.onInit();
              },
              icon: const Icon(Icons.refresh))
        ]),
        body: GetBuilder<SurveyFormController>(
          builder: (controller) {
            if (controller.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              );
            } else {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: FormBuilder(
                  key: controller.formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (controller
                              .surveyInformations.value.QcInspectionRequired ??
                          false)
                        Container(
                          padding: const EdgeInsets.all(5),
                          width: double.maxFinite,
                          child: Card(
                            shape: stCardShapeMini,
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            child: IconWithText(
                              ' ${controller.surveyInformations.value.QcInspectionProduct ?? ""} ( Qc Inspection : ${controller.surveyInformations.value.InspectionQty ?? ""} )',
                              icon: FontAwesome.cubes_solid,
                              padding: const EdgeInsets.all(8.0),
                            ),
                          ),
                        ),
                      Container(
                        padding: const EdgeInsets.all(5),
                        child: (controller
                                .surveyInformations.value.GroupList!.isNotEmpty)
                            ? ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: controller
                                    .surveyInformations.value.GroupList?.length,
                                itemBuilder: (BuildContext context, int index) {
                                  var parent = controller.surveyInformations
                                      .value.GroupList![index];
                                  return Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15.0),
                                    ),
                                    elevation: 10,
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (!IsNullOrEmpty(parent.GroupName))
                                            GroupLabel(
                                                padding: const EdgeInsets.only(
                                                    left: 5),
                                                labelName:
                                                    parent.GroupName ?? ''),
                                          if (!IsNullOrEmpty(parent.GroupName))
                                            const Divider(),
                                          ListView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemCount:
                                                parent.QuestionList?.length,
                                            itemBuilder: (BuildContext context,
                                                int index) {
                                              var childrens =
                                                  parent.QuestionList![index];
                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                // mainAxisAlignment:
                                                //     MainAxisAlignment.end,
                                                children:
                                                    KIsLoading.value == true
                                                        ? <Widget>[]
                                                        : buildChildren(
                                                            childrens, context),
                                              );
                                            },
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Container(
                                margin: const EdgeInsets.all(15.0),
                                child: const Text('No Question Found',
                                    style: TextStyle(
                                        fontSize: 15.0, color: Colors.black)),
                              ),
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),
        bottomNavigationBar: Container(
          margin: const EdgeInsets.only(bottom: 5, top: 8),
          height: 40,
          child: Obx(
            () => _controller.showLoading.value
                ? Container()
                : Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, right: 10),
                          decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                          child: ElevatedButton(
                            onPressed: () {
                              Get.back();
                            },
                            child: Center(child: Text('Cancel'.tr)),
                          ),
                        ),
                      ),
                      if (_controller.dynamicFormSaveOnTaskCompletion.isTrue ||
                          (!_controller.isTaskCompleted &&
                              _controller
                                  .dynamicFormSaveOnTaskCompletion.isFalse))
                        Visibility(
                          visible: !(_controller.isTaskCompleted &&
                              (_controller.surveyInformations.value
                                      .QcInspectionRequired ==
                                  true)),
                          child: Expanded(
                            child: Container(
                              margin:
                                  const EdgeInsets.only(left: 10, right: 10),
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
                                  KIsLoading.value = true;
                                  // if (!_controller.showLoading.value) {
                                  if (_controller.formKey.currentState!
                                      .validate()) {
                                    await _controller.saveSurveyForm();
                                  } else {
                                    showToastMessage(
                                        'Please fill all the required fields',
                                        Type: 4);
                                  }
                                  KIsLoading.value = false;
                                  // Get.offNamed(Routes.VIEW_JOB);
                                  // }
                                },
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

List<Widget> buildChildren(QuestionDetails childrens, context) {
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
                  (IsNullOrEmpty(childrens.Answer) &&
                      IsNullOrEmpty(
                          _controller.surveyInformations.value.SurveyId)))
              ? Container()
              : _controller.showLoading.isTrue
                  ? Container(
                      height: 50,
                    )
                  : Padding(
                      padding: const EdgeInsets.only(
                          top: 05.0, bottom: 10.0, left: 5.0),
                      child: CommonTextField(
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
                          if (IsNullOrEmpty(childrens.Answer)) {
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
                          if (IsNullOrEmpty(childrens.Answer)) {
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
                  value: childrens.Answer ?? '',
                  label: childrens.QuestionText ?? '',
                  onChanged: (value) {
                    childrens.Answer = value;
                  },
                  isMandatory: childrens.IsMandatory ?? false,
                  autovalidateMode: validateMode,
                  validator: (p0) {
                    if (IsNullOrEmpty(childrens.Answer)) {
                      return (childrens.QuestionText ?? '') + 'Is Required'.tr;
                    }
                    return _controller.checkFillAndValidateQC(childrens);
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
                value: childrens.Answer ?? '',
                label: childrens.QuestionText ?? '',
                isMandatory: childrens.IsMandatory ?? false,
                maxLine: 3,
                onChanged: (value) {
                  childrens.Answer = value;
                },
                validator: (p0) {
                  if (IsNullOrEmpty(childrens.Answer)) {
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
                  if (IsNullOrEmpty(childrens.Answer)) {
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
    if (!IsNullOrEmpty(childrens.Options ?? '')) {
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
                    onConfirm: (List results) async {
                      oldAns = (childrens.Answer ?? '').toString();
                      childrens.Answer = results.join(',');
                      await _controller.showDropdownBasedDependentQuestion(
                          childrens, true,
                          oldAnswer: oldAns);
                    },
                    // chipDisplay: MultiSelectChipDisplay(
                    //   chipWidth: (Get.width / 2) - 60,
                    //   textStyle:
                    //       const TextStyle(fontSize: 12, color: Colors.black),
                    // ),
                    initialValue: initvalue ?? [],
                    searchable: true,
                    validator: !(childrens.IsMandatory ?? false)
                        ? null
                        : (List<dynamic>? p0) {
                            if (IsNullOrEmpty(childrens.Answer)) {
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
                    if (!IsNullOrEmpty(ans)) {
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
                    if (IsNullOrEmpty(childrens.Answer)) {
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
                            GestureDetector(
                              onTap: () {
                                showDeleteAlert(() {
                                  _controller.surveyInformations.refresh();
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
                    height: 5,
                  ),
                  RatingBar(
                    glow: true,
                    glowColor: Colors.blueGrey,
                    glowRadius: 3.0,
                    initialRating: initVal,
                    allowHalfRating: true,
                    unratedColor: Colors.black,
                    ratingWidget: RatingWidget(
                      half: const Icon(Icons.star_half_outlined,
                          color: Colors.blue),
                      empty: const Icon(Icons.star_border, color: Colors.blue),
                      full: const Icon(Icons.star_outlined, color: Colors.blue),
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
    // } else if (childrens.QuestionTypeName == 'Signature') {
    //   try {
    //     RxBool imageLoading = false.obs;
    //     showSignaturepad(
    //         Uint8List? exportImage, Function(Uint8List? val) callBack) {
    //       return showDialog(
    //         context: context,
    //         builder: (context) => AlertDialog(
    //           title: const Text('Signature Pad'),
    //           actions: [
    //             TextButton(
    //               onPressed: () => Navigator.pop(context, 'Cancel'),
    //               child: const Text('Close'),
    //             ),
    //             TextButton(
    //               onPressed: () async {
    //                 imageLoading.value = true;
    //                 await callBack(exportImage);
    //                 Navigator.pop(context, 'OK');
    //               },
    //               child: const Text('OK'),
    //             ),
    //           ],
    //           content: Platform.isAndroid || Platform.isIOS
    //               ? SizedBox(
    //                   height: 150,
    //                   child: FormBuilderSignaturePad(
    //                     // initialValue: exportImage,
    //                     height: 70,
    //                     backgroundColor: Colors.white12,
    //                     width: 300,
    //                     name: 'signature',
    //                     border: Border.all(color: Colors.green),
    //                     onChanged: (Uint8List? output) {
    //                       exportImage = output;
    //                     },
    //                   ),
    //                 )
    //               : const CommonTextField(
    //                   textPadding: EdgeInsets.only(bottom: 10),
    //                   value: '',
    //                   label: '',
    //                   isEnable: false,
    //                   maxLine: 2,
    //                   decoration: InputDecoration(
    //                     border: OutlineInputBorder(),
    //                     hintText: 'Signature Pad Not available on this Device',
    //                   ),
    //                 ),
    //         ),
    //       );
    //     }

    //     Uint8List? exportImage;
    //     if (!IsNullOrEmpty(childrens.Answer)) {
    //       var answer = childrens.Answer.toString().split(',')[1];
    //       exportImage = base64Decode(answer);
    //     }

    //     childrenList.add(
    //       hideBasedOnCondition.value
    //           ? Container()
    //           : Padding(
    //               padding:
    //                   const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 10.0),
    //               child: Column(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: [
    //                   RichText(
    //                     text: TextSpan(
    //                       text: childrens.QuestionText,
    //                       style: const TextStyle(color: Colors.blue),
    //                       children: !(childrens.IsMandatory ?? false)
    //                           ? null
    //                           : const <TextSpan>[
    //                               TextSpan(
    //                                   text: ' *',
    //                                   style: TextStyle(
    //                                       color: mandatoryColor)),
    //                             ],
    //                     ),
    //                   ),
    //                   Container(
    //                     height: 15,
    //                   ),
    //                   GestureDetector(
    //                     onTap: () {
    //                       showSignaturepad(exportImage, (Uint8List? value) {
    //                         KIsLoading.value = true;
    //                         _controller.update();
    //                         imageLoading.value = true;
    //                         if (value == null) {
    //                           childrens.Answer = '';
    //                         } else {
    //                           childrens.Answer = uint8ListTob64(value);
    //                         }
    //                         imageLoading.value = false;

    //                         KIsLoading.value = false;
    //                         _controller.update();
    //                       });
    //                     },
    //                     child: imageLoading.isFalse
    //                         ? exportImage != null
    //                             ? Container(
    //                                 height: 100,
    //                                 width: double.maxFinite,
    //                                 padding: const EdgeInsets.all(10.0),
    //                                 decoration: BoxDecoration(
    //                                   border: Border.all(),
    //                                 ),
    //                                 child: Image.memory(exportImage,
    //                                     fit: BoxFit.fitWidth),
    //                               )
    //                             : Container(
    //                                 padding: const EdgeInsets.all(10.0),
    //                                 decoration: BoxDecoration(
    //                                   border: Border.all(),
    //                                 ),
    //                                 height: 100,
    //                                 width: double.maxFinite,
    //                                 child: const Text('Click Here To Sign'),
    //                               )
    //                         : const Center(
    //                             child: CircularProgressIndicator.adaptive(),
    //                           ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //     );
    //   } catch (ex) {
    //     InsertLog(ex);
    //     rethrow;
    //   }
  } else if (childrens.QuestionTypeName == 'Signature') {
    HandSignatureControl control = HandSignatureControl(
      threshold: 0.01,
      smoothRatio: 0.65,
      velocityRange: 2.0,
    );
    try {
      RxBool imageLoading = false.obs;
      Uint8List? exportImage;
      if (!IsNullOrEmpty(childrens.Answer)) {
        var answer = childrens.Answer.toString().split(',')[1];
        exportImage = base64Decode(answer);
      }

      showSignaturepad() {
        return Get.bottomSheet(
            SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.only(top: 10),
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(border: Border.all(width: 1)),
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
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: commonButton(
                                label: 'Clear',
                                backgoundColor: Colors.red,
                                onPressed: () {
                                  control.clear();
                                },
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: commonButton(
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
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8),
                      child: commonButton(
                        label: 'Back',
                        onPressed: () {
                          control.clear();
                          Get.back();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            backgroundColor: Colors.white,
            enableDrag: false,
            isDismissible: false,
            elevation: 10);
      }

      childrenList.add(
        hideBasedOnCondition.value
            ? Container()
            : Obx(
                () => Padding(
                  padding: const EdgeInsets.only(
                      top: 05.0, bottom: 10.0, left: 10.0),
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
                      Container(
                        height: 15,
                      ),
                      GestureDetector(
                        onTap: () {
                          showSignaturepad();
                        },
                        child: imageLoading.isFalse
                            ? exportImage != null
                                ? Container(
                                    width: 371,
                                    height: 208,
                                    decoration: BoxDecoration(
                                      border: Border.all(),
                                    ),
                                    child: Image.memory(exportImage!,
                                        fit: BoxFit.fitWidth),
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
                              padding: EdgeInsets.only(top: 10.0),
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
                                                        _controller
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
                                                    showToastMessage(
                                                        'File Downloaded Successfully',
                                                        Type: 1);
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
    RxBool showDocumentLoading = false.obs;
    childrenList.add(
      hideBasedOnCondition.value
          ? Container()
          : Padding(
              padding:
                  const EdgeInsets.only(top: 05.0, bottom: 10.0, left: 10.0),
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
                      OutlineButtonIcon(
                        iconSize: 15.0,
                        buttonName: 'Take A Photo',
                        iconName: Icons.camera_alt_outlined,
                        onPressed: () async {
                          try {
                            KIsLoading.value = true;
                            bool check =
                                await _controller.takeAPhoto(childrens);
                            showDocumentLoading.value = true;
                            if (check) {
                              childrens.DocumentList = await _controller
                                  .getImageList(childrens.QuestionId, false);
                            }
                            showDocumentLoading.value = false;
                            KIsLoading.value = false;
                            _controller.update();
                          } catch (ex) {
                            KIsLoading.value = false;
                          }
                        },
                      ),
                      OutlineButtonIcon(
                        buttonName: 'Upload Photo',
                        iconName: Icons.upload_file_outlined,
                        iconSize: 15.0,
                        onPressed: () async {
                          try {
                            KIsLoading.value = true;
                            bool check =
                                await _controller.uploadPhoto(childrens);
                            showDocumentLoading.value = true;
                            if (check) {
                              childrens.DocumentList = await _controller
                                  .getImageList(childrens.QuestionId, false);
                            }
                            showDocumentLoading.value = false;
                            KIsLoading.value = false;
                            _controller.update();
                          } catch (ex) {
                            KIsLoading.value = false;
                          }
                        },
                      ),
                    ],
                  ),
                  if (showDocumentLoading.isTrue)
                    const Center(child: CircularProgressIndicator.adaptive())
                  else
                    (childrens.DocumentList!.isEmpty)
                        ? const Padding(
                            padding: EdgeInsets.only(top: 10.0),
                            child: Center(
                              child: Text('No Records Found',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w500)),
                            ),
                          )
                        : SizedBox(
                            height: 200,
                            width: double.maxFinite,
                            child: Scrollbar(
                              controller: imageController,
                              radius: const Radius.circular(10),
                              thumbVisibility: true,
                              interactive: true,
                              child: ListView(
                                physics: const BouncingScrollPhysics(),
                                controller: imageController,
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                children: childrens.DocumentList!.map((item) {
                                  var imagePath =
                                      '$KURL/Uploads/images/$KTenantId/${item.UniqueImageName ?? ""}${item.ImageType ?? ""}';

                                  if (isVideo(item.ImageType)) {
                                    imagePath = '${KURL}images/PlayImage.png';
                                  }
                                  var index =
                                      childrens.DocumentList!.indexOf(item);

                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    width: 140,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      // crossAxisAlignment:
                                      //     CrossAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () => Get.to(() =>
                                              ImageZoomPage(
                                                  imageUrl: imagePath)),
                                          child: CachedNetworkImage(
                                            height: 100,
                                            width: double.maxFinite,
                                            imageUrl: imagePath,
                                            // '$location${item.UniqueImageName ?? ""}${item.ImageType ?? ""}'
                                            //     .toLowerCase(),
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
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          item.ImageName ?? '',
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
                                                  await _controller.removeImage(
                                                      childrens, item.Id ?? '');
                                                  childrens.DocumentList
                                                      ?.removeAt(index);
                                                });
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
                                                KIsLoading.value = true;
                                                String fileName =
                                                    '${item.UniqueImageName ?? ""}${item.ImageType ?? ""}';
                                                String url =
                                                    '$location$fileName';
                                                // var path = Uri.parse(url);

                                                // await launchUrl(path,
                                                //     mode: LaunchMode
                                                //         .externalApplication);
                                                bool downloaded =
                                                    await downloadAFileService(
                                                        url,
                                                        item.ImageName ??
                                                            fileName);
                                                KIsLoading.value = false;

                                                if (downloaded) {
                                                  showToastMessage(
                                                      'File Downloaded Successfully',
                                                      Type: 1);
                                                } else {
                                                  showToastMessage(
                                                      'Error While Downloading!',
                                                      Type: 2);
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
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                ],
              ),
            ),
    );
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
              isEnable: !(childrens.IsDisableAnswer ?? false),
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

class OutlineButtonIcon extends StatelessWidget {
  final IconData iconName;
  final String buttonName;
  final Function onPressed;
  final double iconSize;

  const OutlineButtonIcon({
    super.key,
    required this.iconName,
    required this.buttonName,
    required this.onPressed,
    this.iconSize = 15.0,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      icon: Icon(
        iconName,
        size: iconSize,
        color: Colors.blue,
      ),
      onPressed: () => onPressed(),
      style: ButtonStyle(
        minimumSize: MaterialStateProperty.all(const Size(0, 40)),
        // backgroundColor: MaterialStateProperty.all(Colors.blue),
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        shape: MaterialStateProperty.all(RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        )),
        side: MaterialStateProperty.all(
          const BorderSide(color: Colors.blue),
        ),
      ),
      label: Text(
        buttonName,
        style: const TextStyle(fontSize: 13, color: Colors.blue),
      ),
    );
  }
}
