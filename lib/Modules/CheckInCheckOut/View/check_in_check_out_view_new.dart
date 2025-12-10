import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/CheckInCheckOut/Controller/check_in_check_out_new_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';
import 'package:timeline_tile/timeline_tile.dart';

late CheckInCheckOutNewController _controller;

class CheckInCheckOutViewNew extends StatefulWidget {
  const CheckInCheckOutViewNew({super.key});

  @override
  State<CheckInCheckOutViewNew> createState() => _CheckInCheckOutViewNewState();
}

class _CheckInCheckOutViewNewState extends State<CheckInCheckOutViewNew> {
  @override
  void initState() {
    _controller = Get.put(CheckInCheckOutNewController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('CheckInCheckOut'.tr, actions: [
          if (kDebugMode)
            IconButton(
                onPressed: () {
                  _controller.stopTracking();
                },
                icon: const Icon(Icons.cancel_presentation))
        ]),
        bottomNavigationBar: const CheckInCheckOutButtons(),
        floatingActionButton: getBreakButton(),
        body: Obx(() {
          return Column(
            children: [
              const DateWidget(),
              if (_controller.timeSheet.value.CheckIn == null)
                Flexible(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (_controller.showNOButton.isTrue)
                        const Text(
                          'Contact with administrator. \n If day start button isn\'t Visible.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        )
                      else
                        const Text(
                          'Day has not yet begun;\n kindly begin the day.',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                    ],
                  ),
                ),
              if (_controller.timeSheet.value.CheckIn != null)
                const Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: TimeLineWidget(),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  //FAB
  getBreakButton() {
    return Obx(() {
      if (_controller.timeSheet.value.CheckIn != null &&
          _controller.timeSheet.value.CheckOut == null &&
          _controller.currentBreakId.value == '') {
        return FloatingActionButton.extended(
          backgroundColor: Colors.orange,
          onPressed: () async {
            await _controller.addBreak();
          },
          label: const Text(
            'Start Break',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          icon: const Icon(FontAwesome.stopwatch_solid),
        );
      } else if (_controller.currentBreakId.value != '') {
        return FloatingActionButton.extended(
          backgroundColor: Colors.redAccent,
          onPressed: () async {
            await _controller.addBreak();
          },
          label: const Text(
            'End Break',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          icon: const Icon(FontAwesome.stopwatch_solid),
        );
      } else {
        return const SizedBox.shrink();
      }
    });
  }
}

class DateWidget extends StatelessWidget {
  const DateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 10),
      elevation: 20,
      // shape: stCardShapeMini,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8.0),
        child: Text(
          _controller.formattedDate,
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 25.0,
          ),
        ),
      ),
    );
  }
}

class CheckInCheckOutButtons extends StatelessWidget {
  const CheckInCheckOutButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.showNOButton.isTrue) {
        return const SizedBox.shrink();
      } else if (_controller.currentBreakId.isNotEmpty) {
        return const OnBreakWidget();
      } else {
        bool showCheckin = _controller.timeSheet.value.CheckIn == null;
        bool showCheckOut = _controller.showCheckOut.value &&
            _controller.timeSheet.value.CheckIn != null;
        bool anohterShiftCheckin =
            _controller.timeSheet.value.CheckOut != null &&
                _controller.timeSheet.value.CheckIn != null &&
                _controller.userShiftList.isNotEmpty &&
                _controller.userShiftList.length > 1;

        if (showCheckin || anohterShiftCheckin) {
          return SizedBox(
            height: 60,
            child: GestureDetector(
              onTap: () async => checkShiftAndStartDay(),
              child: Card(
                margin: const EdgeInsets.all(8),
                elevation: 5,
                color: Colors.blue,
                shape: stCardShapeMini,
                child: Container(
                  alignment: Alignment.center,
                  child: IconWithText(
                    'DayStart'.tr,
                    icon: FontAwesome.location_dot_solid,
                    iconSize: 18,
                    iconColor: Colors.white,
                    padding: const EdgeInsets.all(10),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
            ),
          );
        } else if (showCheckOut) {
          return SizedBox(
            height: 60,
            child: GestureDetector(
              onTap: () async {
                showAlertDialog('Day End', 'Are you sure you want to End Day?',
                    confirmText: 'Yes',
                    confirmColor: Colors.green,
                    cancelText: 'No',
                    cancelColor: Colors.redAccent, onConfirm: () async {
                  Get.back();
                  await showCheckInCheckoutRemarkPopup(false, '');
                  //await _controller.endTheDay();
                });
              },
              child: Card(
                margin: const EdgeInsets.all(8),
                elevation: 5,
                color: Colors.red,
                shape: stCardShapeMini,
                child: Container(
                  alignment: Alignment.center,
                  child: IconWithText(
                    'DayEnd'.tr,
                    icon: FontAwesome.location_dot_solid,
                    iconSize: 18,
                    iconColor: Colors.white,
                    padding: const EdgeInsets.all(10),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      }
    });
  }
}

class TimeLineWidget extends StatelessWidget {
  const TimeLineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 65),
        child: ListView.builder(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: _controller.taskList.length,
          itemBuilder: (BuildContext context, int index) {
            TaskListModel item = _controller.taskList[index];
            var icon = Icons.history;
            var iconColor = Colors.black;
            String checkDate = '';
            if (item.CheckIn != null && item.IsCheckIn == true) {
              checkDate = DateFormat('HH:mm').format(item.CheckIn!);
              icon = FontAwesome.arrow_right_to_bracket_solid;
              iconColor = Colors.green;
            } else if (item.CheckOut != null) {
              icon = FontAwesome.arrow_right_from_bracket_solid;
              iconColor = Colors.red;
              checkDate = DateFormat('HH:mm').format(item.CheckOut!);
            }
            if ((item.IsActivity ?? false) == false) {
              iconColor = Colors.blue;
            }
            bool isLast = _controller.taskList.length == index + 1;

            if (item.IsABreak == true) {
              icon = FontAwesome.circle_pause;
              iconColor = Colors.orange;
            }
            bool addTaskCondition = (item.CheckIn == null &&
                item.CheckOut == null &&
                _controller.showCheckOut.value &&
                _controller.currentBreakId.isNotEmpty &&
                item.IsABreak != true);
            if (addTaskCondition) {
              return const SizedBox.shrink();
            }
            return TimelineTile(
              indicatorStyle: IndicatorStyle(
                width: 55,
                height:
                    (item.CheckIn != null || item.CheckOut != null) ? 70 : 50,
                indicator: Card(
                  elevation: 5,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          icon,
                          color: iconColor,
                          size: 20,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          checkDate,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            color: Colors.black,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              beforeLineStyle:
                  const LineStyle(thickness: 5, color: Colors.grey),
              isLast: isLast,
              isFirst: index == 0,
              lineXY: 0.19,
              alignment: TimelineAlign.start,
              endChild: ActivityItem(
                item: item,
                index: index,
              ),
            );
          },
        ),
      );
    });
  }
}

class OnBreakWidget extends StatelessWidget {
  const OnBreakWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(10, 0, 10, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DottedLine(
            direction: Axis.horizontal,
            lineLength: 50,
            lineThickness: 2.0,
            dashLength: 6.0,
            dashColor: Colors.black,
            dashRadius: 0.0,
            dashGapLength: 6.0,
            dashGapColor: Colors.transparent,
          ),
          SizedBox(
              width:
                  10), // Adjust the space between the left dotted line and text
          Text(
            'On Break',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(
              width:
                  10), // Adjust the space between the text and right dotted line
          DottedLine(
            direction: Axis.horizontal,
            lineLength: 50,
            lineThickness: 2.0,
            dashLength: 6.0,
            dashColor: Colors.black,
            dashRadius: 0.0,
            dashGapLength: 6.0,
            dashGapColor: Colors.transparent,
          ),
        ],
      ),
    );
  }
}

class ActivityItem extends StatelessWidget {
  const ActivityItem({super.key, required this.item, required this.index});
  final TaskListModel item;
  final int index;
  @override
  Widget build(BuildContext context) {
    String taskDiff = '';
    taskDiff = formatDuration(item.Differece, showSeconds: false);

    String diffTime = '';
    if (item.IsABreak == true) {
      if (item.EndDate != null) {
        Duration timeDifference = item.EndDate!.difference(item.StartDate!);
        diffTime = formatDuration(timeDifference, showSeconds: false);
      }
    }

    double bottomPadding =
        (item.IsCheckIn == true && item.IsActivity == true) ? 0 : 15;

    if (item.IsABreak == true ||
        (item.CheckIn == null && item.CheckOut == null)) {
      bottomPadding = 5;
    }
    bool addTaskCondition = (item.CheckIn == null &&
        item.CheckOut == null &&
        _controller.showCheckOut.value &&
        _controller.currentBreakId.isEmpty &&
        item.IsABreak != true);
    bool dayEndCondition = item.CheckOut != null &&
        item.IsCheckIn == false &&
        item.IsGeoLocationAvailable == false;
    bool dayStartCondition = item.CheckIn != null && item.IsCheckIn == true;
    bool completeTaskCondition = item.CheckIn != null &&
        (item.IsActivity ?? false) == true &&
        (item.CheckOut == null) &&
        _controller.currentBreakId.isEmpty &&
        _controller.timeSheet.value.CheckOut == null;
    bool createCustomerOrder =
        checkRightWithVisibility(kOrderType, 'CUSTNEW_BASIC_INFO', 'ADD') &&
            _controller.currentBreakId.isEmpty &&
            (item.CheckIn != null &&
                (item.IsActivity ?? false) == true &&
                item.IsCheckIn == false &&
                (item.CheckOut != null) &&
                _controller.timeSheet.value.CheckOut == null) &&
            item.OrderType == 'Customer';
    bool isBreakOn = (_controller.taskList.length == index + 1) &&
        _controller.currentBreakId.isNotEmpty &&
        item.CheckIn != null;
    return GestureDetector(
      onTap: () async {
        if (item.IsActivity == true && item.IsABreak != true) {
          await Get.toNamed(Routes.VIEW_JOB, arguments: {'Id': item.Id});
          await _controller.getTimeSheetData();
        }
      },
      child: Card(
        elevation: 5,
        margin: EdgeInsets.fromLTRB(2, index == 0 ? 15 : 5, 10, bottomPadding),
        shape: stCardShapeMini,
        child: Column(
          children: [
            //Activity start button
            if (addTaskCondition) const AddTaskButton(),
            if (dayStartCondition)
              StartNEndWidget(item: item, isDayStart: true, taskDiff: taskDiff),
            if (dayEndCondition)
              StartNEndWidget(
                  item: item, isDayStart: false, taskDiff: taskDiff),
            //End Activity Button
            if (completeTaskCondition && !isBreakOn)
              CompleteTaskButton(item: item),
            if (createCustomerOrder && item.IsABreak.isFalse)
              CreateCOButton(item: item),
            if (item.IsABreak.isTrue)
              BreakWidget(item: item, diffTime: diffTime),
          ],
        ),
      ),
    );
  }
}

class BreakWidget extends StatelessWidget {
  const BreakWidget({
    super.key,
    required this.item,
    required this.diffTime,
  });

  final TaskListModel item;
  final String diffTime;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text(
                'Break: ',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              Text(
                '${GetDateInFormat(item.StartDate, showOnlyTime: true)} - ${item.EndDate == null ? "Running" : GetDateInFormat(item.EndDate, showOnlyTime: true)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          if (diffTime.hasValue)
            Row(
              children: [
                const Text(
                  'Total :',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  '$diffTime H',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            )
        ],
      ),
    );
  }
}

class CreateCOButton extends StatelessWidget {
  const CreateCOButton({
    super.key,
    required this.item,
  });

  final TaskListModel item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var map = {
          'TaskId': item.Id,
          'TaskEntityId': item.ReferenceId,
          'OrderType': 'CustomerOrderNew',
          'ConvertFromOrderType': 'Task',
        };
        await Get.toNamed(Routes.EditOrder, arguments: map);
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
        width: double.maxFinite,
        alignment: Alignment.center,
        child: const IconWithText(
          'Customer Order',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          icon: Icons.add,
          iconSize: 18,
          iconColor: Colors.black,
          padding: EdgeInsets.all(15),
        ),
      ),
    );
  }
}

