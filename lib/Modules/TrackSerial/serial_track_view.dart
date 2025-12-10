import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Modules/TrackSerial/serial_track_controller.dart';

late SerialTrackingController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class SerialTrackView extends StatefulWidget {
  const SerialTrackView({super.key});

  @override
  _SerialTrackViewState createState() => _SerialTrackViewState();
}

class _SerialTrackViewState extends State<SerialTrackView> {
  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 10) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  void initState() {
    _controller = Get.put(SerialTrackingController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Track Serial'),
        body: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Obx(
              () => Card(
                elevation: 5,
                shape: stCardShape,
                child: TextFormField(
                  controller: _controller.serialnoTextController,
                  textAlignVertical: TextAlignVertical.bottom,
                  maxLines: 1,
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(30)),
                    // filled: true,
                    hintText: 'Serial # OR Scan #'.tr,

                    prefixIcon: Icon(
                      FontAwesome.magnifying_glass_solid,
                      color: Colors.grey[500],
                    ),
                    suffixIcon: (!_controller.clearQuickSearch.value)
                        ? null
                        : IconButton(
                            onPressed: () async {
                              _controller.serialnoTextController.text = '';

                              _controller.clearQuickSearch.value = false;
                              _controller.serialNoList.clear();
                              // await _controller.search();
                            },
                            icon: Icon(
                              FontAwesome.xmark_solid,
                              color: Colors.grey[500],
                            ),
                          ),
                  ),
                  onChanged: (textValue) {
                    _controller.clearQuickSearch.value = true;
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton.icon(
                      onPressed: () async {
                        await _controller.search();
                      },
                      icon: const Icon(Icons.search),
                      label: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Search'),
                      )),
                  ElevatedButton.icon(
                    onPressed: () async {
                      var output = await _controller.scanCode();
                      _controller.serialnoTextController.text = output;
                      await _controller.search();
                    },
                    icon: const Icon(Icons.qr_code_scanner_rounded),
                    label: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Scan'),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              height: 2,
              color: Colors.black,
              thickness: 0.5,
            ),
            Expanded(
              child: Obx(
                () {
                  if (_controller.serialNoList.isEmpty) {
                    return const Center(child: Text('No Records Found'));
                  } else {
                    return ListView.builder(
                      controller: scrollController,
                      physics: const BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _controller.serialNoList.length,
                      itemBuilder: (BuildContext context, int index) {
                        var item = _controller.serialNoList[index];
                        var orderNo = '';
                        if (item.InventoryStatus == 2 &&
                            item.PONumber != null) {
                          orderNo = item.PONumber ?? '';
                        }
                        if (item.InventoryStatus == 1 &&
                            item.InvoiceNo != null) {
                          orderNo = item.InvoiceNo ?? '';
                        }
                        return Card(
                          elevation: 5,
                          shape: stCardShapeMini,
                          margin: const EdgeInsets.all(5),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!IsNullOrEmpty(orderNo) ||
                                    item.OrderDate != null)
                                  CommonOrderNoAndDateWidget(
                                    orderNo: orderNo,
                                    orderDate: item.OrderDate,
                                  ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: IconWithText(
                                        item.WareHouseLocationFullName ?? '',
                                        icon: Icons.warehouse_rounded,
                                        iconSize: 20,
                                      ),
                                    ),
                                    Padding(
                                      padding: stPaddingBottom10,
                                      child: StatusWidget(
                                        item.ProductSerialNo ?? '',
                                        borderRadius: 5,
                                        colorCode: 'Black',
                                      ),
                                    ),
                                  ],
                                ),
                                IconWithText(
                                  item.ProductName ?? '',
                                  icon: FontAwesome.cube_solid,
                                ),
                                IconWithText(
                                  item.CustomerWarrantyDue ?? '',
                                  boldText: 'Customer Warrenty Due: ',
                                ),
                                IconWithText(
                                  item.CompanyWarrantyDue ?? '',
                                  boldText: 'Company Warrenty Due: ',
                                ),
                                IconWithText(
                                  item.CompanyWarrantyDue ?? '',
                                  boldText: 'Dealer Warrenty Due: ',
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: IconWithText(
                                        item.CustomerName ?? '',
                                        icon: FontAwesome.user_large_solid,
                                        customSpace: '  ',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                    ),
                                    Padding(
                                      padding: stPaddingBottom10,
                                      child: StatusWidget(
                                        item.statusName ?? '',
                                        colorCode: item.statusColor,
                                        borderRadius: 5,
                                        alignment: Alignment.center,
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
