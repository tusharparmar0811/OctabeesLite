import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';

import '../../../all_models.dart';
import '../../Others/common.dart';
import '../../Others/style.dart';
import '../Controller/edit_leave_controller.dart';

late EditLeaveController _controller;

final _formKey = GlobalKey<FormBuilderState>();

class EditLeave extends StatefulWidget {
  const EditLeave({super.key});

  @override
  State<EditLeave> createState() => _EditLeaveState();
}

class _EditLeaveState extends State<EditLeave> {
  @override
  void initState() {
    _controller = Get.put(EditLeaveController());
    super.initState();
  }

  @override
  void dispose() {
    _controller.selectedLeaveType.value = '';
    _controller.selectedLeaveBalance.value = 0.00;
    Get.delete<EditLeaveController>();
    super.dispose();
  }

  double height = Get.height;

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Leaves'.tr),
        bottomNavigationBar: Obx(() => KIsLoading.value
            ? const Center(
                // child: CircularProgressIndicator.adaptive(),
                )
            : Container(
                margin: const EdgeInsets.only(bottom: 5),
                height: 40,
                child: Row(children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 10, right: 10),
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: ElevatedButton(
                        onPressed: () => Get.back(),
                        child: Center(child: Text('Back'.tr)),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: _controller.showCancelButton.value &&
                        checkRightWithVisibility(
                            kOrderType, 'HR_LEAVES_BASIC', 'EDIT'),
                    child: Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10, right: 10),
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(5))),
                        child: ElevatedButton(
                          style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.red),
                          onPressed: () => showAlertDialog(
                            'Confirmation',
                            '',
                            titleColor: Colors.black,
                            content: const SingleChildScrollView(
                              child: Text(
                                'Are you sure you want to cancel?',
                              ),
                            ),
                            confirmColor: Colors.green,
                            cancelColor: Colors.red,
                            cancelText: 'No',
                            onCancel: () {},
                            confirmText: 'Yes',
                            onConfirm: () async {
                              Get.back();
                              await _controller.cancelLeavesDataByID();
                            },
                          ),
                          child: Center(child: Text('Cancel'.tr)),
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: (_controller.approvedflag.value) ? false : true,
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
                            if (_formKey.currentState!.validate()) {
                              await _controller.saveLeavesData();
                            } else {
                              showToastMessage(
                                  'Please Fill Required Detail.'.tr);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ]),
              )),
        body: const GeneralPage(),
      ),
    );
  }
}

class GeneralPage extends StatelessWidget {
  const GeneralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => KIsLoading.value
        ? const Center()
        : Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Obx(() => _controller.showLoading.value
                  ? const Center()
                  : Column(
                      children: [
                        Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: TopBannerCardForLeave(
                                    label: 'Number of \ndays Request'.tr,
                                    value:
                                        '${_controller.leaveCount.NDaysRequest ?? _controller.saveLeave.ActualLeaves ?? '0'}',
                                    backgroundColor: Colors.yellow,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: TopBannerCardForLeave(
                                    label: 'Number of \nOff days'.tr,
                                    value:
                                        '${_controller.leaveCount.NOffDays ?? _controller.saveLeave.NoofOffDays ?? '0'}',
                                    backgroundColor: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: TopBannerCardForLeave(
                                    label: 'Number of \nHoliday'.tr,
                                    value:
                                        '${_controller.leaveCount.NOfHolidays ?? _controller.saveLeave.NoofHoliDays ?? '0'}',
                                    backgroundColor: Colors.yellow,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: TopBannerCardForLeave(
                                    label: 'Actual Number of Request'.tr,
                                    value:
                                        '${_controller.leaveCount.ActualDayRequest ?? _controller.saveLeave.ActualLeaves ?? '0'}',
                                    backgroundColor: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ],
                          // )
                        ),
                        SelectedLeaveBalance(
                          leaveBalance: _controller.selectedLeaveBalance.value,
                          leaveType: _controller.selectedLeaveType.value,
                        ),
                        const CreateLeave(),
                        const LeaveBalance(),
                        const LeaveHistory(),
                      ],
                    )),
            ),
          ));
  }
}

