import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/Controller/send_letter_controller.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:quill_html_editor/quill_html_editor.dart';

import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Others/extension.dart';

late SendLeterController _controller;

class SentLetter extends StatefulWidget {
  const SentLetter({super.key});

  @override
  State<SentLetter> createState() => _SentLetterState();
}

class _SentLetterState extends State<SentLetter> {
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  void initState() {
    _controller = Get.put(SendLeterController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        floatingActionButton: getFAB(),
        appBar: commonAppBar('Send Letter'.tr),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 70),
            child: Column(
              children: [
                Obx(() {
                  return FormBuilder(
                    key: _formKey,
                    child: Card(
                      shape: stCardShape,
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CommonDropDown(
                              label: 'Document Template'.tr,
                              dropDownElements:
                                  _controller.documentTemplateList,
                              value: _controller
                                  .emailData.value.DocumentTemplateId,
                              onChanged: (dynamic value) async {
                                if (value != null) {
                                  KIsLoading.value = true;
                                  _controller.update();
                                  _controller.emailData.value
                                      .DocumentTemplateId = value.Id;
                                  await _controller.getTemplateById(value.Id);
                                  KIsLoading.value = false;
                                  _controller.update();
                                }
                              },
                            ),
                            CommonDropDown(
                              label: 'Email Template'.tr,
                              dropDownElements: _controller.emailTemplateList,
                              isMandatory: true,
                              value:
                                  _controller.emailData.value.EmailTemplateId,
                              onChanged: (dynamic value) async {
                                if (value != null) {
                                  _controller.emailData.value.EmailTemplateId =
                                      value.Id;
                                  await _controller
                                      .getEmailTemplateById(value.Id);
                                }
                              },
                              validator: (dynamic value) {
                                if (_controller
                                    .emailData.value.EmailTemplateId.isEmpty) {
                                  return 'Email Template'.tr + 'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                            CommonDropDown(
                              label: 'From'.tr,
                              dropDownElements: _controller.fromEmailList,
                              isMandatory: true,
                              value: _controller.emailData.value.FromId,
                              onChanged: (dynamic value) {
                                if (value != null) {
                                  _controller.emailData.value.FromId = value.Id;
                                }
                              },
                              validator: (dynamic value) {
                                if (_controller
                                    .emailData.value.FromId.isEmpty) {
                                  return 'From ${'Is Required'.tr}';
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              value: _controller.emailData.value.To,
                              onChanged: (String? value) {
                                _controller.emailData.value.To = value ?? '';
                                _controller.emailId = value ?? '';
                              },
                              label: 'To'.tr,
                              decoration: const InputDecoration(
                                hintText: 'abc@gmail.com,xyz@gmail.com',
                              ),
                              isMandatory: true,
                              validator: (String? emails) {
                                if (emails.hasValue) {
                                  return validateEmail(emails);
                                } else {
                                  return 'To Recipient ${'Is Required'.tr}';
                                }
                              },
                            ),
                            CommonTextField(
                              value: _controller.emailData.value.CC,
                              label: 'CC'.tr,
                              decoration: const InputDecoration(
                                hintText: 'abc@gmail.com,xyz@gmail.com',
                              ),
                              onChanged: (String? value) {
                                _controller.emailData.value.CC = value ?? '';
                              },
                              directValidate: true,
                              validator: (String? emails) {
                                return validateEmail(emails);
                              },
                            ),
                            CommonTextField(
                              value: _controller.emailData.value.BCC,
                              label: 'BCC'.tr,
                              decoration: const InputDecoration(
                                hintText: 'abc@gmail.com,xyz@gmail.com',
                              ),
                              onChanged: (String? value) {
                                _controller.emailData.value.BCC = value ?? '';
                              },
                              directValidate: true,
                              validator: (String? emails) {
                                return validateEmail(emails);
                              },
                            ),
                            CommonTextField(
                                key: ObjectKey(_controller.subjectKey.value),
                                isMandatory: true,
                                value: _controller.emailData.value.Subject,
                                onChanged: (String? value) {
                                  _controller.emailData.value.Subject =
                                      value ?? '';
                                },
                                label: 'Subject'.tr,
                                validator: (String? value) {
                                  if (value.isEmpty) {
                                    return 'Subject'.tr + 'Is Required'.tr;
                                  }
                                  return null;
                                }),
                            Container(
                              height: 200,
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Body',
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.blue,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () async {
                                        KIsLoading.value = true;
                                        await Get.to(() => const BodyEditor());
                                        KIsLoading.value = false;
                                        _controller.emailData.refresh();
                                      },
                                      child: SizedBox(
                                        width: double.maxFinite,
                                        child: SingleChildScrollView(
                                            dragStartBehavior:
                                                DragStartBehavior.down,
                                            child: HtmlWidget(_controller
                                                        .emailData.value.Body ==
                                                    ''
                                                ? 'Type Message here'
                                                : _controller
                                                    .emailData.value.Body)),
                                      ),
                                    ),
                                  ),
                                  const Divider(
                                    color: Colors.grey,
                                    height: 10,
                                    thickness: 1,
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                Card(
                    shape: stCardShape,
                    child: Container(
                      width: double.maxFinite,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8.0),
                      child: const GroupLabel(
                        labelName: 'Attachments',
                      ),
                    )),
                Obx(
                  () => _controller.showPDFLoading.value
                      ? const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Center(
                            child: CupertinoActivityIndicator(),
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.zero,
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          scrollDirection: Axis.vertical,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _controller.attachmentList.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            var item = _controller.attachmentList[index];

                            return Card(
                              shape: stCardShape,
                              child: ListTile(
                                trailing: FittedBox(
                                  fit: BoxFit.fill,
                                  child: Row(
                                    children: <Widget>[
                                      IconButton(
                                        iconSize: 20,
                                        onPressed: () {
                                          _controller.previewTemplate(item);
                                        },
                                        icon: const Icon(FontAwesome.eye),
                                      ),
                                      IconButton(
                                        iconSize: 20,
                                        onPressed: () {
                                          _controller.deleteAttachment(item);
                                        },
                                        icon:
                                            const Icon(FontAwesome.trash_solid),
                                      ),
                                    ],
                                  ),
                                ),
                                title: Text(item.name ?? ''),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  getFAB() {
    return Obx(() => !KIsLoading.value
        ? FloatingActionButton.extended(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                await _controller.sendLetterEmail();
                KIsLoading.value = false;
              }
            },
            icon: const Icon(FontAwesome.telegram_brand),
            label: const Text('Send'),
          )
        : Container());
  }

  String? validateEmail(String? emails) {
    List<String> listOfEmail = (emails ?? '').split(',');
    for (String email in listOfEmail) {
      if (email.hasValue) {
        if (!validateEmailField(email)) {
          return 'Enter Valid Email Address';
        }
      }
    }
    return null;
  }
}

class BodyEditor extends StatefulWidget {
  const BodyEditor({super.key});

  @override
  State<BodyEditor> createState() => _BodyEditorState();
}

class _BodyEditorState extends State<BodyEditor> {
  bool initLoading = true;
  late QuillEditorController _quillController;
  final customToolBarList = [
    ToolBarStyle.bold,
    ToolBarStyle.italic,
    ToolBarStyle.underline,
    ToolBarStyle.strike,
    ToolBarStyle.align,
    ToolBarStyle.color,
    ToolBarStyle.link,
    ToolBarStyle.background,
    ToolBarStyle.listBullet,
    ToolBarStyle.listOrdered,
    ToolBarStyle.addTable,
    ToolBarStyle.editTable,
    ToolBarStyle.codeBlock,
    ToolBarStyle.undo,
    ToolBarStyle.redo,
    ToolBarStyle.headerOne,
    ToolBarStyle.headerTwo,
    ToolBarStyle.image,
    ToolBarStyle.clean,
  ];

  final _toolbarColor = Colors.grey.shade200;
  final _backgroundColor = Colors.white70;
  final _toolbarIconColor = Colors.black87;
  final _editorTextStyle = const TextStyle(
    fontSize: 18,
    color: Colors.black,
    fontWeight: FontWeight.normal,
  );
  final _hintTextStyle = const TextStyle(
      fontSize: 18, color: Colors.black12, fontWeight: FontWeight.normal);
  @override
  void initState() {
    initLoading = true;
    _quillController = QuillEditorController();
    _quillController.onTextChanged((text) {
      debugPrint('listening to $text');
    });

    super.initState();
  }

  @override
  void dispose() {
    /// please do not forget to dispose the controller
    _quillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Body'),
        body: Column(
          children: [
            Expanded(
              child: QuillHtmlEditor(
                text: _controller.emailData.value.Body,
                hintText: 'Type Email Message here',
                controller: _quillController,
                isEnabled: true,
                minHeight: 500,
                textStyle: _editorTextStyle,
                hintTextStyle: _hintTextStyle,
                hintTextAlign: TextAlign.start,
                padding: const EdgeInsets.only(left: 10, top: 10),
                hintTextPadding: const EdgeInsets.only(left: 20),
                backgroundColor: _backgroundColor,
                onTextChanged: (text) {
                  if (!initLoading) {
                    _controller.emailData.value.Body = text;
                  }
                },
                onEditorCreated: () {
                  debugPrint('Editor has been loaded');
                  initLoading = false;
                  KIsLoading.value = false;
                },
                onEditorResized: (height) =>
                    debugPrint('Editor resized $height'),
                onSelectionChanged: (sel) =>
                    debugPrint('index ${sel.index}, range ${sel.length}'),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                  color: Colors.black,
                  border:
                      Border(top: BorderSide(width: 2, color: Colors.blue))),
              child: ToolBar(
                toolBarColor: _toolbarColor,
                padding: const EdgeInsets.all(8),
                iconSize: 25,
                iconColor: _toolbarIconColor,
                activeIconColor: Colors.blue,
                controller: _quillController,
                direction: Axis.horizontal,
                toolBarConfig: customToolBarList,
                // customButtons: [
                //   InkWell(
                //       onTap: () async {
                //         var selectedText =
                //             await _quillController.getSelectedText();
                //         debugPrint('selectedText $selectedText');
                //         var selectedHtmlText =
                //             await _quillController.getSelectedHtmlText();
                //         debugPrint('selectedHtmlText $selectedHtmlText');
                //       },
                //       child: const Icon(
                //         Icons.add_circle,
                //         color: Colors.black,
                //       )),
                // ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textButton({required String text, required VoidCallback onPressed}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: MaterialButton(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: _toolbarIconColor,
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(color: _toolbarColor),
          )),
    );
  }
}
