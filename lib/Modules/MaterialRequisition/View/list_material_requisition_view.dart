import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/MaterialRequisition/Controller/list_material_requisition_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

late MaterialRequisitionListController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;

class MaterialRequisitionListView extends StatefulWidget {
  const MaterialRequisitionListView({super.key});

  @override
  State<MaterialRequisitionListView> createState() =>
      _MaterialRequisitionListViewState();
}

class _MaterialRequisitionListViewState
    extends State<MaterialRequisitionListView> {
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
    _controller = Get.put(MaterialRequisitionListController());
    scrollController = ScrollController()..addListener(_scrollListener);

    super.initState();
  }

  @override
  void dispose() {
    Get.delete<MaterialRequisitionListController>();
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
        child: Scaffold(
      appBar: commonAppBar('Material Requisitions'),
      body: const BodyWidget(),
      extendBody: true,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: BottomAppBar(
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
              onPressed: () {
                searchBottomSheet();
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
    ));
  }
}

class BodyWidget extends StatelessWidget {
  const BodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: _controller.listMR.length,
        itemBuilder: (BuildContext context, int index) {
          var item = _controller.listMR[index];
          return InkWell(
            onTap: () async => await openView(item.Id),
            child: Card(
              elevation: 5,
              shape: stCardShape,
              margin: const EdgeInsets.fromLTRB(8, 4, 8, 4),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonOrderNoAndDateWidget(
                      orderNo: item.MaterialRequisitionPrefixNo.value,
                      orderDate: item.RequestedDate,
                    ),
                    TextWithBoldText(
                      item.OrderName,
                      boldText: item.BoldOrderName,
                      showBoldBeforeText: true,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          '${item.ApprovedBy ?? 'N/A'} ',
                          iconColor: Colors.grey,
                          iconSize: 10,
                          icon: FontAwesome.user_check_solid,
                          customSpace: '  ',
                          padding: stPaddingZero,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: header5,
                          ),
                        ),
                        StatusWidget(
                          item.StatusName,
                          colorCode: item.ColorCode,
                          borderRadius: 5,
                        ),
                      ],
                    ),
                    IconWithText(
                      item.WarehouseName,
                      iconSize: 12,
                      visible: item.WarehouseName.hasValue,
                      icon: FontAwesome.warehouse_solid,
                    ),
                    if (item.ProductLineName.hasValue)
                      Row(
                        children: [
                          IconWithText(
                            item.ProductLineName,
                            iconSize: 12,
                            customSpace: '  ',
                            icon: FontAwesome.cubes_solid,
                            padding: stPaddingZero,
                            style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          ),
                          Text(' - ${item.CategoryName.value}')
                        ],
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }

  openView(id) async {
    var kBasicInfoId = KBasicInfoId.value;
    await Get.toNamed(Routes.ViewMaterialRequisition, arguments: {'Id': id});
    KBasicInfoId.value = kBasicInfoId;
  }

  openEdit(item) async {
    var kBasicInfoId = KBasicInfoId.value;
    await Get.toNamed(Routes.EditMaterialRequisition,
        arguments: {'Id': item.Id});
    KBasicInfoId.value = kBasicInfoId;
  }
}

searchBottomSheet() async {
  RxBool isLoading = false.obs;
  var search = _controller.searchMR;

  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(5),
      child: Column(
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
                    isLoading.value = true;
                    Get.back();
                    await _controller.clearSearchData();
                    isLoading.value = false;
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
                    isLoading.value = true;
                    Get.back();
                    await _controller.search();
                    isLoading.value = false;
                  },
                  child: const Text(
                    'Search',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          Obx(
            () => Expanded(
              child: LoadingModel(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    children: [
                      CommonTextField(
                        label: 'Material Requisition # :',
                        value: search.value.MaterialReqNo ?? '',
                        onChanged: (value) {
                          search.value.MaterialReqNo = value;
                        },
                      ),
                      CommonTextField(
                        label: 'Order No/Name :',
                        value: search.value.OrderNo ?? '',
                        onChanged: (value) {
                          search.value.OrderNo = value;
                        },
                      ),
                      CommonTextField(
                        label: 'Requested By :',
                        value: search.value.Requestedby ?? '',
                        onChanged: (value) {
                          search.value.Requestedby = value;
                        },
                      ),
                      CommonDropDown(
                          label: 'Product Line',
                          value: search.value.ProductLineId,
                          dropDownElements: _controller.productLineList,
                          onChanged: (dynamic newSelectedValue) async {
                            search.value.ProductLineId = newSelectedValue.Id;
                            await _controller
                                .onChangeProductLine(newSelectedValue.Id);
                          }),
                      _controller.isPLCCSCLoading.value
                          ? const CommonDummyDropdown(
                              label: 'Customer Category')
                          : CommonDropDown(
                              label: 'Customer Category',
                              value: search.value.CategoryId,
                              dropDownElements: _controller.categoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                search.value.CategoryId = newSelectedValue.Id;
                                await _controller
                                    .onCategoryChange(newSelectedValue.Id);
                              },
                            ),
                      _controller.isPLCCSCLoading.value
                          ? const CommonDummyDropdown(
                              label: 'Customer Sub Category')
                          : CommonDropDown(
                              label: 'Customer Sub Category',
                              value: search.value.SubCategoryId,
                              dropDownElements: _controller.subCategoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                search.value.SubCategoryId =
                                    newSelectedValue.Id;
                              },
                            ),
                      CommonDropDown(
                        label: 'Status',
                        value: search.value.Status ?? '',
                        dropDownElements: _controller.statusList,
                        onChanged: (value) {
                          search.value.Status = value.Id;
                        },
                      ),
                      CommonDateTimePicker(
                        label: 'From :',
                        time: false,
                        value: search.value.FromDate,
                        lastDate: search.value.ToDate,
                        onChanged: (DateTime? newDate) {
                          search.value.FromDate = newDate;
                        },
                      ),
                      CommonDateTimePicker(
                        label: 'To :',
                        time: false,
                        value: search.value.ToDate,
                        firstDate: search.value.FromDate,
                        onChanged: (DateTime? newDate) {
                          search.value.ToDate = newDate;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
    elevation: 5,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  );
}
