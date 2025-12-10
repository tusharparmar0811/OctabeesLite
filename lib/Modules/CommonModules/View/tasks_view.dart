import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/Controller/tasks_controller.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';

import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

late TasksController tasksController;
late ScrollController scrollController;
final TextEditingController quickSearch = TextEditingController();
bool lazyLoadOn = false;

class CommonTaskList extends StatefulWidget {
  const CommonTaskList(
      {super.key, this.callback, this.padding = EdgeInsets.zero});
  final Function? callback;
  final EdgeInsetsGeometry padding;

  @override
  State<CommonTaskList> createState() => _CommonTaskListState();
}

class _CommonTaskListState extends State<CommonTaskList> {
  Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
  @override
  void initState() {
    lazyLoadOn = false;
    tasksController = Get.put(TasksController());
    scrollController = ScrollController()
      ..addListener(() async {
        if (scrollController.position.extentAfter < 30) {
          if (!lazyLoadOn) {
            lazyLoadOn = true;
            await tasksController.onTaskLazyLoad();
            lazyLoadOn = false;
          }
        }
      });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final double screenSize = Get.height;
    return Obx(() {
      return Container(
        padding: widget.padding,
        child: CollapsibleCard(
          textStyle: stCCNonExpandedHeaderTextStyle,
          key: widget.key,
          onExpansionChanged: (isExpanded) async {
            if (isExpanded) {
              await tasksController.refreshTaskList();
              if (widget.callback != null) {
                await widget.callback!();
              }
            }
          },
          visible:
              !IsNullOrEmpty(KBasicInfoId.string) && tasksController.viewRight,
          header: 'Tasks'.tr,
          child: Column(
            children: [
              Visibility(                
                visible: kOrderType == 'CustomerOrder',
                child: TextFormField(
                readOnly: true,
                controller: quickSearch,
                maxLines: 1,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  hintText: 'Search by WBS Activity Name',
                  prefixIcon: Icon(
                    FontAwesome.magnifying_glass_solid,
                    size: 14,
                    color: Colors.grey[500],
                  ),
                  suffixIcon: (quickSearch.text.isEmpty)
                      ? null
                      : IconButton(
                          onPressed: () {
                            tasksController.taskSearch.ProcessStatusId = null;
                            quickSearch.text = ''; 
                            tasksController.search();
                          },
                          icon: Icon(
                            FontAwesome.xmark_solid,
                            size: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                ),
                onTap: () async {
                  await showLanguageDropDown((List<String> newLanguage) {
                    setState(() {
                      tasksController.taskSearch.ProcessStatusId =
                          newLanguage[0]; // value at 0
                      quickSearch.text = newLanguage[1]; // name at 1
                      tasksController.search();
                    });
                  });
                },
                onChanged: (textValue) {
                  setState(() {
                    tasksController.taskSearch.Search = textValue;
                    const duration = Duration(milliseconds: 800);
                    searchOnStoppedTyping.cancel();
                    searchOnStoppedTyping = Timer(duration, () {
                      if (textValue.length >= 3) {
                        tasksController.search();
                      } else if (textValue.isEmpty) {
                        tasksController.search();
                      }
                    });
                  });
                },
              ),
              ),
              const SizedBox(
                height: 10,
              ),
              tasksController.taskList.isNotEmpty
                  ? SizedBox(
                      height: tasksController.taskList.length > 5
                          ? screenSize - 245
                          : null,
                      child: Scrollbar(
                        thickness: 1,
                        controller: scrollController,
                        child: ListView.builder(
                          controller: scrollController,
                          physics: const BouncingScrollPhysics(),
                          // separatorBuilder:
                          //     (BuildContext context, int index) =>
                          //         const Divider(
                          //   color: Colors.black,
                          // ),
                          itemCount: tasksController.taskList.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            var item = tasksController.taskList[index];
                            item.ContactName = (item.ContactName ?? '')
                                .replaceAll(r'/', '')
                                .replaceAll('<b>', '');
                            return GestureDetector(
                                onTap: () async {
                                  await tasksController.onItemTap(item);
                                },
                                child: CommonTasksItemBuilder(item: item));
                          },
                        ),
                      ),
                    )
                  : Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8.0),
                      child: Text('No Records Found'.tr),
                    ),
            ],
          ),
        ),
      );
    });
  }
}

