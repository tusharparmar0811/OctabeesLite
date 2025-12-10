import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Others/common_widgets.dart';
import '../Controller/add_payment_request_controller.dart';

late AddPaymentRequestController _controller;

String documentLocation = '$KURL/Documents/Expense/$KTenantId/';

class AddPaymentRequest extends StatefulWidget {
  const AddPaymentRequest({super.key});

  @override
  State<AddPaymentRequest> createState() => _AddPaymentRequestState();
}

class _AddPaymentRequestState extends State<AddPaymentRequest> {
  final TextEditingController description = TextEditingController();

  @override
  void initState() {
    _controller = Get.put(AddPaymentRequestController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Payment Request'),
        body: Obx(
          () {
            if (_controller.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: FormBuilder(
                  key: _controller.jobFormKey,
                  child: Card(
                    shape: stCardShape,
                    margin: const EdgeInsets.all(15.0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CommonSearchableDropDown(
                            dropDownElements: _controller.assignToList,
                            isMandatory: true,
                            visible: _controller.hasRightToSelectEmployee,
                            value: _controller
                                .paymentRequest.value.PartyAccountId
                                .toString(),
                            label: 'Employee/User',
                            onChanged: (value) {
                              _controller.paymentRequest.value.PartyAccountId =
                                  value['Id'];
                              _controller.partyAccountName = value['Name'];
                            },
                            onClear: () {
                              _controller.paymentRequest.value.PartyAccountId =
                                  null;
                            },
                          ),
                          CommonTextField(
                            isTextDisable: true,
                            value: _controller.referenceName.value,
                            label: 'Project',
                            icons: const Icon(Icons.search),
                            onChanged: null,
                            onTap: () {
                              _controller.showProjectPopup('abc', '');
                            },
                          ),
                          CardWiseStructure(
                            children: [
                              const GroupLabel(labelName: 'Requested Details'),
                              CommonTextField(
                                isMandatory: true,
                                validator: (value) {
                                  if ((value ?? '') == '' &&
                                      (_controller.paymentRequest.value
                                                  .RequestedAmount ??
                                              '') ==
                                          '') {
                                    return 'Amount Is Required';
                                  } else {
                                    if ((value ?? '0.00') == '0.00') {
                                      return 'Amount can not be 0.00';
                                    }
                                  }
                                  return null;
                                },
                                value: '0.00',
                                label: 'Amount',
                                textInputType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true, signed: true),
                                onChanged: (dynamic value) {
                                  _controller.paymentRequest.value
                                          .RequestedAmount =
                                      double.tryParse(value ?? 00.00);
                                },
                              ),
                              CommonDateTimePicker(
                                time: false,
                                validator: (value) {
                                  if (value == null &&
                                      (_controller.paymentRequest.value
                                                  .CreatedDate ??
                                              '') ==
                                          '') {
                                    return 'Payment Execution Date Is Required';
                                  }
                                  return null;
                                },
                                label: 'Payment Execution Date',
                                value: _controller
                                    .paymentRequest.value.CreatedDate,
                                onChanged: (DateTime? newValue) {
                                  _controller.paymentRequest.value.CreatedDate =
                                      newValue;
                                },
                              ),
                              CommonTextField(
                                maxLine: 3,
                                value: _controller
                                        .paymentRequest.value.Description ??
                                    '',
                                label: 'Description',
                                onChanged: (String value) {
                                  _controller.paymentRequest.value.Description =
                                      value;
                                },
                              ),
                            ],
                          ),
                          buildDocuments(context),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }
          },
        ),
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
                      child: Center(child: Text('Cancel'.tr)),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ),
                ),
                Visibility(
                  visible: _controller.saveRights.isTrue,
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
                          //await _controller.savePaymentRequest();
                          final isvalid =
                              _controller.jobFormKey.currentState!.validate();
                          if (_controller.paymentRequest.value.PartyAccountId ==
                                  null &&
                              (!isvalid)) {
                            showToastMessage('Please Select Employee/User');
                          } else {
                            if (isvalid &&
                                (_controller
                                        .paymentRequest.value.PartyAccountId !=
                                    null)) {
                              await _controller.savePaymentRequest();
                              Navigator.pop(context);
                            } else {
                              showToastMessage('Please Fill Required Details');
                              return;
                            }
                          }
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

  Widget buildDocuments(context) {
    ScrollController documentController = ScrollController();
    return FormBuilder(
      child: CollapsibleCard(
        header: 'Documents',
        addLabel: 'Upload Document',
        showAddButton: true,
        textStyle: stCCNonExpandedHeaderTextStyle,
        onPressedIconButton: () {
          showUploadOptions(context);
          _controller.update();
        },
        // textStyle: const TextStyle(color: Colors.grey),
        child: Obx(
          () => SizedBox(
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
                          return GestureDetector(
                            onTap: () async {
                              var path = Uri.parse(
                                  '${KURL}Documents/Expense/$KTenantId/${item.UniqueDocumentName.value}${item.DocumentType.value}');
                              await launchUrl(path,
                                  mode: LaunchMode.externalApplication);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: 120,
                              padding: const EdgeInsets.all(5),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CachedNetworkImage(
                                    height: 50,
                                    width: 50,
                                    imageUrl: getIconByExtension(
                                        item.DocumentType ?? ''),
                                    progressIndicatorBuilder:
                                        (context, url, downloadProgress) =>
                                            Center(
                                                child: LinearProgressIndicator(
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
                                          showDeleteAlert(() {
                                            _controller.removeExpenseDocument(
                                                item.Id ??
                                                    item.UniqueDocumentName ??
                                                    '');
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
                                          shape: MaterialStateProperty.all(
                                              RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(5.0),
                                          )),
                                          side: MaterialStateProperty.all(
                                            const BorderSide(
                                                color: Colors.blue, width: 0.5),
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
                                              '$documentLocation${item.UniqueDocumentName ?? ""}${item.DocumentType ?? ""}');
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
                                          shape: MaterialStateProperty.all(
                                              RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(5.0),
                                          )),
                                          side: MaterialStateProperty.all(
                                            const BorderSide(
                                                color: Colors.blue, width: 0.5),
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
        isDismissible: false);
  }
}
