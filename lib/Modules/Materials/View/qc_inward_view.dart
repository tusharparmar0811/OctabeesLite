import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Materials/Controller/qc_Inward_controller.dart';
import 'package:octabees/Modules/Materials/View/qc_inward_form_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/all_models.dart';

late QCInwardController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class QCListing extends StatefulWidget {
  const QCListing({super.key});

  @override
  State<QCListing> createState() => _QCListingState();
}

class _QCListingState extends State<QCListing> {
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
  void initState() {
    _controller = Get.put(QCInwardController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<QCInwardController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Qc Inward'),
        body: QCListBody(scrollController: scrollController),
        bottomNavigationBar: const QCListBottomNavigationBar(),
      ),
    );
  }
}

class QCListBottomNavigationBar extends StatelessWidget {
  const QCListBottomNavigationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      notchMargin: 5,
      shape: const CircularNotchedRectangle(),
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
            onPressed: () async {
              await openSearchBottomCard();
            },
            icon: const Icon(
              FontAwesome.magnifying_glass_solid,
              size: 20,
            ),
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

openSearchBottomCard() {
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () async {
                    Get.back();
                    _controller.clearSearch();
                  },
                  child: const Text(
                    'Clear',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () async {
                    Get.back();
                    _controller.search();
                  },
                  child: const Text(
                    'Search',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          Obx(() {
            var search = _controller.searchQCInward.value;
            return Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonTextField(
                      value: search.OrderNo,
                      label: 'PO/Bill:',
                      onChanged: (value) {
                        search.OrderNo = value;
                      },
                    ),
                    CommonTextField(
                      value: search.EntityName,
                      label: 'Vendor :',
                      onChanged: (value) {
                        search.EntityName = value;
                      },
                    ),
                    CommonTextField(
                      value: search.GRN,
                      textInputType: TextInputType.number,
                      label: 'GRN :',
                      onChanged: (value) {
                        search.GRN = value;
                      },
                    ),
                    CommonTextField(
                      value: search.Product,
                      label: 'Product :',
                      onChanged: (value) {
                        search.Product = value;
                      },
                    ),
                    CommonDropDownUsingStringList(
                      label: 'Status',
                      dropDownElements: const [
                        'Pending',
                        'In-Process',
                        'Completed'
                      ],
                      value: search.Status,
                      onChanged: (String? value) {
                        search.Status = value;
                      },
                    )
                  ],
                ),
              ),
            );
          })
        ],
      ),
    ),
    elevation: 5,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      ),
    ),
  );
}

class QCListBody extends StatelessWidget {
  const QCListBody({
    super.key,
    required this.scrollController,
  });
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.qcList.isEmpty) {
        return const Center(child: Text('No Records Found'));
      }
      return RefreshIndicator(
        onRefresh: () async {
          await _controller.search();
        },
        child: ListView.builder(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          controller: scrollController,
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: _controller.qcList.length,
          itemBuilder: (BuildContext context, int index) {
            if ((lazyLoadOn && index == _controller.qcList.length)) {
              return Center(
                  child: Container(
                margin: const EdgeInsets.all(10),
                child: const CircularProgressIndicator.adaptive(),
              ));
            } else {
              return QCListItemBuilder(item: _controller.qcList[index]);
            }
          },
        ),
      );
    });
  }
}

