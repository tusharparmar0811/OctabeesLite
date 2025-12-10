import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/Controller/wbs_activity_controller.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

late WBSActivityController wbsActivityController;
// late ScrollController scrollController;
bool lazyLoadOn = false;

final _remarkPopupInfoKey = GlobalKey<FormBuilderState>();

class WBSActivityList extends StatefulWidget {
  const WBSActivityList(this.orderId,
      {super.key, this.callback, this.padding = EdgeInsets.zero, this.dPRdate});
  final Function? callback;
  final EdgeInsetsGeometry padding;
  final String orderId;
  final DateTime? dPRdate;

  @override
  State<WBSActivityList> createState() => WBSActivityListState();
}

class WBSActivityListState extends State<WBSActivityList> {
  @override
  void initState() {
    lazyLoadOn = false;
    wbsActivityController = Get.put(WBSActivityController());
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
              await wbsActivityController.getOrderProcessForAssignToByOrderId(
                  widget.orderId,
                  dprDate: widget.dPRdate);
            }
          },
          visible: !IsNullOrEmpty(KBasicInfoId.string) &&
              wbsActivityController.viewRight,
          header: 'DRP Activities'.tr,
          child: wbsActivityController.dprOrderProcessModelList.isNotEmpty
              ? SizedBox(
                  height:
                      wbsActivityController.dprOrderProcessModelList.length > 5
                          ? screenSize - 245
                          : null,
                  child: Scrollbar(
                    thickness: 1,
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount:
                          wbsActivityController.dprOrderProcessModelList.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var item = wbsActivityController
                            .dprOrderProcessModelList[index];
                        item.ProcessName = (item.ProcessName ?? '')
                            .replaceAll(r'/', '')
                            .replaceAll('<b>', '');
                        return CommonTasksItemBuilder(item: item);
                      },
                    ),
                  ),
                )
              : Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(8.0),
                  child: Text('No Records Found'.tr),
                ),
        ),
      );
    });
  }
}

class CommonTasksItemBuilder extends StatelessWidget {
  const CommonTasksItemBuilder({
    super.key,
    required this.item,
  });

  final DPROrderProcessList item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      elevation: 3,
      shape: stCardShape,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
            margin: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: IconWithText(item.ProcessName,
                          visible: !IsNullOrEmpty(item.ProcessName),
                          padding: const EdgeInsets.only(left: 2.0, bottom: 5),
                          icon: FontAwesome.building,
                          showOverflow: true,
                          maxLine: 2,
                          style:
                              const TextStyle(fontSize: 18, color: Colors.blue)),
                    ),
                    IconWithText(
                      '${item.TotalComponents} ${item.UOM}',
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
                Visibility(
                  visible: !IsNullOrEmpty(item.ParentProcessName),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconWithText(
                        '(${item.ParentProcessName})',
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: SmallBannerCard(
                        label: 'Completed'.tr,
                        value: '${item.Completed}',
                        backgroundColor: HexColor('#00a65a'),
                      ),
                    ),
                    Expanded(
                      child: SmallBannerCard(
                        label: 'Balance'.tr,
                        value: '${item.Balance}',
                        backgroundColor: HexColor('#ff851b'),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: SmallBannerCard(
                        label: 'Asking Rate'.tr,
                        value: '${item.BaselineAskingRate}',
                        backgroundColor: HexColor('#ff851b'),
                      ),
                    ),
                    Expanded(
                      child: SmallBannerCard(
                        label: 'Today\'s Completion'.tr,
                        value: '${item.TodaysCompletion}',
                        backgroundColor: HexColor('#00a65a'),
                        child: Card(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => showRemarkPopup(item),
                              child: IconWithText(
                                icon: FontAwesome.pencil_solid,
                                '${item.Completed == 0 ? 0 : item.TotalComponents == item.Completed ? '-' : item.Completed}',
                                padding: const EdgeInsets.only(bottom: 5.0),
                                iconSize: 12,
                                customSpace: ' ',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Table(
                  border: const TableBorder(
                    verticalInside: BorderSide(
                        width: 1, color: Colors.grey, style: BorderStyle.solid),
                    top: BorderSide(
                        width: 1, color: Colors.grey, style: BorderStyle.solid),
                    horizontalInside: BorderSide(
                        width: 1, color: Colors.grey, style: BorderStyle.solid),
                    bottom: BorderSide(
                        width: 1, color: Colors.grey, style: BorderStyle.solid),
                  ),
                  children: [
                    TableRow(
                      children: [
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child: Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.all(5.0),
                            child: const Text(
                              '',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child: Center(
                            child: Text('Start Date',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child: Center(
                            child: Text('Complete Date',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                    TableRow(
                      children: [
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child: Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.all(5.0),
                            child: const Text('Planned',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child:
                              Center(child: Text(item.PlannedStartDate ?? '-')),
                        ),
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child:
                              Center(child: Text(item.PlannedEndDate ?? '-')),
                        )
                      ],
                    ),
                    TableRow(
                      children: [
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child: Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.all(5.0),
                            child: const Text('Actual',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child:
                              Center(child: Text(item.ActualStartDate ?? '-')),
                        ),
                        TableCell(
                          verticalAlignment: TableCellVerticalAlignment.middle,
                          child: Center(child: Text(item.ActualEndDate ?? '-')),
                        )
                      ],
                    ),
                  ],
                )
              ],
            )),
      ),
    );
  }
}

showRemarkPopup(DPROrderProcessList? item) async {
  return await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Completion & Remark'),
          content: SizedBox(
            child: FormBuilder(
              key: _remarkPopupInfoKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CommonTextField(
                    isEnable: false,
                    value: item!.Completed.toString(),
                    label: 'Completed'.tr,
                  ),
                  CommonTextField(
                    isMandatory: true,
                    validator: (value) {
                      if (value == null || value.isEmpty || value == '0') {
                        return 'Today\'s Completion${'Is Required'.tr}';
                      } else if (double.parse(value) > (item.Balance ?? 0)) {
                        return 'Can\'t add more than balance (${item.Balance})';
                      } else {
                        wbsActivityController.todaysCompletion = value;
                      }
                      return null;
                    },
                    value: item.TodaysCompletion,
                    // value: 0.toString(),
                    autoFocus: true,
                    label: 'Today\'s Completion',
                    textInputType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                    onChanged: (dynamic value) {
                      if (double.parse(value) > (item.Balance ?? 0)) {
                        showToastMessage(
                            'You can not add more than balance quantity (${item.Balance})',
                            duration: 1);
                      }
                      wbsActivityController.todaysCompletion = value;
                    },
                  ),
                  CommonTextField(
                    value: item.Remark,
                    maxLine: 2,
                    label: 'Remarks (if any)'.tr,
                    onChanged: (String value) {
                      wbsActivityController.remarks = value;
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Visibility(
                        visible: item.Completed != item.TotalComponents,
                        child: Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_remarkPopupInfoKey.currentState!
                                  .validate()) {
                                if (double.parse(wbsActivityController
                                            .todaysCompletion ??
                                        '0') >
                                    (item.Balance ?? 0)) {
                                  showToastMessage(
                                      'You can not add more than balance quantity (${item.Balance})',
                                      duration: 1);
                                } else {
                                  item.TodaysCompletion =
                                      wbsActivityController.todaysCompletion;
                                }
                                item.Remark = wbsActivityController.remarks;
                                Get.back();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green),
                            child: const Text('OK'),
                          ),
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
          ),
        );
      });
}
