// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../all_models.dart';
import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../Controller/notes_tab_controller.dart';

TextEditingController addNoteController = TextEditingController();
final _formKey = GlobalKey<FormState>();

class NotesTab extends StatelessWidget {
  NotesTab({super.key});
  final NotesController _controller = Get.put(NotesController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CollapsibleCard(
          textStyle: stCCNonExpandedHeaderTextStyle,
          visible: !IsNullOrEmpty(KBasicInfoId.string) && _controller.viewRight,
          header: 'notes'.tr,
          showAddButton: _controller.isAddNoteVisible.value
              ? false
              : !IsNullOrEmpty(KBasicInfoId.string) &&
                  // !kIsApprovalPending.value && // commmented with permission of akhilesh said "do it as same as web":
                  (kIsDisableFields.isFalse || hasRole('Administrator')) &&
                  _controller.editRight,
          onExpansionChanged: (expanded) {
            if (expanded) {
              _controller.getNotesList();
            }
          },
          onPressedIconButton: () {
            _controller.isAddNoteVisible.value =
                !_controller.isAddNoteVisible.value;
          },
          child: Column(
            children: [
              Visibility(
                visible: _controller.isAddNoteVisible.value,
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: addNoteController,
                          decoration:
                              InputDecoration(hintText: 'addNotesHere'.tr),
                          autofocus: true,
                          validator: (val) =>
                              TextFormFieldValidator(val, 'any note here'),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(
                                Icons.save_alt_rounded,
                                color: Colors.blue,
                              ),
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  try {
                                    await _controller.saveNote(
                                        addNoteController.text.toString());

                                    addNoteController.text = '';
                                    _controller.isAddNoteVisible.value = false;

                                    showToastMessage('saveSuccessfully'.tr,
                                        Type: 1);
                                  } catch (ex) {
                                    KIsLoading.value = false;
                                    showToastMessage('Error in saving Note',
                                        Type: 2);
                                  }
                                }
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 8, 10, 8),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.clear,
                                  color: Colors.red,
                                ),
                                onPressed: () async {
                                  addNoteController.text = '';
                                  _controller.isAddNoteVisible.value = false;
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              _controller.noteViewList.isEmpty
                  ? Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8.0),
                      child: Text('No Records Found'.tr),
                    )
                  : ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _controller.noteViewList.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return NotesTree(
                          dateNote: _controller.noteViewList[index],
                        );
                      }),
            ],
          )),
    );
  }
}

class NotesTree extends StatelessWidget {
  final DateWiseNoteList dateNote;

  const NotesTree({super.key, required this.dateNote});

  @override
  Widget build(BuildContext context) {
    var dateGroup = dateNote;

    return Container(
      color: Colors.white,
      child: Wrap(
        children: [
          Container(
            color: Colors.white,
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 228, 122, 104),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        dateGroup.CDate ?? '',
                        maxLines: 1,
                        style: const TextStyle(
                          // fontSize: 15,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  if (dateGroup.NoteList != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: dateGroup.NoteList!.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          return TimelineTile(
                            indicatorStyle: IndicatorStyle(
                              padding: const EdgeInsets.all(0.5),
                              indicatorXY: 0.5,
                              height: 40,
                              width: 40,
                              indicator: Card(
                                  shadowColor: Colors.grey,
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15.0),
                                  ),
                                  elevation: 5,
                                  child: const Icon(
                                    FontAwesome.comment_dots,
                                    color: Colors.blue,
                                  )),
                            ),
                            // afterLineStyle:
                            //     LineStyle(thickness: 5, color: Colors.red),
                            beforeLineStyle: const LineStyle(
                                thickness: 5, color: Colors.grey),
                            isLast: dateGroup.NoteList!.length == index + 1,
                            isFirst: index == 0,
                            endChild: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  trailing: IconWithText(
                                    dateGroup.NoteList![index].CTime ?? '',
                                    icon: FontAwesome.clock,
                                  ),
                                  subtitle: HtmlWidget(
                                      dateGroup.NoteList![index].NoteContent ?? ''),
                                  title: Text(
                                    dateGroup.NoteList![index].CreatedBy ?? '',
                                    style: TextStyle(
                                      color: Colors.blue.shade900,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