class QCListItemBuilder extends StatelessWidget {
  const QCListItemBuilder({
    super.key,
    required this.item,
  });
  final QcInwardDatatableList item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () async {
        // await _controller.getQCListing(refetchIndex: index);
        _controller.selectedQCitem = item;
        openActionBottomSheet();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 2, 10, 2),
        child: Card(
          shape: stCardShape,
          elevation: 10,
          color: Colors.white,
          child: Container(
            margin: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonOrderNoAndDateWidget(
                  orderNo: item.OrderNumber,
                  orderDateString: item.OrderDate,
                ),
                Text(item.Vendor ?? '', style: stHeader1),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWithBoldText('GRN: ',
                        boldText: item.InvoiceNumber.value),
                    StatusWidget(item.Status, colorCode: item.colorCode),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWithBoldText(
                        'Qty:',
                        boldText:
                            '${item.Qty.toStringAsFixed(item.UOMDecimalPoint)} ${item.Uom.string}',
                      ),
                      TextWithBoldText(
                        'GRN Qty:',
                        boldText:
                            '${item.GRNQty.toStringAsFixed(item.UOMDecimalPoint)} ${item.Uom.string}',
                        boldStyle: const TextStyle(
                            color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWithBoldText(
                        'Passed Qty:',
                        // style: const TextStyle(color: Colors.green),
                        boldStyle: const TextStyle(
                            color: Colors.green, fontWeight: FontWeight.bold),
                        boldText:
                            '${item.PassedQty.toStringAsFixed(item.UOMDecimalPoint)} ${item.Uom.string}',
                      ),
                      TextWithBoldText(
                        'Failed Qty:',
                        // style: const TextStyle(color: Colors.redAccent),
                        boldText:
                            '${item.FailedQty.toStringAsFixed(item.UOMDecimalPoint)} ${item.Uom.string}',
                        boldStyle: const TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                IconWithText(
                  item.ProductVariantName ?? '',
                  padding: EdgeInsets.zero,
                  visible: item.ProductVariantName.hasValue,
                  icon: FontAwesome.cube_solid,
                  maxLine: 2,
                  showOverflow: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

openActionBottomSheet() {
  if ((hasRights('QCINWARD_BASIC_INFO', 'VIEW') ||
          hasRights('QCINWARD_BASIC_INFO', 'EDIT') ||
          hasRole('Administrator')) &&
      (isModuleVisible('QCINWARD_BASIC_INFO'))) {
    var showform = (_controller.selectedQCitem.TemplateId.hasValue &&
        _controller.selectedQCitem.Status == 'Completed');
    return Get.bottomSheet(
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CommonCardWithLeadingIcon(
              onTap: () async {
                if (Get.isBottomSheetOpen ?? false) {
                  Get.back();
                }
                var map = {
                  'QCFormId': _controller.selectedQCitem.QcFormId,
                  'Quantity': _controller.selectedQCitem.Qty,
                  'selectedQCItem': _controller.selectedQCitem.toJson(),
                };
                await Get.to(() => const QCForm(), arguments: map);
                KIsLoading.value = true;
                await _controller.clearSearch();
                KIsLoading.value = false;
              },
              text: 'QC Form',
              icon: FontAwesome.file_arrow_down_solid,
              iconColor: Colors.blue,
              setpratorColor: Colors.blueGrey,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            CommonCardWithLeadingIcon(
              onTap: () async {
                if (Get.isBottomSheetOpen ?? false) {
                  Get.back();
                }
                await _controller
                    .getQcHistoryById(_controller.selectedQCitem.Id.value);
                await openHistoryBottomSheet(
                    _controller.selectedQCitem.UOMDecimalPoint.value);
              },
              text: 'History',
              icon: Icons.history_outlined,
              iconColor: Colors.blue,
              setpratorColor: Colors.blueGrey,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (showform)
              CommonCardWithLeadingIcon(
                onTap: () async {
                  if (Get.isBottomSheetOpen ?? false) {
                    Get.back();
                  }
                  kOrderType = 'QcInward';
                  await getViewFeedbackbyId(
                    id: _controller.selectedQCitem.InventoryAdjustmentId.value,
                    param_1: _controller.selectedQCitem.TemplateId.value,
                    param_2: _controller.selectedQCitem.QcFormId.value,
                    convertId: _controller.selectedQCitem.Id.value,
                  );
                  kOrderType = '';
                },
                text: 'View QC Form',
                icon: FontAwesome.download_solid,
                iconColor: Colors.blue,
                setpratorColor: Colors.blueGrey,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            const SizedBox(
              height: 50,
            )
          ],
        ),
      ),
      elevation: 5,
      enableDrag: true,
      // barrierColor: Colors.black.withOpacity(0.1),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
    );
  }
}

openHistoryBottomSheet(int decimalUOM) {
  Get.bottomSheet(
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Card(
          elevation: 5,
          shape: stCardShape,
          color: Colors.white,
          margin: const EdgeInsets.all(10.0),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(10.0),
            child: const Text(
              'History',
              style: stHeader1,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: _controller.historyList.length,
            itemBuilder: (BuildContext context, int index) {
              var item = _controller.historyList[index];
              return Card(
                elevation: 5,
                shape: stCardShape,
                margin: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconWithText(
                            item.QCBy,
                            padding: const EdgeInsets.only(bottom: 5.0),
                            icon: Icons.person,
                            iconSize: 20,
                            style: const TextStyle(
                                fontSize: header4, color: Colors.black),
                          ),
                          IconWithText(
                            item.UpdatedDate,
                            padding: const EdgeInsets.only(bottom: 5.0),
                            icon: FontAwesome.calendar_days,
                            style: const TextStyle(
                                fontSize: header4, color: Colors.black),
                          ),
                        ],
                      ),
                      Padding(
                        padding: stPaddingBottom10,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWithBoldText(
                              'Status: ',
                              boldText: item.Status,
                            ),
                            TextWithBoldText(
                              'Qc Qty: ',
                              boldText: item.QcQty.toStringAsFixed(decimalUOM),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: stPaddingBottom10,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWithBoldText(
                              'Passed Qty: ',
                              boldText:
                                  item.PassedQty.toStringAsFixed(decimalUOM),
                              boldStyle: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold),
                            ),
                            TextWithBoldText(
                              'Failed Qty: ',
                              boldText:
                                  item.FailedQty.toStringAsFixed(decimalUOM),
                              boldStyle: const TextStyle(
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
