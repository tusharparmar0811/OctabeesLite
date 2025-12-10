import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/Controller/call_log_controller.dart';
import 'package:octabees/Modules/Lead/Controller/view_lead_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../Others/app_constants.dart';

late CallLogController _controller;
late LeadViewController leadController;
final _formKey = GlobalKey<FormBuilderState>();

class CallLogView extends StatefulWidget {
  const CallLogView({super.key});

  @override
  State<CallLogView> createState() => _CallLogViewState();
}

class _CallLogViewState extends State<CallLogView> {
  @override
  void initState() {
    _controller = Get.put(CallLogController());
    leadController = Get.put(LeadViewController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: Container(
          margin: const EdgeInsets.only(bottom: 5, top: 5),
          height: 40,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 10, right: 10),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5))),
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    child: Center(child: Text('Cancel'.tr)),
                  ),
                ),
              ),
              Visibility(
                child: Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          _controller.saveCallLog();
                        } else {
                          showToastMessage('Please Fill Required Detail.');
                        }
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.green,
                      ),
                      child: Center(
                        child: IconWithText(
                          'Save'.tr,
                          padding: EdgeInsets.zero,
                          icon: FontAwesome.floppy_disk,
                          iconColor: Colors.white,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        appBar: commonAppBar('Call Log'),
        body: GetX<CallLogController>(
          builder: (_controller) {
            var callLog = _controller.callLog.value;
            if (KIsLoading.value == true) {
              return Container();
            } else {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.manual,
                physics: const BouncingScrollPhysics(),
                child: Card(
                  shape: stCardShape,
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FormBuilder(
                      key: _formKey,
                      child: Column(
                        children: [
                          CommonDateTimePicker(
                            isMandatory: true,
                            label: 'Call Date'.tr,
                            value: callLog.CallDateTime,
                            onChanged: (DateTime? newDate) {
                              callLog.CallDateTime = newDate;
                            },
                            validator: (DateTime? dateTime) {
                              if (dateTime == null) {
                                return 'Call Date'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                          CommonDateTimePicker(
                            label: 'Next Call Date'.tr,
                            value: callLog.NextCallDateTime,
                            onChanged: (DateTime? newDate) {
                              callLog.NextCallDateTime = newDate;
                            },
                          ),
                          CommonDropDown(
                            isMandatory: true,
                            label: 'Status'.tr,
                            value: callLog.CallStatus,
                            dropDownElements: _controller.callStatusList,
                            onChanged: (dynamic value) {
                              if (value != null) {
                                callLog.CallStatus = value.Id;
                              }
                            },
                            validator: (p0) {
                              if (p0 == null || IsNullOrEmpty(p0.Id)) {
                                return 'Status'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                          CommonTextField(
                            label: 'Description'.tr,
                            value: callLog.CallDescription ?? '',
                            maxLine: 3,
                            onChanged: (value) =>
                                callLog.CallDescription = value,
                          ),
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