class CreateLeave extends StatelessWidget {
  const CreateLeave({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: stCardShape,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FormBuilder(
          key: _formKey,
          child: Obx(
            () {
              if (KIsLoading.value) {
                return const Center();
              } else {
                return Column(
                  children: [
                    Autocomplete<IDValuePair>(
                      initialValue: TextEditingValue(
                          text: _controller.leaveData.FullName ??
                              _controller.eName.toString()),
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (textEditingValue.text.isEmpty) {
                          return List.empty();
                        }
                        return _controller.employeeList
                            .where((element) => (element.Name ?? '')
                                .toLowerCase()
                                .contains(textEditingValue.text.toLowerCase()))
                            .toList();
                      },
                      displayStringForOption: (IDValuePair d) => d.Name ?? '',
                      onSelected: (IDValuePair d) async {
                        _controller.selectedLeaveType.value = '';
                        _controller.saveLeave.EmployeeId = d.ID;
                        _controller.leaveRequest.EmpGender = d.Gender;
                        _controller.maritalStatus = d.MaritalStatus;
                        _controller.leaveData.FullName = d.Name;
                        _controller.saveLeave.LeaveType = '';
                        _controller.leaveTypeList.clear();
                        _controller.typeList.clear();
                        KIsLoading.value = true;
                        _controller.getLeavesBalanceByEmpId();
                        await _controller.getLeaveType();
                        KIsLoading.value = false;
                      },
                      fieldViewBuilder: (context, textEditingController,
                          focusNode, onFieldSubmitted) {
                        return CommonTextField(
                          label: 'Employee Name',
                          controller: textEditingController,
                          isMandatory: true,
                          onFieldSubmitted: (b) => onFieldSubmitted(),
                          focusNode: focusNode,
                          validator: (value) {
                            if (value.isEmpty) {
                              return 'Employee Name'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                          onChanged: (String? a) {
                            if (a.isEmpty) {
                              _controller.leaveBalanceList.clear();
                            }
                            _controller.selectedLeaveType.value = '';
                            _controller.selectedLeaveBalance.value = 0;
                          },
                        );
                      },
                    ),
                    CommonDropDown(
                        isMandatory: true,
                        value: _controller.saveLeave.LeavePeriodId ?? '',
                        label: 'Leave Period',
                        dropDownElements: _controller.leavePeriodList,
                        onChanged: (dynamic newSelectedValue) async {
                          _controller.saveLeave.LeavePeriodId =
                              newSelectedValue.Id;
                          await _controller.leavesRequest();
                        },
                        validator: (value) {
                          if (value == null &&
                              (_controller.saveLeave.LeavePeriodId ?? '') ==
                                  '') {
                            return 'Leave Period'.tr + 'Is Required'.tr;
                          }
                          return null;
                        }),
                    CommonDateTimePicker(
                        label: 'From Date'.tr,
                        value: _controller.saveLeave.FromDate,
                        // firstDate: _controller.saveLeave.FromDate,
                        lastDate: _controller.saveLeave.ToDate,
                        time: false,
                        onChanged: (DateTime? newValue) async {
                          if (newValue != null) {
                            _controller.saveLeave.FromDate = newValue;
                          }
                          await _controller.leavesRequest();
                          _controller.update();
                        },
                        isMandatory: true,
                        validator: (value) {
                          if (value == null) {
                            return 'From Date'.tr + 'Is Required'.tr;
                          }
                          return null;
                        }),
                    CommonDateTimePicker(
                        isEnable: (_controller.saveLeave.LeavePeriodId ==
                                    _controller.halfDayId) ||
                                (_controller.saveLeave.LeavePeriodId ==
                                    _controller.singleDayId)
                            ? false
                            : true,
                        label: 'To Date'.tr,
                        value: _controller.saveLeave.ToDate,
                        firstDate: _controller.saveLeave.FromDate,
                        // lastDate: _controller.saveLeave.ToDate,
                        time: false,
                        onChanged: (DateTime? newValue) async {
                          if (newValue != null) {
                            _controller.saveLeave.ToDate = newValue;
                          }
                          await _controller.leavesRequest();
                        },
                        isMandatory: true,
                        validator: (value) {
                          if (value == null) {
                            return 'To Date'.tr + 'Is Required'.tr;
                          }

                          return null;
                        }),
                    CommonDropDown(
                        isMandatory: true,
                        value: _controller.saveLeave.LeaveType ?? '',
                        label: 'LeaveType',
                        dropDownElements: _controller.typeList,
                        onChanged: (dynamic value) async {
                          _controller.saveLeave.LeaveType = value.Id;
                          await _controller.leavesRequest();
                          changeBannersValue(value);
                        },
                        validator: (value) {
                          if (value == null &&
                              (_controller.saveLeave.LeaveType ?? '') == '') {
                            return 'Leave Type'.tr + 'Is Required'.tr;
                          }
                          return null;
                        }),
                    CommonTextField(
                      isMandatory: true,
                      value: _controller.saveLeave.Comments ?? '',
                      label: 'Remarks:',
                      onChanged: (value) {
                        _controller.saveLeave.Comments = value;
                      },
                      validator: (value) {
                        if (value == null || value == '') {
                          return 'Remark'.tr + 'Is Required'.tr;
                        }
                        return null;
                      },
                    ),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }

  changeBannersValue(dynamic leaveType) {
    _controller.selectedLeaveType.value = leaveType.Name;
    _controller.selectedLeaveBalance.value = 0;
    var balance = _controller.leaveBalanceList
        .firstWhereOrNull((p0) => p0.ID == leaveType.Id);
    if (balance != null) {
      _controller.selectedLeaveBalance.value = balance.Value.toDouble();
    }
    _controller.selectedLeaveBalance.refresh();
  }
}

class TopBannerCardForLeave extends StatelessWidget {
  const TopBannerCardForLeave({
    super.key,
    required this.label,
    required this.value,
    required this.backgroundColor,
    this.height = 80,
  });
  final String label;
  final String? value;
  final Color backgroundColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: const EdgeInsets.all(5),
      child: Material(
        elevation: 10,
        shape: stCardShape,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                border: Border(
                    bottom: BorderSide(color: backgroundColor, width: 3)),
                color: Colors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      value ?? '',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                      textAlign: TextAlign.justify,
                    ),
                    const Icon(
                      FontAwesome.calendar_check,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LeaveHistory extends StatefulWidget {
  const LeaveHistory({super.key});

  @override
  State<LeaveHistory> createState() => _LeaveHistoryState();
}

class _LeaveHistoryState extends State<LeaveHistory> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return CollapsibleCard(
          visible: !IsNullOrEmpty(KBasicInfoId.value),
          textStyle: stCCNonExpandedHeaderTextStyle,
          header: 'History',
          initiallyExpanded: false,
          onExpansionChanged: (p0) async {
            if (p0) {
              await _controller.getLeavesHistory();
            }
          },
          child: _controller.leaveHistoryList.isEmpty
              ? const Center(child: Text('No Records Found'))
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: _controller.leaveHistoryList.length,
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
                      var item = _controller.leaveHistoryList[index];
                      item.StatusName = item.ApprovalStatus == null
                          ? 'Cancelled'
                          : item.ApprovalStatus == true
                              ? 'Approved'
                              : 'Rejected';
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
                                        color:
                                            GetStatusColor(item.StatusName))),
                              ),
                            ],
                          ),
                          Visibility(
                            visible: !IsNullOrEmpty(item.Comments),
                            child: IconWithText(
                              item.Comments,
                              icon: FontAwesome.comment_dots,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
        );
      },
    );
  }
}

class LeaveBalance extends StatelessWidget {
  const LeaveBalance({super.key});

  @override
  Widget build(BuildContext context) {
    if (_controller.saveLeave.EmployeeId.isEmpty) {
    return const SizedBox.shrink();
  }
    return Obx(() {
      if (_controller.leaveBalanceList.isEmpty) {
        return const SizedBox.shrink();
      } else {
        int totallength = (_controller.leaveBalanceList.length + 1) ~/ 2;
        return CollapsibleCard(
          textStyle: stCCNonExpandedHeaderTextStyle,
          header: 'Leave Balance',
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: totallength,
              itemBuilder: (BuildContext context, int index) {
                final firstIndex = index * 2;
                final secondIndex = firstIndex + 1;
                final element = _controller.leaveBalanceList[firstIndex];
                int length = _controller.leaveBalanceList.length;
                if (secondIndex < length) {
                  final element2 = _controller.leaveBalanceList[secondIndex];
                  return Row(
                    children: [
                      Flexible(
                        child: TopBannerCard(
                            label: element.Name.string,
                            value: element.Value.value,
                            backgroundColor: element.Value.toInt() == 0
                                ? Colors.red
                                : Colors.blue),
                      ),
                      Flexible(
                        child: TopBannerCard(
                            label: element2.Name.string,
                            value: element2.Value.value,
                            backgroundColor: element2.Value.toInt() == 0
                                ? Colors.red
                                : Colors.blue),
                      ),
                    ],
                  );
                } else {
                  // If there's only one item left, display it without a pair.
                  return TopBannerCard(
                      label: element.Name.string,
                      value: element.Value.value,
                      backgroundColor: element.Value.toInt() == 0
                          ? Colors.red
                          : Colors.blue);
                }
              },
            ),
          ),
        );
      }
    });
  }
}

class SelectedLeaveBalance extends StatelessWidget {
  const SelectedLeaveBalance(
      {super.key, required this.leaveType, required this.leaveBalance});
  final String leaveType;
  final double? leaveBalance;

  @override
  Widget build(BuildContext context) {
    if (leaveType.hasValue) {
      // key: ObjectKey('$leaveType$leaveBalance'),
      return Container(
        margin: const EdgeInsets.all(5),
        child: Container(
          width: double.maxFinite,
          // margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0.00, 1), //(x,y)
                  blurRadius: 5,
                ),
              ],
              // borderRadius: BorderRadius .circular(5),
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Colors.white,
                    Colors.white,
                    Colors.blue.shade400,
                  ])),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  leaveType.string,
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                '$leaveBalance'
                ' ${(leaveBalance ?? 0.00) < 2 ? 'Day' : 'Days'}',
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
