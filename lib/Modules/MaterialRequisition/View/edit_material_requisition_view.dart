import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/MaterialRequisition/Controller/edit_material_requisition_controller.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

late EditMaterialRequisitionController _controller;

class EditMaterialRequisition extends StatefulWidget {
  const EditMaterialRequisition({super.key});

  @override
  State<EditMaterialRequisition> createState() =>
      _EditMaterialRequisitionState();
}

class _EditMaterialRequisitionState extends State<EditMaterialRequisition> {
  @override
  void initState() {
    _controller = Get.put(EditMaterialRequisitionController());

    super.initState();
  }

  @override
  void dispose() {
    Get.delete<EditMaterialRequisitionController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
        child: Scaffold(
      appBar: commonAppBar('Material Requisition'),
      body: const BodyWidget(),
    ));
  }
}

class BodyWidget extends StatelessWidget {
  const BodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var mr = _controller.materialrequisition.value;
      if (_controller.initLoading.value) {
        return const SizedBox.shrink();
      } else {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      CommonDropDown(
                        label: 'Status',
                        value: mr.Status,
                        dropDownElements: _controller.statusList,
                        onChanged: (newvalue) {},
                      ),
                      CommonDateTimePicker(
                        label: 'Required On',
                        time: false,
                        value: mr.RequiredOn,
                        onChanged: (DateTime? newdate) {
                          mr.RequiredOn = newdate;
                        },
                      ),
                      CommonDropDown(
                          label: 'Product Line',
                          value: mr.ProductLineId,
                          dropDownElements: _controller.productLineList,
                          onChanged: (dynamic newSelectedValue) async {
                            mr.ProductLineId = newSelectedValue.Id;
                            await _controller
                                .onChangeProductLine(newSelectedValue.Id);
                          }),
                      _controller.isPLCCSCLoading.value
                          ? const CommonDummyDropdown(
                              label: 'Customer Category')
                          : CommonDropDown(
                              label: 'Customer Category',
                              value: mr.CategoryId,
                              dropDownElements: _controller.categoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                mr.CategoryId = newSelectedValue.Id;
                                await _controller
                                    .onCategoryChange(newSelectedValue.Id);
                              },
                            ),
                      _controller.isPLCCSCLoading.value
                          ? const CommonDummyDropdown(
                              label: 'Customer Sub Category')
                          : CommonDropDown(
                              label: 'Customer Sub Category',
                              value: mr.SubCategoryId,
                              dropDownElements: _controller.subCategoryList,
                              onChanged: (dynamic newSelectedValue) async {
                                mr.SubCategoryId = newSelectedValue.Id;
                              },
                            ),
                      CommonTextField(
                        label: 'Remark',
                        maxLine: 3,
                        value: mr.Remark,
                        onChanged: (v) {
                          mr.Remark = v;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            CommonDropDown(
                              label: 'Warehouse',
                              value: mr.WarehouseId,
                              dropDownElements: _controller.warehouseList,
                              onChanged: (newvalue) async {
                                mr.WarehouseId = newvalue.Id;
                                await _controller.getLocation(true);
                              },
                            ),
                            _controller.updateLocation.value
                                ? const CommonDummyDropdown(label: 'Location')
                                : CommonDropDown(
                                    label: 'Location',
                                    value: mr.WarehouseLocationId,
                                    dropDownElements: _controller.locationList,
                                    onChanged: (newvalue) {
                                      mr.WarehouseLocationId = newvalue.Id;
                                    },
                                  ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const BuildProductList()
            ],
          ),
        );
      }
    });
  }
}

class BuildProductList extends StatefulWidget {
  const BuildProductList({super.key});

  @override
  State<BuildProductList> createState() => _BuildProductListState();
}

class _BuildProductListState extends State<BuildProductList> {
  @override
  Widget build(BuildContext context) {
    return const CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      header: 'Products',
      showAddButton: true,
    );
  }
}
