import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/View/send_letter_view.dart';
import 'package:octabees/Modules/CommonModules/View/tasks_view.dart';
import 'package:octabees/Modules/Documents/View/documents_view.dart';
import 'package:octabees/Modules/Job/Controller/list_job_controller.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/all_models.dart';

import '../../Others/app_routes.dart';
import '../Controller/view_job_controller.dart';

late JobController _controller;
late JobListController _jobListController;

final _formKey = GlobalKey<FormBuilderState>();

class JobView extends StatefulWidget {
  const JobView({super.key});

  @override
  State<JobView> createState() => _JobViewState();
}

class _JobViewState extends State<JobView> {
  @override
  void initState() {
    _controller = Get.put(JobController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        floatingActionButton: _controller.multiFloatingActionButton(), //fab
        appBar: commonAppBar(
          'TaskView'.tr,
        ),
        bottomNavigationBar: Obx(() {
          return Visibility(
            visible: !_controller.showLoading.value,
            child: Container(
                color: Colors.transparent,
                height: kMinInteractiveDimension,
                child: const BottomButtons()),
          );
        }),
        body: Obx(
          () {
            var item = _controller.tasks.value;
            var tch = _controller.TCVM.value;
            var tsh = _controller.TSVM.value;
            if (_controller.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: Container(
                  padding: const EdgeInsets.all(5.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonCustomerDetails(
                        primaryId: item.ReferenceId.value,
                        visible: item.ReferenceId.hasValue,
                        companyName: item.CompanyName,
                        contactNo: item.ContactNo,
                        customerName: item.CustomerName,
                        email: item.EmailId,
                        address: item.CompAddress,
                        plccsc: getFormatedProductLineCategoryName(
                            item.ProductLineName,
                            item.CategoryName,
                            item.SubCategoryName),
                        openCallLog: false,
                        emailCallBack: () async {
                          var map = {
                            'PageType': kOrderType,
                            'ReferenceId': KBasicInfoId.value,
                            'ProductLineId': item.ProductLineId,
                            'CategorId': item.CategoryId,
                            'SubCategoryId': item.SubCategoryId,
                            'EmailId': item.EmailId,
                            'OrderPrefix': '${item.OrderPrefix}',
                            'ProcessStatusId': item.ProcessStatusId,
                          };
                          await Get.to(() => const SentLetter(),
                              arguments: map);
                        },
                      ),
                      // Company name
                      Card(
                        elevation: 5,
                        shape: stCardShape,
                        child: Container(
                          width: double.maxFinite,
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 5.0, bottom: 5),
                                child: Text(
                                  'TaskDetails'.tr,
                                  style: stCCNonExpandedHeaderTextStyle,
                                ),
                              ),
                              item.PageType != null &&
                                      item.PageType.toLowerCase() == "lead"
                                  ? Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Card(
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 15),
                                            child: GestureDetector(
                                              behavior:
                                                  HitTestBehavior.translucent,
                                              onTap: () =>
                                                  _controller.onListItemTap(
                                                      item.ReferenceId),
                                              child: IconWithText(
                                                icon: FontAwesome.hashtag_solid,
                                                item.OrderPrefix ?? '',
                                                padding: const EdgeInsets.only(
                                                    bottom: 5.0),
                                                iconSize: 12,
                                                customSpace: ' ',
                                                style: const TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: header4),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Flexible(
                                          child: IconWithText(
                                            GetDateInFormat(item.JobDate,
                                                showDateTime: true),
                                            padding: const EdgeInsets.only(
                                                bottom: 5.0),
                                            icon: FontAwesome.calendar_days,
                                            style: const TextStyle(
                                                fontSize: header4,
                                                color: Colors.black),
                                          ),
                                        ),
                                      ],
                                    )
                                  : CommonOrderNoAndDateWidget(
                                      orderNo: item.OrderPrefix,
                                      orderDate: item.JobDate,
                                      showTime: true,
                                    ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconWithText(
                                    item.TaskCategory ?? '',
                                    visible: !IsNullOrEmpty(item.TaskCategory),
                                    icon: FontAwesome.book_open_solid,
                                    customSpace: '  ',
                                    iconSize: 15.0,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: Colors.black),
                                  ),
                                  Flexible(
                                    child: IconWithText(
                                      '${item.TaskTime ?? 00.00} Hr',
                                      visible: item.TaskTime != null,
                                      icon: FontAwesome.clock,
                                      iconSize: 15.0,
                                      style: const TextStyle(
                                          fontSize: header3,
                                          color: Colors.black),
                                    ),
                                  ),
                                ],
                              ),
                              Visibility(
                                visible: !IsNullOrEmpty(item.TaskPriority),
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Colors.black,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5))),
                                  margin: const EdgeInsets.only(
                                      left: 2.0, bottom: 5),
                                  padding: const EdgeInsets.all(3),
                                  child: IconWithText(
                                    item.TaskPriority,
                                    padding: const EdgeInsets.all(1),
                                    icon: FontAwesome.turn_up_solid,
                                    iconColor: Colors.white,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              IconWithText(
                                item.TaskDescription ?? '',
                                visible: !IsNullOrEmpty(item.TaskDescription),
                                icon: FontAwesome.comment_dots,
                                iconSize: 15.0,
                                style: const TextStyle(
                                    fontSize: header4, color: Colors.black),
                              ),
                              IconWithText(
                                item.VariantName ?? '',
                                visible: !IsNullOrEmpty(item.VariantName),
                                icon: FontAwesome.cubes_solid,
                                iconSize: 15.0,
                                style: const TextStyle(
                                    fontSize: header4, color: Colors.black),
                              ),
                              IconWithText(
                                'Inspection Qty : ',
                                boldText: (item.InspectionQty ?? 0)
                                    .toStringAsFixed(2),
                                showBoldAfterText: true,
                                visible: !IsNullOrEmpty(item.VariantName),
                              ),
                              OverflowBar(
                                alignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconWithText(
                                    'Passed Qty : ',
                                    boldText: (item.PassedQty ?? 0)
                                        .toStringAsFixed(2),
                                    showBoldAfterText: true,
                                    visible: !IsNullOrEmpty(item.VariantName),
                                  ),
                                  IconWithText(
                                    'Failed Qty : ',
                                    boldText: (item.FailedQty ?? 0)
                                        .toStringAsFixed(2),
                                    showBoldAfterText: true,
                                    visible: !IsNullOrEmpty(item.VariantName),
                                  ),
                                ],
                              ),
                              IconWithText(
                                'Assign by ${item.CreatedByName ?? ''} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                                padding: const EdgeInsets.only(
                                    left: 2.0, bottom: 10),
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12.0),
                                icon: FontAwesome.pen_solid,
                                iconSize: 10.0,
                                iconColor: Colors.grey,
                              ),
                              CommonTextField(
                                onChanged: (String newValue) {
                                  item.UserComments = newValue;
                                },
                                textPadding: const EdgeInsets.only(bottom: 10),
                                value: item.UserComments ?? '',
                                label: 'UserComments'.tr,
                                maxLine: 2,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  hintText: 'UserComments'.tr,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // JOb date

                      CommonOtherDetailsWidget(
                          additionalFieldData: item.AdditionalFieldData),
                      // Additional fields

                      if ((item.TaskCategoryId != null) &&
                          (item.StatusName == 'InProgress' ||
                              item.StatusName == 'Pending' ||
                              item.StatusName == 'Completed'))
                        FormListWidget(item: item),
                      if (!_controller.showLoading.value)
                        TaskCommentHistoryWidget(tch: tch),
                      if (!_controller.showLoading.value) const ImagesBuilder(),
                      if (!_controller.showLoading.value)
                        const DocumentLibrary(),
                      if (item.ProcessStatusName != null)
                        if (!_controller.showLoading.value)
                          TaskProgressHistoryWidget(tph: tsh),
                      const SizedBox(
                        height: 50,
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

class FormListWidget extends StatelessWidget {
  const FormListWidget({
    super.key,
    required this.item,
  });

  final TaskListModel item;

  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      header: 'Forms',
      initiallyExpanded: item.JobSurveyDetails!.isNotEmpty ? true : false,
      child: item.JobSurveyDetails!.isNotEmpty
          ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: item.JobSurveyDetails?.length,
              // _controller.jobSurveyDetail.length,
              itemBuilder: (BuildContext context, int index) {
                var form = item.JobSurveyDetails![index];
                return GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  child: Padding(
                    padding: stPaddingBottom5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            form.SurveyName ?? '',
                            style: const TextStyle(
                              fontSize: 14.0,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        IconButton(
                            onPressed: () async {
                              await getViewFeedbackbyId(
                                convertId: form.Id.value,
                                param_2: form.Id.value,
                                id: KJobId.value,
                              );
                            },
                            icon:
                                const Icon(Icons.download, color: Colors.blue)),
                      ],
                    ),
                  ),
                  onTap: () async {
                    await _controller.onFormTap(form.Id, item.Id);
                  },
                );
              },
            )
          : Container(
              margin: const EdgeInsets.all(15.0),
              child: const Text('No Forms Found',
                  style: TextStyle(fontSize: 15.0, color: Colors.black)),
            ),
    );
  }
}

