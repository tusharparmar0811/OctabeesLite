import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../Others/common_widgets.dart';
import '../Controller/create_job_controller.dart';

late CreateJobController createJobController;
DateFormat dateTime = DateFormat('dd/MM/yyyy');
final String formattedDate = DateFormat.yMMMMEEEEd().format(DateTime.now());
DateTime today = DateTime.now();
var now = DateTime.now();
var formatter = DateFormat('dd-MM-yyyy');
String formattedTime = DateFormat('HH:mm:a').format(now);
String formattedDates = formatter.format(now);
String dateStr = today.toString().substring(0, 10);
List<IDValuePair>? listItems = [];
final output = createJobController.assignToList
    .map((element) => MultiSelectItem(element, element.Name!))
    .toList();

class CreteJobView extends StatefulWidget {
  const CreteJobView({super.key});

  @override
  State<CreteJobView> createState() => _CreteJobViewState();
}

class _CreteJobViewState extends State<CreteJobView> {
  final TextEditingController description = TextEditingController();

  @override
  void initState() {
    createJobController = Get.put(CreateJobController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Task'),
        body: Obx(
          () {
            if (createJobController.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: FormBuilder(
                  key: createJobController.jobFormKey,
                  child: Card(
                    shape: stCardShape,
                    margin: const EdgeInsets.all(15.0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CommonMultiSelect(
                            label: 'Assign To',
                            onSelectionChanged: (List? results) {},
                            initvalue: createJobController.initValue ?? [],
                            isMandatory: true,
                            listOfItem: createJobController.assignToList,
                            validator: (value) {
                              if (createJobController
                                          .tasks.value.AssignToList ==
                                      null ||
                                  createJobController
                                      .tasks.value.AssignToList!.isEmpty) {
                                return 'Assign To Field is Required';
                              }
                              return null;
                            },
                            onConfirm: (List? results) {
                              createJobController.tasks.value.AssignToList
                                  ?.clear();
                              createJobController.tasks.value.AssignToList ??=
                                  <String>[];
                              if (results != null && results.isNotEmpty) {
                                createJobController.tasks.value.AssignToList =
                                    List<String>.from(results.map((x) => x));
                              } else if (results!.isEmpty) {
                                createJobController.tasks.value.AssignToList
                                    ?.clear();
                                createJobController.tasks.value.AssignToList =
                                    null;
                                createJobController.tasks.value.AssignTo = null;
                              }
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5.0, top: 05),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Is Team',
                                    style: TextStyle(
                                        color: Colors.blue, fontSize: 15.0)),
                                Switch.adaptive(
                                  activeColor: Colors.blue,
                                  value:
                                      createJobController.tasks.value.IsTeam ??
                                          false,
                                  onChanged: (bool value) {
                                    setState(() {
                                      createJobController.tasks.value.IsTeam =
                                          value;
                                    });
                                    createJobController.update();
                                  },
                                ),
                              ],
                            ),
                          ),
                          CommonDateTimePicker(
                            show12HoursFormat: true,
                            validator: (value) {
                              if (value == null &&
                                  (createJobController.tasks.value.StartDate ??
                                          '') ==
                                      '') {
                                return 'Date Is Required';
                              }
                              return null;
                            },
                            isMandatory: true,
                            label: 'Start Date & Time',
                            value: createJobController.tasks.value.StartDate,
                            time: true,
                            firstDate: createJobController.createTaskTime,
                            onChanged: (DateTime? newValue) {
                              createJobController.tasks.value.StartDate =
                                  newValue;
                            },
                          ),

                          if (createJobController.rescheduleFlag.value != true)
                            CommonTextField(
                              isMandatory: true,
                              validator: (value) {
                                if ((value ?? '') == '' &&
                                    (createJobController.tasks.value.TaskTime ??
                                            '') ==
                                        '') {
                                  return 'Duration Is Required';
                                } else {
                                  if (double.parse((value ?? '0.00')) > 8766) {
                                    return 'Duration can not be more than 1 Year';
                                  }
                                }
                                return null;
                              },
                              value: '1',
                              label: 'Duration (In Hours)',
                              textInputType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true, signed: true),
                              onChanged: (dynamic value) {
                                // if(value != null){
                                // createJobController.tasks.value.TaskTime =
                                //     double.tryParse(value ?? 00.00);
                                // }
                                // else {
                                //   createJobController.tasks.value.TaskTime = 1.00;
                                // }
                                createJobController.tasks.value.TaskTime =
                                    double.tryParse(value ?? 00.00);
                              },
                            ),
                          // CommonDropDown(
                          //   label: 'Duration Type',
                          //   id: createJobController.duration.string,
                          //   dropDownElements:
                          //       createJobController.durationDropdown.value,
                          //   callBack: (dynamic newSelectedValue) {
                          //     createJobController.duration.value =
                          //         newSelectedValue.Id;
                          //   },
                          // ),
                          if (createJobController.rescheduleFlag.value != true)
                            CommonDropDown(
                              isMandatory: true,
                              validator: (value) {
                                if (value == null &&
                                    (createJobController
                                                .tasks.value.TaskCategoryId ??
                                            '') ==
                                        '') {
                                  return '${'Task Category'.tr} ${'Is Required'.tr}';
                                }
                                return null;
                              },
                              label: 'Task Category',
                              value: createJobController
                                  .tasks.value.TaskCategoryId,
                              dropDownElements:
                                  createJobController.dropdownList,
                              onChanged: (dynamic newSelectedValue) {
                                createJobController.tasks.value.TaskCategoryId =
                                    newSelectedValue.Id;
                              },
                            ),
                          CommonDropDown(
                            isMandatory: true,
                            validator: (value) {
                              if (value == null &&
                                  (createJobController
                                              .tasks.value.TaskPriorityId ??
                                          '') ==
                                      '') {
                                return '${'Task Priority'.tr} ${'Is Required'.tr}';
                              }
                              return null;
                            },
                            label: 'Task Priority',
                            value:
                                createJobController.tasks.value.TaskPriorityId,
                            dropDownElements: createJobController.taskPriorityList,
                            onChanged: (dynamic newSelectedValue) {
                              createJobController.tasks.value.TaskPriorityId =
                                  newSelectedValue.Id;
                            },
                          ),
                          if (createJobController.rescheduleFlag.value != true)
                            CommonDropDown(
                              isMandatory: true,
                              validator: (value) {
                                if (value == null &&
                                    (createJobController.tasks.value.Status ??
                                            '') ==
                                        '') {
                                  return 'Status Is Required';
                                }
                                return null;
                              },
                              label: 'Status',
                              value: createJobController.tasks.value.Status,
                              isEnable: false,
                              dropDownElements:
                                  createJobController.taskStatusViewModelList,
                              onChanged: (dynamic newSelectedValue) {
                                // if(createJobController.tasks.value.Id == null ||createJobController.tasks.value.Id == ''){
                                //   createJobController.tasks.value.Status =
                                //       createJobController.taskStatusViewModelList.value.firstWhere((element) => element.Name == 'pending').Id;
                                // }
                                createJobController.tasks.value.Status =
                                    newSelectedValue.Id;
                              },
                            ),

                          CommonTextField(
                            maxLine: 3,
                            value: createJobController
                                    .tasks.value.TaskDescription ??
                                '',
                            label: (KTenantCode == 'futuresolar')
                                ? 'Remark'
                                : 'Description',
                            onChanged: (String value) {
                              createJobController.tasks.value.TaskDescription =
                                  value;
                            },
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
        bottomNavigationBar: Container(
          margin: const EdgeInsets.only(bottom: 5),
          height: 40,
          child: Obx(
            () => Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ElevatedButton(
                      child: Center(child: Text('Cancel'.tr)),
                      onPressed: () {
                        Get.back();
                        // createJobController.tasks.value.AssignToList!.clear();
                      },
                    ),
                  ),
                ),
                Visibility(
                  visible: createJobController.saveRights.isTrue,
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
                          final isvalid = createJobController
                              .jobFormKey.currentState!
                              .validate();
                          if ((createJobController.tasks.value.AssignToList ==
                                      null ||
                                  createJobController
                                      .tasks.value.AssignToList!.isEmpty) &&
                              (!isvalid)) {
                            KIsLoading.value = false;
                            showToastMessage('Please Fill Assign to');
                            createJobController.update();
                          } else {
                            if (isvalid &&
                                (createJobController.tasks.value.AssignToList !=
                                        null ||
                                    createJobController.tasks.value.AssignTo !=
                                        null)) {
                              await createJobController.createTask();
                              Navigator.pop(context);
                              showToastMessage('Saved Successfully', Type: 1);
                            } else {
                              showToastMessage('Please Fill Required Details');
                              return;
                            }
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
