import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Regularization/Controller/edit_regularization_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';

final ScrollController _singleChildScrollController = ScrollController();
late EditRegularizationController _controller;
final formBuilderKey = GlobalKey<FormBuilderState>();

class EditRegularizationView extends StatefulWidget {
  final String? employeeId;
  final DateTime? fromDate;
  final DateTime? toDate;

  const EditRegularizationView({
    super.key,
    this.employeeId,
    this.fromDate,
    this.toDate,
  });

  // const EditRegularizationView({super.key});

  @override
  State<EditRegularizationView> createState() => _EditRegularizationViewState();
}

class _EditRegularizationViewState extends State<EditRegularizationView> {
  @override
  void initState() {
    _controller = Get.put(EditRegularizationController());
    super.initState();
    _initializeData(); // Async work handled separately
  }

  Future<void> _initializeData() async {
    if (widget.employeeId != null) {
      _controller.regularizationListModel.value.EmployeeId = widget.employeeId;
    }

    if (widget.fromDate != null) {
      _controller.regularizationListModel.value.FromDate = widget.fromDate;
    }

    if (widget.toDate != null) {
      _controller.regularizationListModel.value.ToDate = widget.toDate;
    }

    // Fetch timesheet if any value is provided
    if (widget.employeeId != null ||
        widget.fromDate != null ||
        widget.toDate != null) {
      await _controller.getUserList();
      await _controller.getEmployeeTimeSheetData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        bottomNavigationBar: const SizedBox(
            height: kMinInteractiveDimension, child: ShowBottomButtons()),
        appBar: commonAppBar('Regularization'),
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
                controller: _singleChildScrollController,
                physics: const BouncingScrollPhysics(),
                child: Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 5,
                  shape: stCardShape,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FormBuilder(
                      key: formBuilderKey,
                      child: Column(
                        children: [
                          CommonDropDown(
                            isEnable: !_controller.isEdit.value &&
                                (!hasRights(
                                        'REGULARIZATION_DETAILS', 'ISOWN') ||
                                    hasRole('Administrator')),
                            label: 'Employee Name',
                            dropDownElements: _controller.userList,
                            value: _controller
                                .regularizationListModel.value.EmployeeId,
                            isMandatory: true,
                            onChanged: (dynamic newSelectedValue) async {
                              _controller.regularizationListModel.value
                                  .EmployeeId = newSelectedValue.Id;
                              await _controller.getEmployeeTimeSheetData();
                            },
                            validator: (value) {
                              if (IsNullOrEmpty(_controller
                                  .regularizationListModel.value.EmployeeId
                                  .toString())) {
                                return 'Employee Name'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                          CommonDateTimePicker(
                            lastDate: _controller.today,
                            isEnable: !_controller.isEdit.value,
                            label: 'From Date',
                            value: _controller
                                .regularizationListModel.value.FromDate,
                            time: false,
                            isMandatory: true,
                            onChanged: (DateTime? newValue) async {
                              _controller.regularizationListModel.value
                                  .FromDate = newValue;
                              await _controller.getEmployeeTimeSheetData();
                            },
                            validator: (value) {
                              if (IsNullOrEmpty(value.toString())) {
                                return 'From Date'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                          CommonDateTimePicker(
                            lastDate: _controller.today,
                            isEnable: !_controller.isEdit.value,
                            firstDate: _controller
                                .regularizationListModel.value.FromDate,
                            label: 'To Date',
                            value: _controller
                                .regularizationListModel.value.ToDate,
                            time: false,
                            isMandatory: true,
                            onChanged: (DateTime? newValue) async {
                              _controller.regularizationListModel.value.ToDate =
                                  newValue;
                              await _controller.getEmployeeTimeSheetData();
                            },
                            validator: (value) {
                              if (IsNullOrEmpty(value.toString())) {
                                return 'To Date'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                          const DateWiseListing('true'),
                        ],
                      ),
                    ),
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

class ShowBottomButtons extends StatelessWidget {
  const ShowBottomButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final bool editRight = (hasRights('HR_REGULARIZATION_BASIC', 'EDIT') ||
        hasRole('Administrator'));

    if (!editRight) {
      return const SizedBox();
    }

    if (editRight) {
      return Obx(() {
        if (_controller.isEdit.value && !_controller.btnAllSaveVisible.value) {
          return GestureDetector(
            onTap: () async {
              if (formBuilderKey.currentState!.validate()) {
                bool? isSuccess =
                    await _controller.saveRegularizationPreMappingData('');
                if (isSuccess != null && isSuccess) {
                  Navigator.pop(context);
                }
              } else {
                showToastMessage('Please Fill Required Detail'.tr);
              }
              FocusScope.of(context).unfocus(); // avoid popup
            },
            child: Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: const Text('Save'),
            ),
          );
        } else if (!_controller.isEdit.value) {
          return GestureDetector(
            onTap: () async {
              if (formBuilderKey.currentState!.validate()) {
                bool? isSuccess = await _controller.saveRegularizationData('');
                if (isSuccess != null && isSuccess) {
                  Navigator.pop(context);
                }
              } else {
                showToastMessage('Please Fill Required Detail'.tr);
              }
              FocusScope.of(context).unfocus(); // avoid popup
            },
            child: Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: const Text('Save'),
            ),
          );
        } else {
          return const SizedBox();
        }
      });
    } else {
      return const SizedBox();
    }
  }
}

class DateWiseListing extends StatefulWidget {
  final String flag;

  const DateWiseListing(
    this.flag, {
    super.key,
  });

  @override
  State<DateWiseListing> createState() => _DateWiseListingState();
}

class _DateWiseListingState extends State<DateWiseListing> {
  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Obx(
        () {
          if (_controller.showLoading.value) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else {
            return Container(
                child: _controller.userCheckInOutData.isNotEmpty
                    ? _controller.userCheckInOutData.isNotEmpty
                        ? SingleChildScrollView(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            physics: const BouncingScrollPhysics(),
                            controller: _singleChildScrollController,
                            child: Column(
                              children: [
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:
                                      _controller.userCheckInOutData.length,
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    var item =
                                        _controller.userCheckInOutData[index];
                                    return GestureDetector(
                                      onTap: () async {
                                        {
                                          if ((_controller.isEdit.value &&
                                                  !_controller.btnAllSaveVisible
                                                      .value) ||
                                              (!_controller.isEdit.value)) {
                                            await showCheckInCheckoutUpdatePopup(
                                                widget.flag, item, index);
                                          }
                                        }
                                      },
                                      child: Card(
                                        shape: stCardShape,
                                        color: Colors.white,
                                        child: Padding(
                                          padding:
                                              const EdgeInsetsDirectional.all(
                                                  10.0),
                                          child: Column(children: [
                                            OverflowBar(
                                              alignment: MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                IconWithText(
                                                  GetDateInFormat(item.Date),
                                                  icon:
                                                      FontAwesome.calendar_days,
                                                  style: const TextStyle(
                                                      color: Colors.blue,
                                                      fontSize: header2),
                                                ),
                                                if (!IsNullOrEmpty(item.Day))
                                                  IconWithText(
                                                    item.Day,
                                                    style: TextStyle(
                                                        fontSize: header2,
                                                        color: item.Day ==
                                                                'Saturday'
                                                            ? Colors.lightBlue
                                                            : item.Day ==
                                                                    'Sunday'
                                                                ? Colors.red
                                                                : Colors.black),
                                                  ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                    children: [
                                                      OverflowBar(
                                                        alignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          IconWithText(
                                                            item.NewCheckIn !=
                                                                    null
                                                                ? DateFormat(
                                                                        'HH:mm')
                                                                    .format(item
                                                                        .NewCheckIn!)
                                                                : '-',
                                                            boldText:
                                                                'Check In : ',
                                                          ),
                                                          IconWithText(
                                                            item.NewCheckOut !=
                                                                    null
                                                                ? DateFormat(
                                                                        'HH:mm')
                                                                    .format(item
                                                                        .NewCheckOut!)
                                                                : '-',
                                                            boldText:
                                                                ' Check Out : ',
                                                          ),
                                                        ],
                                                      ),
                                                      OverflowBar(
                                                        alignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          IconWithText(
                                                            visible:
                                                                !IsNullOrEmpty(
                                                                    item.Comments),
                                                            item.Comments,
                                                            boldText:
                                                                'Reason : ',
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                    flex: 1,
                                                    child: GestureDetector(
                                                        child: const Icon(
                                                          FontAwesome
                                                              .circle_xmark_solid,
                                                          size: 20,
                                                          color: Colors.red,
                                                        ),
                                                        onTap: () {
                                                          _controller
                                                              .deleteItem(
                                                                  index);
                                                        }))
                                              ],
                                            ),
                                          ]),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          )
                        : Center(
                            child: Text('No Records Found'.tr),
                          )
                    : Center(
                        child: Text('No Records Found'.tr),
                      ));
          }
        },
      ),
    );
  }
}

showCheckInCheckoutUpdatePopup(
    String flag, RegularizationList item, int index) async {
  final rejectKey = GlobalKey<FormBuilderState>();
  _controller.newCheckIn = item.NewCheckIn;
  _controller.newCheckOut = item.NewCheckOut;
  _controller.comments = item.Comments;
  return await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Update Timings'),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: FormBuilder(
                key: rejectKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonDateTimePicker(
                      label: 'Date',
                      isEnable: false,
                      time: false,
                      value: item.Date,
                      onChanged: (date) => null,
                      validator: (value) {
                        if (IsNullOrEmpty(value.toString())) {
                          return 'Check In Time'.tr + 'Is Required'.tr;
                        }
                        return null;
                      },
                    ),
                    CommonTimePicker(
                      label: 'Check In Time',
                      value: item.NewCheckIn,
                      isMandatory: true,
                      onChanged: (DateTime? value) {
                        if (value != null) {
                          _controller.newCheckIn = DateTime(
                            item.Date!.year,
                            item.Date!.month,
                            item.Date!.day,
                            value.hour,
                            value.minute,
                            value.second,
                            value.millisecond,
                            value.microsecond,
                          );
                        }
                      },
                      validator: (value) {
                        if (IsNullOrEmpty(value.toString())) {
                          return 'Check In Time'.tr + 'Is Required'.tr;
                        }
                        return null;
                      },
                    ),
                    CommonTimePicker(
                      label: 'Check Out Time',
                      value: item.NewCheckOut,
                      isMandatory: true,
                      onChanged: (DateTime? value) {
                        if (value != null) {
                          _controller.newCheckOut = DateTime(
                            item.Date!.year,
                            item.Date!.month,
                            item.Date!.day,
                            value.hour,
                            value.minute,
                            value.second,
                            value.millisecond,
                            value.microsecond,
                          );
                        }
                      },
                      validator: (value) {
                        if (IsNullOrEmpty(value.toString())) {
                          return 'Check Out Time'.tr + 'Is Required'.tr;
                        }
                        return null;
                      },
                    ),
                    CommonTextField(
                      value: item.Comments,
                      maxLine: 2,
                      label: 'Reason'.tr,
                      isMandatory: true,
                      onChanged: (String value) {
                        _controller.comments = value;
                      },
                      validator: (value) {
                        if (IsNullOrEmpty(value.toString())) {
                          return 'Reason'.tr + 'Is Required'.tr;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
          actionsPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (rejectKey.currentState!.validate()) {
                        item.NewCheckIn = _controller.newCheckIn;
                        item.NewCheckOut = _controller.newCheckOut;
                        item.Comments = _controller.comments;
                        _controller.userCheckInOutData.refresh();
                        Get.back();
                      } else {
                        showToastMessage('Please Fill Required Detail'.tr);
                      }
                      FocusScope.of(context).unfocus(); // avoid popup
                    },
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child: const Text('Save'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                    },
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                    child: const Text('Cancel',
                        style: TextStyle(color: Colors.black)),
                  ),
                ),
              ],
            )
          ],
        );
      });
}