class CompleteTaskButton extends StatelessWidget {
  const CompleteTaskButton({
    super.key,
    required this.item,
  });

  final TaskListModel item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (_controller.hideShowTaskComplete.isFalse) {
          showAlertDialog(
              'Complete Task', 'Are you sure you want to Complete Task?',
              confirmText: 'Yes',
              cancelText: 'No',
              confirmColor: Colors.green,
              cancelColor: Colors.red, onConfirm: () async {
            Get.back();
            await _controller.completeTask(item.Id!);
          });
        } else {
          if ((item.JobSurveyCount ?? 0) > 0) {
            if ((item.FeedBackCount ?? 0) > 0) {
              showAlertDialog(
                  'Complete Task', 'Are you sure you want to Complete Task?',
                  confirmText: 'Yes',
                  cancelText: 'No',
                  confirmColor: Colors.green,
                  cancelColor: Colors.red, onConfirm: () async {
                Get.back();
                await _controller.completeTask(item.Id!);
              });
            } else {
              return showToastMessage('Please fill the form first', Type: 4);
            }
          } else {
            showAlertDialog(
                'Complete Task', 'Are you sure you want to Complete Task?',
                confirmText: 'Yes',
                cancelText: 'No',
                confirmColor: Colors.green,
                cancelColor: Colors.red, onConfirm: () async {
              Get.back();
              await _controller.completeTask(item.Id!);
            });
          }
        }
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
        width: double.maxFinite,
        alignment: Alignment.center,
        child: const IconWithText(
          'Complete Task',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          icon: FontAwesome.location_dot_solid,
          iconColor: Colors.white,
          padding: EdgeInsets.all(15),
        ),
      ),
    );
  }
}

