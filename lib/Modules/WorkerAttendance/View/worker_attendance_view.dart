import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/WorkerAttendance/Controller/worker_attendance_controller.dart';
import 'package:octabees/all_models.dart';
import '../../Others/common_widgets.dart';
import '../../Others/style.dart';

final ScrollController _singleChildScrollController = ScrollController();
late WorkerAttendanceController _controller;

class WorkerAttendanceView extends StatefulWidget {
  const WorkerAttendanceView({super.key});

  @override
  State<WorkerAttendanceView> createState() => _WorkerAttendanceViewState();
}

class _WorkerAttendanceViewState extends State<WorkerAttendanceView> {
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    _controller = Get.put(WorkerAttendanceController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Worker Attendance'),
        body: Obx(
          () {
            return _controller.showLoading.value
                ? const Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    controller: _singleChildScrollController,
                    physics: const BouncingScrollPhysics(),
                    child: FormBuilder(
                      key: _controller.jobFormKey,
                      child: Card(
                        shape: stCardShape,
                        margin: const EdgeInsets.all(15.0),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonTextField(
                                value: _controller.workerProjects?.CustomerName,
                                label: 'Project',
                                icons: const Icon(Icons.search),
                                onTap: () {
                                  _controller.showProjectPopup();
                                },
                                onChanged: (value) => {
                                  _controller.getWorkerDataListForMobileApp(
                                      _controller.workerProjects!.OrderId)
                                },
                              ),
                              CommonDateTimePicker(
                                time: false,
                                isEnable: hasRole('Administrator'),
                                label: 'Attendance Date',
                                firstDate: DateTime.now()
                                    .subtract(const Duration(days: 30)),
                                lastDate: DateTime.now(),
                                value: _controller.attendanceDate,
                                onChanged: (DateTime? value) => {
                                  if (value != null)
                                    {
                                      _controller.attendanceDate = value,
                                      _controller.getWorkerDataListForMobileApp(
                                          _controller.workerProjects!.OrderId)
                                    }
                                },
                              ),
                              CommonTimePicker(
                                label: 'Attendance Time',
                                value: _controller.attendanceTime,
                                onChanged: (DateTime? value) => {
                                  if (value != null)
                                    {
                                      _controller.attendanceTime = value,
                                      _controller.getWorkerDataListForMobileApp(
                                          _controller.workerProjects!.OrderId)
                                    }
                                },
                              ),
                              Visibility(
                                visible: _controller
                                    .unChangedWorkerDataForAppList.isNotEmpty,
                                child: CardWiseStructure(
                                  children: [
                                    const GroupLabel(
                                        labelName: 'Worker Attendace Details'),
                                    // Tabs for Present / Absent
                                    DefaultTabController(
                                      length: 3,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TabBar(
                                            isScrollable: true,
                                            labelColor: Colors.black,
                                            unselectedLabelColor: Colors.grey,
                                            indicatorColor: Colors.blue,
                                            onTap: (index) =>
                                                _controller.onTabChanged(index),
                                            tabs: const [
                                              Tab(text: 'Yet To Check In'),
                                              Tab(text: 'Checked In'),
                                              Tab(text: 'Checked Out'),
                                            ],
                                          ),
                                          const SizedBox(
                                            height:
                                                400, // Adjust height as needed
                                            child: TabBarView(
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              children: [
                                                // Tab 1 - Present
                                                WorkerListing('YetToCheckIn'),
                                                WorkerListing('CheckedIn'),
                                                WorkerListing('CheckedOut'),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}

Widget widgetProfileImage(WorkerDataForApp workerDataForAppList) {
  return Stack(
    alignment: Alignment.center,
    children: [
      // Outer Circle with border
      CircleAvatar(
        radius: 20.0, // Size of the outer circle
        backgroundColor:
            Colors.transparent, // Background color when image is not available
        child: CachedNetworkImage(
          fit: BoxFit.scaleDown,
          height: 150,
          imageUrl: IsNullOrEmpty(workerDataForAppList.Image ?? '')
              ? workerDataForAppList.Gender == 'Male'
                  ? '$KURL/Content/Images/Icons/Profile.png'
                  : '$KURL/Content/Images/Icons/Profile.png'
              : '$KURL/CUD/$KTenantId/Images/${workerDataForAppList.Image}',
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              const Center(
                  child: CupertinoActivityIndicator.partiallyRevealed(
            color: Colors.white,
          )),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
      // Optional: Icon or Badge (like online/offline indicator)
      Positioned(
        bottom: 0,
        right: 0,
        child: Container(
          width: 15,
          height: 15,
          decoration: BoxDecoration(
            color: workerDataForAppList.IsPresent ?? false
                ? Colors.green
                : Colors.red, // WhatsApp online indicator color
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white, // Border for better visibility
              width: 2,
            ),
          ),
        ),
      ),
    ],
  );
}

class PunchInPunchOutButtons extends StatelessWidget {
  final String flag;
  const PunchInPunchOutButtons(this.flag, {super.key});

  @override
  Widget build(BuildContext context) {
    if (flag == 'YetToCheckIn') {
      return SizedBox(
        height: 60,
        child: GestureDetector(
          onTap: () => {_controller.saveWorkerAttendanceDateForMobileApp(flag)},
          child: Card(
            margin: const EdgeInsets.all(8),
            elevation: 5,
            color: Colors.blue,
            shape: stCardShapeMini,
            child: Container(
              alignment: Alignment.center,
              child: IconWithText(
                'Check In'.tr,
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
    } else if (flag == 'CheckedIn') {
      return SizedBox(
        height: 60,
        child: GestureDetector(
          onTap: () async {
            showAlertDialog('Day End', 'Are you sure you want to Check Out?',
                confirmText: 'Yes',
                confirmColor: Colors.green,
                cancelText: 'No',
                cancelColor: Colors.redAccent, onConfirm: () async {
              Get.back();
              await _controller.saveWorkerAttendanceDateForMobileApp(flag);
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
                'Check Out'.tr,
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
}

class WorkerListing extends StatefulWidget {
  final String flag;

  const WorkerListing(
    this.flag, {
    super.key,
  });

  @override
  State<WorkerListing> createState() => _WorkerListingState();
}

class _WorkerListingState extends State<WorkerListing> {
  // Track if "Select All" is checked
  bool isSelectAllChecked = false;

  // Method to toggle "Select All" checkbox
  void toggleSelectAll(bool? value) {
    setState(() {
      isSelectAllChecked = value ?? false;
      // Update the state for all checkboxes based on "Select All"
      for (int i = 0; i < _controller.workerDataForAppList.length; i++) {
        _controller.workerDataForAppList[i].IsSelected = isSelectAllChecked;
      }
    });
  }

  // Method to check if all checkboxes are selected
  // Check if all checkboxes are selected
  bool get areAllChecked =>
      _controller.workerDataForAppList.every((doc) => doc.IsSelected ?? false);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return _controller.showLoading.value
            ? Container()
            : Container(
                child: _controller.workerDataForAppList.isNotEmpty
                    ? _controller.workerDataForAppList.isNotEmpty
                        ? SingleChildScrollView(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            physics: const BouncingScrollPhysics(),
                            controller: _singleChildScrollController,
                            child: Column(
                              children: [
                                Visibility(
                                  visible: widget.flag != 'CheckedOut',
                                  child: CheckboxListTile(
                                    title: const Text('Select All'),
                                    value: isSelectAllChecked,
                                    onChanged: toggleSelectAll,
                                    controlAffinity:
                                        ListTileControlAffinity.trailing,
                                  ),
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:
                                      _controller.workerDataForAppList.length,
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return GestureDetector(
                                      onTap: () async {
                                        if (widget.flag == 'CheckedIn' ||
                                            widget.flag == 'CheckedOut') {
                                          await showCheckInCheckoutUpdatePopup(
                                              widget.flag,
                                              _controller
                                                  .workerDataForAppList[index]);
                                        }
                                      },
                                      child: ListTile(
                                        title: Text(
                                            '${_controller.workerDataForAppList[index].FullName}${_controller.workerDataForAppList[index].WorkerNumber != null ? '(${_controller.workerDataForAppList[index].WorkerNumber})' : ''}'),
                                        subtitle: widget.flag == 'CheckedIn'
                                            ? _controller
                                                        .workerDataForAppList[
                                                            index]
                                                        .PunchInTime !=
                                                    null
                                                ? Text(
                                                    '${_controller.workerDataForAppList[index].Designation != null ? '${_controller.workerDataForAppList[index].Designation}\n' : ''}${DateFormat('HH:mm').format(_controller.workerDataForAppList[index].PunchInTime!)}')
                                                : null
                                            : widget.flag == 'CheckedOut'
                                                ? _controller
                                                                .workerDataForAppList[
                                                                    index]
                                                                .PunchInTime !=
                                                            null &&
                                                        _controller
                                                                .workerDataForAppList[
                                                                    index]
                                                                .PunchOutTime !=
                                                            null
                                                    ? Text(
                                                        '${_controller.workerDataForAppList[index].Designation != null ? '${_controller.workerDataForAppList[index].Designation}\n' : ''}${DateFormat('HH:mm').format(_controller.workerDataForAppList[index].PunchInTime!)} - ${DateFormat('HH:mm').format(_controller.workerDataForAppList[index].PunchOutTime!)}')
                                                    : null
                                                : Visibility(
                                                    visible: _controller
                                                            .workerDataForAppList[
                                                                index]
                                                            .Designation !=
                                                        null,
                                                    child: Text(_controller
                                                            .workerDataForAppList[
                                                                index]
                                                            .Designation ??
                                                        ''),
                                                  ),
                                        trailing: Visibility(
                                          visible: widget.flag != 'CheckedOut',
                                          child: Checkbox(
                                            value: _controller
                                                    .workerDataForAppList[index]
                                                    .IsSelected ??
                                                false,
                                            onChanged: (bool? value) {
                                              setState(() {
                                                _controller
                                                        .workerDataForAppList[index]
                                                        .IsSelected =
                                                    value ??
                                                        false; // Update the state for this specific checkbox
                                              });
                                            },
                                          ),
                                        ),
                                        leading: widgetProfileImage(_controller
                                            .workerDataForAppList[index]),
                                      ),
                                    );
                                  },
                                ),
                                PunchInPunchOutButtons(widget.flag),
                              ],
                            ),
                          )
                        : Center(
                            child: Text('No Records Found'.tr),
                          )
                    : Center(
                        child: Text('No Records Found'.tr),
                      ));
      },
    );
  }
}

showCheckInCheckoutUpdatePopup(String flag, WorkerDataForApp item) async {
  _controller.workerAttendance.Id = item.WorkerAttendanceId;
  _controller.workerAttendance.WorkerId = item.WorkerId;
  _controller.workerAttendance.CheckIn = item.PunchInTime;
  _controller.workerAttendance.CheckOut = item.PunchOutTime;
  return await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
              'Update ${flag == 'CheckedIn' ? 'Check In' : 'Check Out'} Time'),
          content: SizedBox(
            height: flag == 'CheckedIn'
                ? 285
                : hasRole('Administrator')
                    ? 360
                    : 360,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTextField(
                    label: 'Worker Name',
                    isEnable: false,
                    value: item.FullName),
                CommonDateTimePicker(
                  label: 'Date',
                  isEnable: false,
                  time: false,
                  value: _controller.attendanceDate,
                  onChanged: (date) => null,
                ),
                CommonTimePicker(
                  label: 'Check In Time',
                  value: item.PunchInTime,
                  onChanged: (DateTime? value) => {
                    if (value != null)
                      {_controller.workerAttendance.CheckIn = value}
                  },
                ),
                Visibility(
                    visible: flag == 'CheckedOut',
                    child: CommonTimePicker(
                      label: 'Check Out Time',
                      value: item.PunchOutTime,
                      onChanged: (DateTime? value) => {
                        if (value != null)
                          {
                            _controller.workerAttendance.CheckOut = value,
                          }
                      },
                    )),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          var isSuccess = await _controller
                              .editWorkerAttendanceDateForMobileApp();
                          if (isSuccess) {
                            Get.back();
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
