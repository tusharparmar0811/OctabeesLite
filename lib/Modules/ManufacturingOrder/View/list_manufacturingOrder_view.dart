import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/ManufacturingOrder/Controller/list_manufacturingOrder_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

import '../../Others/common.dart';

late ManufacturingorderListingController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class ViewManufacturingOrderList extends StatefulWidget {
  const ViewManufacturingOrderList({super.key});

  @override
  State<ViewManufacturingOrderList> createState() =>
      _ViewManufacturingOrderListState();
}

class _ViewManufacturingOrderListState
    extends State<ViewManufacturingOrderList> {
  @override
  void initState() {
    _controller = Get.put(ManufacturingorderListingController());
    scrollController = ScrollController()..addListener(_scrollListener);

    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ManufacturingorderListingController>();
    scrollController.removeListener(_scrollListener);

    super.dispose();
  }

  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 10) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        // await Future.delayed(Duration(seconds: 5));
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Scaffold(
        appBar: commonAppBar('Manufacturing Order'.tr),
        body: Obx(
          () => _controller.isLoading.value
              ? const Center()
              : _controller.manufacturingOrderViewModelList.isNotEmpty
                  ? RefreshIndicator(
                      onRefresh: () async {
                        // await _controller.search();
                      },
                      child: ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        controller: scrollController,
                        scrollDirection: Axis.vertical,
                        physics: const BouncingScrollPhysics(),
                        itemCount:
                            _controller.manufacturingOrderViewModelList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          return (lazyLoadOn &&
                                  index ==
                                      _controller
                                          .manufacturingOrderViewModelList
                                          .length)
                              ? Center(
                                  child: Container(
                                  margin: const EdgeInsets.all(10),
                                  child: const CircularProgressIndicator
                                      .adaptive(),
                                ))
                              : _createListItem(_controller
                                  .manufacturingOrderViewModelList[index]);
                        },
                      ),
                    )
                  : Center(child: Text('No Records Found'.tr)),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.blue,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(Icons.home),
                color: Colors.white,
              ),
              IconButton(
                onPressed: () {
                  _controller.openSearchBottomCard();
                },
                icon: const Icon(
                  FontAwesome.magnifying_glass_solid,
                  size: 20,
                ),
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _createListItem(ManufacturingOrderViewModel item) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 5),
    child: Card(
      shape: stCardShape,
      elevation: 10,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            _controller.onListItemTap(item.Id);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonOrderNoAndDateWidget(
                orderNo: '${item.ManufacturingOrderNumber}',
                orderDate: item.CreatedDate,
              ),
              IconWithText(
                item.CONumber ?? '',
                visible: !IsNullOrEmpty(item.CONumber ?? ''),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 3.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: IconWithText(
                        item.ProductName?.replaceAll(',', ' ') ?? '',
                        visible: !IsNullOrEmpty(item.ProductName ?? ''),
                        icon: FontAwesome.cube_solid,
                      ),
                    ),
                    Flexible(
                      child: StatusWidget(
                        item.Status,
                        colorCode: item.ColorCode,
                        alignment: Alignment.bottomRight,
                      ),
                    ),
                  ],
                ),
              ),
              Column(children: [
                quantityList(
                  qtyType: 'MO QTY',
                  qty: '${item.Quantity}',
                  unit: item.MOUOM,
                  colorCode: '#0073b7',
                ),
                quantityList(
                  qtyType: 'Pending QTY',
                  qty: ((item.Quantity ?? 0.0) -
                              (item.ProducedQty ?? 0.0) -
                              (item.InProgressQty ?? 0.0) -
                              (item.RGQuantity ?? 0.0) >
                          0)
                      ? '${(item.Quantity ?? 0.0) - (item.ProducedQty ?? 0.0).toInt() - (item.InProgressQty ?? 0.0).toInt() - (item.RGQuantity ?? 0.0).toInt()}'
                      : '0.0',
                  unit: item.MOUOM,
                  colorCode: '#f39c12',
                ),
                quantityList(
                  qtyType: 'InProgress QTY',
                  qty: '${item.InProgressQty ?? 0.0}',
                  unit: item.MOUOM,
                  colorCode: '#ff851b',
                ),
                quantityList(
                  qtyType: 'Produced QTY',
                  qty: '${item.ProducedQty ?? 0.0}',
                  unit: item.MOUOM,
                  colorCode: '#00a65a',
                ),
                Visibility(
                  visible: item.IsLooseMaterial == true,
                  child: quantityList(
                    qtyType: 'RG Produced QTY',
                    qty: '${item.RGQuantity ?? 0.0}',
                    unit: item.MOUOM,
                    colorCode: '#9e9e9e',
                  ),
                ),
              ]),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (item.ProductionStartDate != null)
                    IconWithText(
                      GetDateInFormat(item.ProductionStartDate),
                      boldText: 'ASD: ',
                    ),
                  if (item.ProductionStartDate == null &&
                      item.ScheduledDate != null)
                    IconWithText(
                      GetDateInFormat(item.ScheduledDate),
                      boldText: 'ESD: ',
                    ),
                  if (item.ProductionEndDate != null)
                    IconWithText(
                      GetDateInFormat(item.ProductionEndDate),
                      boldText: 'ACD: ',
                    ),
                  if (item.ProductionEndDate == null && item.EndDate != null)
                    IconWithText(
                      GetDateInFormat(item.EndDate),
                      boldText: 'ECD: ',
                    ),
                ],
              ),
              if (item.IsForTrackSerialNo == true)
                Visibility(
                  visible: item.StartBarcode != '' && item.EndBarcode != '',
                  child: Text(
                    'Serial Range'
                    ' ${item.StartBarcode}'
                    '-'
                    ' ${item.EndBarcode}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              IconWithText(
                '${item.CreatedByName ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                padding: EdgeInsets.zero,
                iconColor: Colors.grey,
                iconSize: header5,
                icon: FontAwesome.pen_solid,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: header5,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class quantityList extends StatelessWidget {
  const quantityList(
      {super.key,
      required this.qtyType,
      required this.qty,
      required this.unit,
      required this.colorCode});
  final String? qtyType;
  final String? qty;
  final String? unit;
  final String? colorCode;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              qtyType ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              '$qty' ' $unit',
              style: TextStyle(
                  color: HexColor(colorCode ?? ''),
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const DividerDotted(height: 5)
      ],
    );
  }
}