class StartNEndWidget extends StatelessWidget {
  const StartNEndWidget({
    super.key,
    required this.item,
    required this.isDayStart,
    this.taskDiff,
  });

  final TaskListModel item;
  final bool isDayStart;
  final String? taskDiff;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!(item.IsActivity ?? false))
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (isDayStart)
                  const Padding(
                    padding: stPaddingBottom10,
                    child: Text(
                      'Day Start',
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                if (!isDayStart)
                  const Padding(
                    padding: stPaddingBottom10,
                    child: Text(
                      'Day End',
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          TaskDetails(item: item),
          if (isDayStart)
            CommonAddressWidget(
              fullAddress: item.CheckInLocation.isEmpty
                  ? 'Not Available'
                  : item.CheckInLocation!,
            ),
          if (!isDayStart)
            CommonAddressWidget(
              fullAddress: item.CheckOutLocation.isEmpty
                  ? 'Not Available'
                  : item.CheckOutLocation!,
            ),
          if ((item.IsActivity ?? false) && !isDayStart)
            OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              children: [
                IconWithText(
                  item.TaskDescription ?? '',
                  icon: FontAwesome.comment_dots,
                  maxLine: 2,
                  showOverflow: true,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(color: Colors.grey),
                  padding: const EdgeInsets.only(top: 5, bottom: 5),
                ),
                IconWithText(
                  taskDiff,
                  icon: Icons.timer,
                  padding: const EdgeInsets.only(top: 5, bottom: 5),
                )
              ],
            ),
        ],
      ),
    );
  }
}