showLanguageDropDown(ValueChanged<List<String>> callback) async {
  List<SelectedListItem> dropdownList = [];
  for (var status in tasksController.getWBSActivityNameByProjectList) {
    dropdownList.add(SelectedListItem(
      name: status.Name.toString(),
      value: status.Id,
      isSelected: false,
    ));
  }
  DropDownState(
    DropDown(
      data: dropdownList,
      selectedItems: (List<SelectedListItem> selectedList) async {
        try {
          KIsLoading.value = true;
          if (selectedList.isNotEmpty) {
            List<String> selectedLocale = [];
            selectedLocale.add(selectedList[0].value.toString()); // value at 0
            selectedLocale.add(selectedList[0].name.toString()); // name at 1
            callback(selectedLocale);
          }
        } on Exception {
          rethrow;
        } finally {
          KIsLoading.value = false;
        }
      },
      enableMultipleSelection: false,
    ),
  ).showModal(Get.context);
}

class CommonTasksItemBuilder extends StatelessWidget {
  const CommonTasksItemBuilder({
    super.key,
    required this.item,
  });

  final TaskListModel item;

  @override
  Widget build(BuildContext context) {
    DateTime? d1 = item.JobDate;
    DateTime? d2 = DateTime.now();
    DateTime? d3 = item.EndDate;
    String? overdue;
    if (d2.isAfter(d1 ?? DateTime.now()) && item.StatusName == 'Pending') {
      overdue = 'Overdue';
    } else if (d2.isAfter(d3 ?? DateTime.now()) &&
        item.StatusName != 'Completed' &&
        item.StatusName != 'Rescheduled') {
      overdue = 'Overdue';
    }
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      elevation: 5,
      shape: stCardShape,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: GetStatusColor(item.StatusName) ?? Colors.black,
                width: 3.0,
              ),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconWithText(
                      // IsNullOrEmpty(item.JDate)?
                      GetDateInFormat(item.JobDate, showDateTime: true),
                      // : item.JDate,
                      icon: Icons.calendar_month,
                    ),
                    IconWithText(
                      overdue,
                      style:
                          const TextStyle(color: Colors.amber, fontSize: 12.0),
                    ),
                    IconWithText(item.StatusName,
                        style:
                            TextStyle(color: GetStatusColor(item.StatusName))),
                  ],
                ),
                OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconWithText(
                      item.AssignToName,
                      icon: Icons.person,
                      iconSize: 18,
                      style: const TextStyle(fontSize: 15, color: Colors.black),
                    ),
                    IconWithText(
                      item.TaskCategory,
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
                Visibility(
                  visible: !IsNullOrEmpty(item.OrderPrefix),
                  child: Container(
                    decoration: const BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    margin: const EdgeInsets.only(left: 2.0, bottom: 5),
                    padding: const EdgeInsets.all(3),
                    child: IconWithText(item.OrderPrefix,
                        customSpace: ' ',
                        padding: EdgeInsets.zero,
                        icon: FontAwesome.hashtag_solid,
                        iconColor: Colors.white,
                        iconSize: 12,
                        style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                IconWithText(
                  item.TaskDescription ?? '',
                  visible: !IsNullOrEmpty(item.TaskDescription),
                  padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                  style: const TextStyle(color: Colors.grey, fontSize: 12.0),
                  icon: FontAwesome.comment,
                  iconSize: 12.0,
                  iconColor: Colors.grey,
                ),
                // Visibility(
                //   visible: !IsNullOrEmpty(item.CompanyName),
                //   child: IconWithText(
                //       padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                //       icon: FontAwesome.building_solid,
                //        item.CompanyName,
                //       showOverflow: true,
                //       maxLine: 2,
                //       textStyle:
                //           const TextStyle(fontSize: 18, color: Colors.blue)),
                // ),
                // Visibility(
                //   visible: !IsNullOrEmpty(item.CustomerAddress),
                //   child: IconWithText(
                //     padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                //     icon: Icons.pin_drop,
                //      item.CustomerAddress,
                //     showOverflow: true,
                //     maxLine: 2,
                //   ),
                // ),
                IconWithText(
                  '${item.CreatedBy ?? ''} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                  padding: const EdgeInsets.only(left: 2.0, bottom: 10),
                  style: const TextStyle(color: Colors.grey, fontSize: 12.0),
                  icon: FontAwesome.pen_solid,
                  iconSize: 12.0,
                  iconColor: Colors.grey,
                ),
                Visibility(
                  visible: !IsNullOrEmpty(item.CompAddress ?? ''),
                  child: IconWithText(
                    item.CompAddress ?? '',
                    iconSize: 12.0,
                    icon: FontAwesome.location_dot_solid,
                    style: const TextStyle(fontSize: 12, color: Colors.black),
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