class TaskCommentHistoryWidget extends StatelessWidget {
  const TaskCommentHistoryWidget({super.key, required this.tch});

  final List<TaskCommentsViewModal> tch;

  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      header: 'Comment History',
      initiallyExpanded: false,
      onExpansionChanged: (val) {},
      child: tch!.isNotEmpty
          ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tch?.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return CommentHistoryTree(
                  tchvm: tch![index],
                );
              })
          : Container(
              margin: const EdgeInsets.all(15.0),
              child: const Text('No Comment History',
                  style: TextStyle(fontSize: 15.0, color: Colors.black)),
            ),
    );
  }
}

bool showStartButton = false, showCompleteButton = false;

class BottomButtons extends StatelessWidget {
  const BottomButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var task = _controller.tasks.value;

      showStartButton = false;
      showCompleteButton = false;

      if (_controller.actionRights.value &&
          (kIsDisableFields.isFalse &&
                  ((task.AssignTo ?? '').toLowerCase() ==
                      KUserId.toLowerCase()) ||
              hasRole('Administrator'))) {
        showStartButton = task.StatusName == 'Pending';
        if (task.StatusName == 'InProgress') {
          if (_controller.hideShowTaskComplete.isFalse) {
            showCompleteButton = true;
          } else {
            if (_controller.tasks.value.JobSurveyDetails.value.isNotEmpty) {
              if ((_controller.tasks.value.FeedBackCount ?? 0) > 0) {
                showCompleteButton = true;
              } else {
                showCompleteButton = false;
              }
            } else {
              showCompleteButton = true;
            }
          }
        }
      }
      if (showStartButton) {
        return commonButton(
          borderRadius: 0,
          icon: FontAwesome.check_solid,
          onPressed: () async {
            await _controller.createTask(1);
            _controller.update();
          },
          label: 'Start Task',
        );
      } else if (showCompleteButton) {
        // Compulsory to create new task before completing current task.
        if (_controller.createNewTaskWhileCompletingCurrentTask) {
          return commonButton(
            borderRadius: 0,
            label: 'Complete Task & Create New Task',
            icon: FontAwesome.check_solid,
            onPressed: () async {
              if (!IsNullOrEmpty(task.QcInspectionId) &&
                  ((task.FeedBackCount ?? 0) == 0)) {
                showToastMessage('Please Fill ${task.TaskCategory ?? ""} Form');
              }

              _controller.update();
              await Get.toNamed(Routes.CREATE_TASK,
                  arguments: ['createNewTaskWhileCompletingCurrentTask', true]);
            },
          );
        } else {
          return commonButton(
            borderRadius: 0,
            label: 'Complete Task',
            icon: FontAwesome.check_solid,
            onPressed: () async {
              if (!IsNullOrEmpty(task.QcInspectionId) &&
                  ((task.FeedBackCount ?? 0) == 0)) {
                showToastMessage('Please Fill ${task.TaskCategory ?? ""} Form');
              } else {
                await _controller.createTask(2);
              }

              _controller.update();
              if (KisFromLead.value.isTrue) {
                // isFromLead = false;
                await Get.toNamed(Routes.CREATE_TASK);
                await tasksController.refreshTaskList();
              } else {
                showAlertDialog(
                    'Confirmation !', 'Do you want to create a new task?',
                    onConfirm: () async {
                  Get.back();
                  kOrderType = 'Task';
                  await Get.toNamed(Routes.CREATE_TASK);
                  KBasicInfoId.value = '';
                  await _jobListController.search();
                });
              }
            },
          );
        }
      } else {
        return commonButton(
          borderRadius: 0,
          label: 'Back',
          onPressed: () async {
            Get.back();
          },
        );
      }
    });
  }
}

