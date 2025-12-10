import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Job/Controller/quick_task_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../Services/common_services.dart';
import '../../Others/app_constants.dart';

late QuickTaskController _controller;

class QuickTask extends StatefulWidget {
  const QuickTask({super.key});

  @override
  State<QuickTask> createState() => _QuickTaskState();
}

class _QuickTaskState extends State<QuickTask> {
  final GlobalKey<FormBuilderState> quickTaskFormKey =
      GlobalKey<FormBuilderState>();
  List<FormBuilderFieldOption<String>> options =
      <FormBuilderFieldOption<String>>[];
  RxString selectedOption = ''.obs;
  RxString selectedTitle = ''.obs;
  RxBool loadCategory = false.obs;
  bool istexspin = KTenantCode.replaceAll(' ', '').toLowerCase() == 'texspin';
  @override
  void initState() {
    if (istexspin) {
      selectedOption.value = 'Customer';
      selectedTitle.value = 'Customer';
      kOrderType = 'Customer';
    } else {
      selectedTitle.value = 'Select Category';
    }
    _controller = Get.put(QuickTaskController());

    if (_controller.checkInCheckOutId.hasValue) {
      if (checkRightWithVisibility(kOrderType, 'LEAD_JOBS', 'EDIT')) {
        if (selectedOption.isEmpty) {
          // selectedOption.value = 'Lead';
          selectedTitle.value = 'Select Category';
        }
        options.add(const FormBuilderFieldOption(
          value: 'Lead',
          child: Text('Lead'),
        ));
      }
      if (checkRightWithVisibility(kOrderType, 'QUO_JOBS', 'EDIT')) {
        if (selectedOption.isEmpty) {
          // selectedOption.value = 'Quotation';
          // selectedTitle.value = kQuotationName.value;
        }
        options.add(FormBuilderFieldOption(
          value: 'Quotation',
          child: Text(kQuotationName.value),
        ));
      }
      if (checkRightWithVisibility(kOrderType, 'CUSTNEW_JOBS', 'EDIT')) {
        if (selectedOption.isEmpty) {
          // selectedOption.value = 'CustomerOrderNew';
          // selectedTitle.value = 'Customer Order';
        }
        options.add(const FormBuilderFieldOption(
          value: 'CustomerOrderNew',
          child: Text('Customer Order'),
        ));
      }
      if (checkRightWithVisibility(kOrderType, 'CUST_JOBS', 'EDIT')) {
        if (selectedOption.isEmpty) {
          // selectedOption.value = 'CustomerOrder';
          // selectedTitle.value = 'Project';
        }
        options.add(const FormBuilderFieldOption(
          value: 'CustomerOrder',
          child: Text('Project'),
        ));
      }
      if (checkRightWithVisibility(kOrderType, 'CUSTOMER_TASKS', 'EDIT')) {
        if (selectedOption.isEmpty) {
          // selectedOption.value = 'Customer';
          // selectedTitle.value = 'Customer';
        }
        options.add(const FormBuilderFieldOption(
          value: 'Customer',
          child: Text('Customer'),
        ));
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Quick Task'),
        body: Obx(
          () {
            RxBool refresh = true.obs;
            return SingleChildScrollView(
              child: Visibility(
                visible: !_controller.initLoading.value,
                child: Column(
                  children: [
                    Card(
                      margin: const EdgeInsets.all(10),
                      shape: stCardShape,
                      elevation: 5,
                      child: FormBuilder(
                        key: quickTaskFormKey,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_controller.checkInCheckOutId.hasValue &&
                                  _controller.jobData.value.Id.isEmpty &&
                                  !istexspin)
                                GroupedRadio(
                                  options: options,
                                  orientation: OptionsOrientation.wrap,
                                  onChanged: (String? orderType) async {
                                    KIsLoading.value = true;
                                    loadCategory.value = true;
                                    selectedOption.value = orderType ?? '';
                                    kOrderType = orderType ?? '';
                                    selectedTitle.value =
                                        getOrderNameToShow(orderType ?? '');
                                    await _controller.getTaskCategoryData();
                                    _controller.projectTextController.text = '';
                                    KBasicInfoId.value = '';
                                    _controller.jobData.value.OrderNo = '';
                                    loadCategory.value = false;
                                    KIsLoading.value = false;
                                  },
                                  value: selectedOption.value,
                                ),
                              if (!loadCategory.value)
                                CommonDropDown(
                                  value:
                                      _controller.jobData.value.TaskCategoryId,
                                  isMandatory: true,
                                  label: 'Task Category'.tr,
                                  dropDownElements:
                                      _controller.taskCategoryList,
                                  onChanged: (dynamic newValue) {
                                    _controller.jobData.value.TaskCategoryId =
                                        newValue.Id;
                                  },
                                  validator: (newValue) {
                                    if ((newValue != null &&
                                            newValue.Id != null) ||
                                        _controller.jobData.value.TaskCategoryId
                                            .hasValue) {
                                      return null;
                                    }
                                    return 'Task Category'.tr +
                                        'Is Required'.tr;
                                  },
                                ),
                                CommonDropDown(
                                  value:
                                      _controller.jobData.value.TaskPriorityId,
                                  isMandatory: true,
                                  label: 'Task Priority'.tr,
                                  dropDownElements:
                                      _controller.taskPriorityList,
                                  onChanged: (dynamic newValue) {
                                    _controller.jobData.value.TaskPriorityId =
                                        newValue.Id;
                                  },
                                  validator: (newValue) {
                                    if ((newValue != null &&
                                            newValue.Id != null) ||
                                        _controller.jobData.value.TaskPriorityId
                                            .hasValue) {
                                      return null;
                                    }
                                    return 'Task Priority'.tr +
                                        'Is Required'.tr;
                                  },
                                ),
                              Obx(
                                () => CommonTextField(
                                  visible: _controller
                                          .checkInCheckOutId.hasValue &&
                                      _controller.jobData.value.Id.isEmpty &&
                                      refresh.value,
                                  // key: ObjectKey(
                                  //     'project' + _KIsLoading.toString()),
                                  label: selectedTitle.value,
                                  controller: _controller.projectTextController,
                                  onTap: () {
                                    refresh.value = false;
                                    _controller
                                        .showProjectPopup(selectedOption.value);
                                    refresh.value = true;
                                  },
                                ),
                              ),
                              CommonTextField(
                                value:
                                    _controller.jobData.value.TaskDescription ??
                                        '',
                                label: (KTenantCode == 'futuresolar') ? 'Remark' : 'Description',
                                maxLine: 3,
                                onChanged: (String newValue) {
                                  _controller.jobData.value.TaskDescription =
                                      newValue;
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.all(5),
                                child: commonButton(
                                    visible:
                                        (!_controller.isJobStarted.value) &&
                                            KJobId.string.isEmpty &&
                                            _controller.actionRights.value,
                                    label: 'Start Task'.tr,
                                    onPressed: () {
                                      final isvalid = quickTaskFormKey
                                          .currentState
                                          ?.validate();
                                      if (isvalid == true) {
                                        _controller.saveNewJob(1);
                                      } else {
                                        showToastMessage(
                                            'Please fill Basic Information First');
                                      }
                                    }),
                              ),
                              Obx((){
                                bool showCompleteButton;
                                if (_controller.hideShowTaskComplete.isFalse) {
                                  showCompleteButton = true;
                                } else {
                                  if (_controller.jobSurveyCount.value > 0) {
                                    if (_controller.feedBackCount.value  > 0) {
                                      showCompleteButton = true;
                                    } else {
                                      showCompleteButton = false;
                                    }
                                  } else {
                                    showCompleteButton = true;
                                  }
                                }
                                if(showCompleteButton){
                                  return Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: commonButton(
                                      visible: _controller.isJobStarted.value &&
                                          KJobId.string.hasValue &&
                                          (_controller.actionRights.value),
                                      label: 'Complete Task'.tr,
                                      onPressed: () {
                                        showAlertDialog('Complete Task',
                                         'Are you sure you want to Complete Task?',
                                         confirmText: 'Yes',
                                         cancelText: 'No',
                                         cancelColor: Colors.red,
                                         confirmColor: Colors.green,
                                         onConfirm: (){
                                          Get.back();
                                            final isvalid = quickTaskFormKey
                                                .currentState
                                                ?.validate();
                                            if (isvalid == true) {
                                              _controller.saveNewJob(2);
                                            } else {
                                              showToastMessage(
                                                  'Please fill Basic Information First');
                                            }
                                          }
                                         );
                                      }),
                                  );
                                }
                                else{
                                  return commonButton(label: 'Back',
                                  onPressed:(){
                                    Get.back();
                                  }
                                  );
                                }
                                }
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const FormCard(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class FormCard extends StatelessWidget {
  const FormCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: CollapsibleCard(
          textStyle: stCCNonExpandedHeaderTextStyle,
          visible: _controller.isJobStarted.value,
          header: 'Forms',
          initiallyExpanded: _controller.surveyList.isNotEmpty ? false : true,
          // initiallyExpanded: true,
          child: _controller.surveyList.isNotEmpty
              ? ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _controller.surveyList.length,
                  // jobController.jobSurveyDetail.length,
                  itemBuilder: (BuildContext context, int index) {
                    var form = _controller.surveyList[index];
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
                                icon: const Icon(Icons.download,
                                    color: Colors.blue)),
                          ],
                        ),
                      ),
                      onTap: () async {
                        await _controller.onFormTap(
                            form.Id, _controller.jobData.value.Id);
                      },
                    );
                  },
                )
              : Container(
                  margin: const EdgeInsets.all(15.0),
                  child: const Text('No Forms Found',
                      style: TextStyle(fontSize: 15.0, color: Colors.black)),
                ),
        ),
      );
    });
  }
}
