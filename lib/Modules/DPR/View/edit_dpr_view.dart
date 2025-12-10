import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/View/wbs_activity_view.dart';
import 'package:octabees/Modules/DPR/Controller/edit_dpr_controller.dart';
import 'package:octabees/Modules/Documents/View/documents_view.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

final ScrollController _singleChildScrollController = ScrollController();
late EditDPRController editDPRController;

class EditDprView extends StatefulWidget {
  const EditDprView({super.key});

  @override
  State<EditDprView> createState() => _EditDprViewState();
}

class _EditDprViewState extends State<EditDprView> {
  @override
  void initState() {
    editDPRController = Get.put(EditDPRController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        bottomNavigationBar: const SizedBox(
            height: kMinInteractiveDimension, child: ShowBottomButtons()),
        appBar: commonAppBar(
          'DPR',
          actions: [
            Visibility(
              visible: !IsNullOrEmpty(KBasicInfoId.value) &&
                  (hasRights('DPR_DETAILS', 'DELETE') ||
                      hasRole('Administrator')),
              child: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () {
                  // if(_controller.objExpense.value.)

                  showDeleteAlert(
                    () {
                      editDPRController.deleteDPR();
                    },
                  );
                },
              ),
            ),
          ],
        ),
        body: Obx(
          () {
            return editDPRController.showLoading.value
                ? Center(
                    child: Container(),
                  )
                : SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    controller: _singleChildScrollController,
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        Card(
                          margin: const EdgeInsets.all(10),
                          elevation: 5,
                          shape: stCardShape,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                CommonDateTimePicker(
                                  lastDate: editDPRController.today,
                                  firstDate:
                                      editDPRController.dayBeforeYesterday,
                                  label: 'Date & Time',
                                  value: editDPRController.kDPR.value.Id != null
                                      ? editDPRController.kDPR.value.Date
                                      : DateTime.now(),
                                  time: true,
                                  isEnable: (!IsNullOrEmpty(editDPRController
                                              .kDPR.value.Id)) &&
                                          editDPRController
                                                  .kDPR.value.CheckOutDate !=
                                              null
                                      ? false
                                      : true,
                                  onChanged: (DateTime? newValue) {
                                    if (newValue != DateTime.now()) {
                                      editDPRController.kDPR.value.Date =
                                          newValue;
                                    }
                                  },
                                ),
                                CommonDropDown(
                                  isEnable:
                                      (!hasRights('DPR_DETAILS', 'ISOWN') ||
                                          hasRole('Administrator')),
                                  label: 'Filled By',
                                  dropDownElements:
                                      editDPRController.userList,
                                  value: editDPRController.kDPR.value.FilledBy,
                                  onChanged: (dynamic newSelectedValue) {
                                    editDPRController.kDPR.value.FilledBy =
                                        newSelectedValue.Id;
                                  },
                                ),
                                CommonTextField(
                                  value: editDPRController.DprOrderName,
                                  // modelValue: editDPRController.kDPR.value.OrderNo ?? '',
                                  label:
                                      'Project / CO / Lead / AMC / Complaints',
                                  icons: const Icon(Icons.search),
                                  onTap: () {
                                    editDPRController.showProjectPopup();
                                  },
                                ),
                                CommonTextField(
                                  value:
                                      editDPRController.kDPR.value.Comments ??
                                          '',
                                  label: 'Details of Work Done',
                                  maxLine: 3,
                                  autoFocus: false,
                                  onChanged: (value) {
                                    editDPRController.kDPR.value.Comments =
                                        value;
                                  },
                                ),
                                CommonTextField(
                                  value: editDPRController
                                          .kDPR.value.NextDayPlanning ??
                                      '',
                                  label: 'Next Day Planning',
                                  autoFocus: false,
                                  maxLine: 3,
                                  onChanged: (value) {
                                    editDPRController
                                        .kDPR.value.NextDayPlanning = value;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        WBSActivityList(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5.0, vertical: 2),
                          editDPRController.kDPR.value.OrderId ?? '',
                          dPRdate: editDPRController.kDPR.value.Date,
                          callback: () async {                            
                            _singleChildScrollController.animateTo(
                              _singleChildScrollController
                                  .position.maxScrollExtent,
                              curve: Curves.easeOut,
                              duration: const Duration(milliseconds: 300),
                            );
                          },
                        ),
                        const ImagesBuilder(
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.0, vertical: 2),
                        ),
                        const DocumentLibrary(
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.0, vertical: 2),
                        ),
                      ],
                    ),
                  );
          },
        ),
      ),
    );
  }
}

class ShowBottomButtons extends StatelessWidget {
  const ShowBottomButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool editRight =
          (hasRights('DPR_DETAILS', 'EDIT') || hasRole('Administrator'));
      final bool isNotSubmitted =
          (editDPRController.kDPR.value.CheckOutDate == null &&
              !IsNullOrEmpty(editDPRController.kDPR.value.Id));

      if (IsNullOrEmpty(editDPRController.kDPR.value.Id) && editRight) {
        return GestureDetector(
          onTap: () async {
            await editDPRController.checkInDPRActivity();
          },
          child: Container(
            color: Colors.blue,
            alignment: Alignment.center,
            child: const Text('Check In'),
          ),
        );
      } else {
        return Row(
          children: [
            if (isNotSubmitted && editRight)
              Flexible(
                child: GestureDetector(
                  onTap: () async {
                    await editDPRController.saveDPRActivity();
                  },
                  child: Container(
                    color: Colors.green,
                    alignment: Alignment.center,
                    child: const Text('Save'),
                  ),
                ),
              ),
            if ((editDPRController.kDPR.value.CheckOutDate == null &&
                    IsNullOrEmpty(
                        editDPRController.kDPR.value.CheckOutLocation) &&
                    !IsNullOrEmpty(editDPRController.kDPR.value.Id)) &&
                editRight)
              Flexible(
                child: GestureDetector(
                  onTap: () async {
                    await editDPRController.submitDPRActivty();
                  },
                  child: Container(
                    color: Colors.blue,
                    alignment: Alignment.center,
                    child: const Text('Submit'),
                  ),
                ),
              ),
          ],
        );
      }
    });
  }
}