class TaskDetails extends StatelessWidget {
  const TaskDetails({
    super.key,
    required this.item,
  });

  final TaskListModel item;

  @override
  Widget build(BuildContext context) {
    if ((item.IsActivity ?? false)) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: IconWithText(
              item.EntityName,
              icon: FontAwesome.user_large_solid,
            ),
          ),
          Padding(
            padding: stPaddingBottom10,
            child: Text(
              item.TaskCategory ?? '',
              style: const TextStyle(
                color: Colors.green,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}

class AddTaskButton extends StatelessWidget {
  const AddTaskButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await _controller.addQuickTask();
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        width: double.maxFinite,
        alignment: Alignment.center,
        child: const IconWithText(
          'Add Task',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          icon: FontAwesome.list_check_solid,
          iconColor: Colors.white,
          iconSize: 18,
          padding: EdgeInsets.all(15),
        ),
      ),
    );
  }
}

askAlwaysAccess({required Function() onPressed}) {
  var text = RichText(
    text: const TextSpan(
      // Note: Styles for TextSpans must be explicitly defined.
      // Child text spans will inherit styles from parent
      style: TextStyle(
        fontSize: 14.0,
        color: Colors.black,
      ),
      children: <TextSpan>[
        TextSpan(
            text: 'To make the app work correctly, set location accuracy to '),
        TextSpan(
          text: '"Precise"',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        TextSpan(text: ' and '),
        TextSpan(
          text: ' "Allow all the time"',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        TextSpan(text: '.'),
      ],
    ),
  );

  return showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Acknowledgement'),
        content: text,
        actions: [
          TextButton(
              onPressed: () async {
                Get.back();
                var conti = await _controller.requestAlwaysTrackPermissions();
                if (conti) {
                  onPressed();
                } else {
                  askAlwaysAccess(onPressed: onPressed);
                }
              },
              child: const Text('OK'))
        ],
      );
    },
  );
}

