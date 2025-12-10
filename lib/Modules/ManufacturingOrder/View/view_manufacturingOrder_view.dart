import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/ManufacturingOrder/Controller/view_manufacturingOrder_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../Others/common_widgets.dart';

late ManufacturingOrderController _controller;

class ManufacturingOrderView extends StatefulWidget {
  const ManufacturingOrderView({super.key});

  @override
  State<ManufacturingOrderView> createState() => _ManufacturingOrderViewState();
}

class _ManufacturingOrderViewState extends State<ManufacturingOrderView> {
  @override
  void initState() {
    _controller = Get.put(ManufacturingOrderController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ManufacturingOrderController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
        child: Scaffold(
      appBar: commonAppBar('Manufacturing Order'.tr),
      body: Obx(() => KIsLoading.value
          ? const Center()
          : Container(
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    Card(
                      shape: stCardShape,
                      elevation: 10,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            IconWithText(
                              _controller.manufacturingDataGetAll.value
                                      .ManufacturingOrderData?.ProductName ??
                                  '',
                              icon: FontAwesome.cubes_solid,
                            ),
                            IconWithText(
                              _controller
                                      .manufacturingDataGetAll
                                      .value
                                      .ManufacturingOrderData
                                      ?.CustomerOrderNo ??
                                  '',
                              icon: FontAwesome.user_large_solid,
                              visible: !IsNullOrEmpty(_controller
                                  .manufacturingDataGetAll
                                  .value
                                  .ManufacturingOrderData
                                  ?.CustomerOrderNo),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconWithText(
                                  _controller
                                          .manufacturingDataGetAll
                                          .value
                                          .ManufacturingOrderData
                                          ?.ManufacturingOrderNumber ??
                                      '',
                                  icon: FontAwesome.database_solid,
                                ),
                                Flexible(
                                  child: IconWithText(
                                    ' Material Cost: ${_controller.manufacturingOrderMaterialCost ?? 0.0}',
                                    icon: FontAwesome.cubes_solid,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconWithText(
                                  '${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.Quantity ?? ''} ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                  icon: FontAwesome.square_plus,
                                ),
                                Flexible(
                                  child: IconWithText(
                                    ' Labour Cost: ${_controller.manufacturingOrderLabourCost ?? 0.0}',
                                    icon: FontAwesome.users_solid,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: IconWithText(
                                    'Booked : ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.BookedQuantity ?? ''}',
                                    icon: FontAwesome.square_plus,
                                  ),
                                ),
                                Flexible(
                                  child: StatusWidget(
                                    _controller.manufacturingDataGetAll.value
                                        .ManufacturingOrderData?.Status,
                                    colorCode: _controller
                                        .manufacturingDataGetAll
                                        .value
                                        .ManufacturingOrderData
                                        ?.ColorCode,
                                  ),
                                )
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconWithText(
                                  _controller
                                          .manufacturingDataGetAll
                                          .value
                                          .ManufacturingOrderData
                                          ?.RoutingName ??
                                      '',
                                  icon: Icons.square,
                                  boldText: _controller.routingDRPViewModel!
                                              .isNotEmpty &&
                                          _controller.routingDRPViewModel?[0]
                                                  .AllowOverdueProduction ==
                                              true
                                      ? ' (Excess Production)'
                                      : '',
                                  showBoldAfterText: true,
                                  visible: !IsNullOrEmpty(_controller
                                      .manufacturingDataGetAll
                                      .value
                                      .ManufacturingOrderData
                                      ?.RoutingName),
                                ),
                              ],
                            ),
                            IconWithText(
                              'Scheduled Start Date : ${GetDateInFormat(_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.ScheduledDateString, showDateTime: true)}',
                              icon: FontAwesome.calendar,
                            ),
                            IconWithText(
                              'Estimated Completion Date : ${GetDateInFormat(_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.EndDate, showDateTime: true)}',
                              icon: FontAwesome.calendar,
                            ),
                            IconWithText(
                              'Production Start Date : ${GetDateInFormat(_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.ProductionStartDate, showDateTime: true)}',
                              icon: FontAwesome.calendar,
                            ),
                            IconWithText(
                              'Production Completion Date : ${GetDateInFormat(_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.ProductionEndDate, showDateTime: true)}',
                              icon: FontAwesome.calendar,
                            ),
                          ],
                        ),
                      ),
                    ),
                    CollapsibleCard(
                      textStyle: stCCNonExpandedHeaderTextStyle,
                      header: 'Dashboard',
                      initiallyExpanded: true,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TopBannerCard(
                                  label: 'MO Quantity'.tr,
                                  value:
                                      '${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.Quantity ?? 0.0}'
                                      ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                  backgroundColor: HexColor('#0073b7'),
                                ),
                              ),
                              Expanded(
                                child: TopBannerCard(
                                  label: 'Pending Quantity'.tr,
                                  value: ((_controller
                                                      .manufacturingDataGetAll
                                                      .value
                                                      .ManufacturingOrderData
                                                      ?.Quantity ??
                                                  0.0) -
                                              (_controller
                                                      .manufacturingDataGetAll
                                                      .value
                                                      .ManufacturingOrderData
                                                      ?.ProducedQty ??
                                                  0.0) -
                                              (_controller
                                                      .manufacturingDataGetAll
                                                      .value
                                                      .ManufacturingOrderData
                                                      ?.InProgressQty ??
                                                  0.0) -
                                              (_controller
                                                      .manufacturingDataGetAll
                                                      .value
                                                      .ManufacturingOrderData
                                                      ?.TotalRGQuantity ??
                                                  0.0) >
                                          0)
                                      ? '${(_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.Quantity ?? 0.0) - (_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.ProducedQty ?? 0.0).toInt() - (_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.InProgressQty ?? 0.0).toInt() - (_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.TotalRGQuantity ?? 0.0).toInt()}'
                                          ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}'
                                      : '0.0'
                                          ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                  backgroundColor: HexColor('#f39c12'),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: TopBannerCard(
                                  label: 'Inprogress Quantity'.tr,
                                  value:
                                      '${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.InProgressQty ?? 0.0}'
                                      ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                  backgroundColor: HexColor('#ff851b'),
                                ),
                              ),
                              Expanded(
                                child: TopBannerCard(
                                  label: 'Produced Quantity'.tr,
                                  value:
                                      '${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.ProducedQty ?? 0.0}'
                                      ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                  backgroundColor: HexColor('#00a65a'),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: TopBannerCard(
                                  label: ' Scrap Quantity'.tr,
                                  value:
                                      '${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.TotalScrapQuantity ?? 0.0}'
                                      ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                  backgroundColor: Colors.red,
                                ),
                              ),
                              Expanded(
                                child: Visibility(
                                  visible: _controller
                                          .manufacturingDataGetAll
                                          .value
                                          .ManufacturingOrderData
                                          ?.IsLooseMaterial ==
                                      true,
                                  child: TopBannerCard(
                                    label: 'RG Quantity'.tr,
                                    value:
                                        '${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.TotalRGQuantity ?? 0.0}'
                                        ' ${_controller.manufacturingDataGetAll.value.ManufacturingOrderData?.MOUOM ?? ''}',
                                    backgroundColor: HexColor('#9e9e9e'),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // if (_controller.workCenterInfo.isNotEmpty &&
                    //     _controller
                    //             .manufacturingDataGetAll
                    //             .value
                    //             .ManufacturingOrderData
                    //             ?.IsFollowingAssemblyLine ==
                    //         true)
                    //   Card(
                    //     shape: stCardShapeMini,
                    //     margin: const EdgeInsets.symmetric(
                    //         horizontal: 5, vertical: 5),
                    //     elevation: 5,
                    //     child: Container(
                    //       width: double.maxFinite,
                    //       margin: const EdgeInsets.all(10),
                    //       child: const Text(
                    //         'Job Statistics',
                    //         style: TextStyle(
                    //             fontWeight: FontWeight.bold, fontSize: 17),
                    //       ),
                    //     ),
                    //   ),
                    if (_controller.workCenterInfo.isNotEmpty &&
                        _controller
                                .manufacturingDataGetAll
                                .value
                                .ManufacturingOrderData
                                ?.IsFollowingAssemblyLine ==
                            true)
                      Card(
                        shape: stCardShape,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Job Statistics',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 17),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Table(
                                border: const TableBorder(
                                  horizontalInside: BorderSide(
                                      width: 1,
                                      color: Colors.grey,
                                      style: BorderStyle.solid),
                                  bottom: BorderSide(
                                      width: 1,
                                      color: Colors.grey,
                                      style: BorderStyle.solid),
                                ),
                                children: [
                                  TableRow(
                                    children: [
                                      TableCell(
                                        child: Container(
                                          alignment: Alignment.centerLeft,
                                          child: const Text(
                                            'Work Center',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: const Text(
                                            'Today',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: const Text(
                                            'Yesterday',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: const Text(
                                            'Total',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  ..._controller.workCenterInfo.map(
                                    (element) => TableRow(
                                      children: [
                                        TableCell(
                                          verticalAlignment:
                                              TableCellVerticalAlignment.middle,
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                                '${element.Description ?? ''} ${element.Name ?? ''}'),
                                          ),
                                        ),
                                        TableCell(
                                          verticalAlignment:
                                              TableCellVerticalAlignment.middle,
                                          child: Container(
                                            height: 30,
                                            alignment: Alignment.center,
                                            child: Text(
                                                '${element.TodaysQuantity ?? 0.0}'),
                                          ),
                                        ),
                                        TableCell(
                                          verticalAlignment:
                                              TableCellVerticalAlignment.middle,
                                          child: Container(
                                            height: 30,
                                            alignment: Alignment.center,
                                            child: Text(
                                                '${element.YesterdayQuantity ?? 0.0}'),
                                          ),
                                        ),
                                        TableCell(
                                          verticalAlignment:
                                              TableCellVerticalAlignment.middle,
                                          child: Container(
                                            height: 30,
                                            alignment: Alignment.center,
                                            child: Text(
                                                '${(element.TodaysQuantity ?? 0.0) + (element.YesterdayQuantity ?? 0.0).toInt()}'),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            )),
    ));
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