class CommentHistoryTree extends StatelessWidget {
  final TaskCommentsViewModal tchvm;

  const CommentHistoryTree({super.key, required this.tchvm});

  @override
  Widget build(BuildContext context) {
    var dateGroup = tchvm;
    var commentswithstatus = '';
    if (!IsNullOrEmpty(dateGroup.Comments)) {
      commentswithstatus =
          "${(dateGroup.Status ?? "")!} - ${dateGroup.Comments ?? ""}";
    } else {
      commentswithstatus = dateGroup.Status ?? '';
    }
    var usercomment = '';
    if (!IsNullOrEmpty(dateGroup.UserName)) {
      usercomment = "by ${dateGroup.UserName ?? ''}";
    }
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.black, width: 2)),
      ),
      //color: Colors.white,
      child: Wrap(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 184, 184),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      dateGroup.UpdatedDatetring ?? '',
                      maxLines: 1,
                      style: const TextStyle(
                        // fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                if (!IsNullOrEmpty(commentswithstatus))
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      commentswithstatus ?? '',
                      maxLines: 30,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                if (!IsNullOrEmpty(usercomment))
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconWithText(
                      usercomment ?? '',
                      maxLine: 30,
                      icon: FontAwesome.pencil_solid,
                      customSpace: '  ',
                      iconSize: 15.0,
                      iconColor: Color.fromARGB(255, 86, 85, 85),
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color.fromARGB(255, 86, 85, 85),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TaskProgressHistoryWidget extends StatelessWidget {
  const TaskProgressHistoryWidget({super.key, required this.tph});

  final List<TaskScheduleViewModal> tph;

  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      header: 'WBS Task Progress',
      initiallyExpanded: true,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TopBannerCard(
                  label: 'Total Quantity'.tr,
                  value: _controller.totalQuantity.value.toString(),
                  backgroundColor: HexColor('#0073b7'),
                ),
              ),
              Expanded(
                child: TopBannerCard(
                  label: 'Completed %'.tr,
                  value:
                      '${_controller.completedPercentage.value.toDouble()} %',
                  backgroundColor: HexColor('#f39c12'),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: TopBannerCard(
                  label: 'Pending Quantity'.tr,
                  value: '${_controller.pendingQuantity.value}',
                  backgroundColor: HexColor('#ff851b'),
                ),
              ),
              Expanded(
                child: TopBannerCard(
                  label: 'Completed Quantity'.tr,
                  value: '${_controller.completedQuantity.value}',
                  backgroundColor: HexColor('#00a65a'),
                ),
              ),
            ],
          ),
          Visibility(
            visible: !showStartButton && showCompleteButton,
            child: TextButton(
              style: ButtonStyle(
                backgroundColor:
                    MaterialStateProperty.all<Color>(Colors.transparent),
              ),
              child: DottedBorder(
                padding: const EdgeInsets.all(5),
                borderType: BorderType.RRect,
                color: Colors.blue,
                child: const Center(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(FontAwesome.pencil_solid,
                        size: 18, color: Colors.blue),
                    Text(' Update Today\'s Progress'),
                  ],
                )),
              ),
              onPressed: () => showUpdateTodaysProgressPopup(),
            ),
          ),
          const SizedBox(height: 25),
          Table(
            border: const TableBorder(
              horizontalInside: BorderSide(
                  width: 1, color: Colors.grey, style: BorderStyle.solid),
              bottom: BorderSide(
                  width: 1, color: Colors.grey, style: BorderStyle.solid),
            ),
            children: [
              TableRow(
                children: [
                  TableCell(
                    child: Container(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        'Date',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  TableCell(
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text(
                        'Expected',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  TableCell(
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text(
                        'Completed',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  TableCell(
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text(
                        'Remarks',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              if (_controller.TSVM.isNotEmpty)
                ..._controller.TSVM.map(
                  (element) => TableRow(
                    children: [
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Container(
                          alignment: Alignment.centerLeft,
                          child: Text(GetDateInFormat(element.Date,
                              showDateTime: false)),
                        ),
                      ),
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('${element.Target ?? 0.0}'),
                            Text(
                              element.UOM ?? '',
                              style: const TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('${element.ActualTarget ?? 0.0}'),
                            Text(element.UOM ?? '',
                                style: const TextStyle(fontSize: 10)),
                          ],
                        ),
                      ),
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: IsNullOrEmpty(element.Remark)
                            ? Container(
                                height: 40,
                                alignment: Alignment.center,
                                child: const Text('-'))
                            : Container(
                                height: 40,
                                alignment: Alignment.center,
                                child: IconButton(
                                    onPressed: () async {
                                      showRemarkPopup(element.Remark ?? 'NA');
                                    },
                                    icon: const Icon(FontAwesome.comment_dots,
                                        size: 15, color: Colors.green))),
                      ),
                    ],
                  ),
                )
            ],
          ),
        ],
      ),
    );
  }

  void showUpdateTodaysProgressPopup() async {
    await _controller.getScheduleDetailsByDate();
    if (_controller.scheduleViewModal != null) {
      showAlertDialog(
        'Update Today\'s Progress',
        '',
        titleColor: Colors.black,
        content: SingleChildScrollView(
          child: FormBuilder(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: CommonTextField(
                        textInputType: stPriceTextInputType,
                        isMandatory: true,
                        value:
                            '${_controller.scheduleViewModal.ActualTarget ?? '0'}',
                        label: 'Current Progress'.tr,
                        onChanged: (String newValue) {
                          _controller.currentProgress = newValue.toDouble();
                        },
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: CommonTextField(
                        isMandatory: false,
                        label: 'UOM'.tr,
                        isEnable: false,
                        value: _controller.scheduleViewModal.UOM ?? '',
                      ),
                    ),
                  ],
                ),
                CommonDateTimePicker(
                    label: 'Date'.tr,
                    value: _controller.scheduleViewModal.TaskDate ??
                        _controller.todayDate,
                    firstDate: _controller.todayDate,
                    time: false,
                    onChanged: (DateTime? newValue) {
                      if (newValue != null) {
                        _controller.todayDate = newValue;
                      }
                    },
                    isMandatory: true,
                    isEnable: false),
                CommonTextField(
                  onChanged: (String newValue) {
                    _controller.remark = newValue;
                  },
                  textPadding: const EdgeInsets.only(bottom: 10),
                  value: _controller.scheduleViewModal.Remark ?? '',
                  label: 'Remarks (if any)'.tr,
                  maxLine: 2,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText: 'Remarks'.tr,
                  ),
                ),
              ],
            ),
          ),
        ),
        confirmColor: Colors.green,
        cancelText: 'Cancel',
        onCancel: () {
          // _controller.approvalDetails.Comments = '';
        },
        confirmText: 'Save',
        onConfirm: () async {
          if (_formKey.currentState!.validate()) {
            Get.back();
            await _controller.saveScheduleDetail();
          } else {
            showToastMessage('Please Fill Required Detail.'.tr);
          }
        },
      );
    }
  }

  showRemarkPopup(String remark) {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Remarks'),
          content: Text(remark),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
    // showAlertDialog(
    //   'Remarks',
    //   '',
    //   titleColor: Colors.black,
    //   content: SingleChildScrollView(
    //     child: FormBuilder(
    //       key: _formKey,
    //       child: Column(
    //         children: [
    //           CommonTextField(
    //             textPadding: const EdgeInsets.only(bottom: 10),
    //             isEnable: false,
    //             value: remark,
    //             label: 'Remarks'.tr,
    //             maxLine: 2,
    //             decoration: InputDecoration(
    //               border: const OutlineInputBorder(),
    //               hintText: 'Remarks'.tr,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}

class TopBannerCard extends StatelessWidget {
  const TopBannerCard({
    super.key,
    required this.label,
    required this.value,
    required this.backgroundColor,
  });
  final String label;
  final String? value;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      margin: const EdgeInsets.all(5),
      child: Card(
        elevation: 10,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: backgroundColor, width: 3),
                  // top: BorderSide(color: backgroundColor, width: 2),
                  // right: BorderSide(color: backgroundColor, width: 2),
                  // left: BorderSide(color: backgroundColor, width: 2)
                ),

                // color: Colors.white

                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white,
                      Colors.white,
                      Colors.white,
                      Colors.white,
                      Colors.white,
                      backgroundColor
                    ])),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  value ?? '',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