showCheckInCheckoutRemarkPopup(bool isCheckIn, String? shiftId) async {
  return await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('${isCheckIn ? 'Check In ' : 'Check Out '}Remarks'),
          content: SizedBox(
            height: 180,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTextField(
                  value: _controller.checkInCheckOutRemarks.value,
                  maxLine: 3,
                  label: 'Remarks (if any)'.tr,
                  onChanged: (String value) {
                    _controller.checkInCheckOutRemarks.value = value;
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          Get.back();
                          if (isCheckIn) {
                            await _controller.startTheDay(shiftId);
                          } else {
                            await _controller.endTheDay();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                        child: const Text('Save'),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                        child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text('Cancel',
                          style: TextStyle(color: Colors.black)),
                    ))
                  ],
                )
              ],
            ),
          ),
        );
      });
}

checkDayStart(String? shiftId) async {
  if (_controller.isUserTrackingEnable &&
      _controller.isTrackingEnableForTheUser) {
    await askAlwaysAccess(
        onPressed: () async => {
              await showCheckInCheckoutRemarkPopup(true, shiftId)
            }); //await _controller.startTheDay(shiftId));
  } else {
    await showCheckInCheckoutRemarkPopup(true, shiftId);
    //await _controller.startTheDay(shiftId);
  }
}

checkShiftAndStartDay() async {
/*check if user has shifts more than 1 if yes the show popup else autoassign the shift else no shift*/
  if (_controller.userShiftList.length > 1) {
    await showShiftPopUp();
  } else if (_controller.userShiftList.length == 1) {
    await checkDayStart(_controller.userShiftList.first.Id);
  } else {
    await checkDayStart(null);
  }
}

showShiftPopUp() {
  Rx<UserShiftViewModel> selectedShift = UserShiftViewModel().obs;

  Get.bottomSheet(
    Obx(
      () {
        bool stateValid = false;
        final formKey = GlobalKey<FormBuilderState>();
        return SizedBox(
          height: Get.height / 2.5,
          child: Card(
            elevation: 5,
            margin: const EdgeInsets.all(10),
            child: Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CommonDropDown(
                          autovalidateMode: AutovalidateMode.always,
                          label: 'Shifts',
                          dropDownElements: _controller.userShiftList,
                          onChanged: (UserShiftViewModel selectdValue) {
                            selectedShift.value = selectdValue;
                          },
                          value: selectedShift.value.Id,
                          isMandatory: true,
                          validator: (value) {
                            stateValid = true;
                            if (selectedShift.value.Id.isEmpty) {
                              stateValid = false;
                              return 'Shift is required to start a day';
                            }
                            var shift = _controller.allTimeSheetList
                                .firstWhereOrNull((element) =>
                                    element.ShiftId == selectedShift.value.Id);
                            if (shift != null) {
                              stateValid = false;
                              return 'Shift attended from ${GetDateInFormat(shift.CheckIn, showOnlyTime: true)} to ${GetDateInFormat(shift.CheckOut, showOnlyTime: true)}';
                            }
                            return null;
                          },
                        ),
                      ),
                      if (selectedShift.value.Id.hasValue)
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconWithText(
                                'Shift # : ',
                                boldText: selectedShift.value.ShiftCode.value,
                                showBoldAfterText: true,
                              ),
                              IconWithText(
                                'Shift Name : ',
                                boldText: selectedShift.value.ShiftName.value,
                                showBoldAfterText: true,
                              ),
                            ],
                          ),
                        ),
                      if (selectedShift.value.Id.hasValue)
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconWithText(
                                'Start Time : ',
                                boldText: selectedShift.value.StartTime.value,
                                showBoldAfterText: true,
                              ),
                              IconWithText(
                                'End Time : ',
                                boldText: selectedShift.value.EndTime.value,
                                showBoldAfterText: true,
                              ),
                            ],
                          ),
                        ),
                      if (selectedShift.value.Id.hasValue)
                        GestureDetector(
                          onTap: () async {
                            if (selectedShift.value.Id.isNotEmpty &&
                                stateValid) {
                              if (Get.isBottomSheetOpen ?? false) {
                                Get.back();
                              }
                              await checkDayStart(selectedShift.value.Id);
                            } else {
                              showToastMessage('Please select another Shift');
                            }
                          },
                          child: Card(
                            margin: const EdgeInsets.all(8),
                            elevation: 5,
                            color: Colors.blue,
                            shape: stCardShapeMini,
                            child: Container(
                              alignment: Alignment.center,
                              child: IconWithText(
                                'DayStart'.tr,
                                icon: FontAwesome.location_dot_solid,
                                iconSize: 18,
                                iconColor: Colors.white,
                                padding: const EdgeInsets.all(10),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
    // isScrollControlled: true,
    isDismissible: true,
    ignoreSafeArea: false,
    enableDrag: true,
  );
}
