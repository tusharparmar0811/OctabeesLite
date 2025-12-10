import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/MaterialRequisition/Controller/view_material_requisition_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

late MaterialRequisitionViewController _controller;

class ViewMaterialRequisition extends StatefulWidget {
  const ViewMaterialRequisition({super.key});

  @override
  State<ViewMaterialRequisition> createState() =>
      _ViewMaterialRequisitionState();
}

class _ViewMaterialRequisitionState extends State<ViewMaterialRequisition> {
  @override
  void initState() {
    _controller = Get.put(MaterialRequisitionViewController());
    super.initState();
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
    return SingleChildScrollView(
      child: Column(
        children: [
          const MRDetails(),
          Card(
            shape: stCardShapeMini,
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Container(
              padding: const EdgeInsets.all(10),
              child: const SizedBox(
                width: double.maxFinite,
                child: Text(
                  'Products',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
            ),
          ),
          const ProductDetails()
        ],
      ),
    );
  }
}

class MRDetails extends StatelessWidget {
  const MRDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var mr = _controller.materialrequisition.value;
      return SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Card(
          margin: const EdgeInsets.all(8.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonOrderNoAndDateWidget(
                  orderNo: mr.MaterialRequisitionPrefixNo,
                  orderDate: mr.RequiredOn,
                ),
                IconWithText(
                  mr.OrderName,
                  icon: FontAwesome.database_solid,
                  iconSize: 14,
                  visible: mr.OrderName.hasValue,
                ),
                Padding(
                  padding: stPaddingBottom8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: IconWithText(
                          mr.CreatedBy,
                          icon: FontAwesome.database_solid,
                          iconSize: 14,
                          padding: stPaddingZero,
                        ),
                      ),
                      StatusWidget(
                        mr.StatusName,
                        colorCode: mr.ColorCode,
                        borderRadius: 5,
                      )
                    ],
                  ),
                ),
                CommonAddressWidget(
                  fullAddress: mr.ProjectBillingAddress,
                ),
                CommonAddressWidget(
                  fullAddress: mr.ProjectShippingAddress,
                  addressIcon: Icons.local_shipping,
                ),
                IconWithText(
                  mr.MRType,
                  icon: Icons.integration_instructions,
                  visible: mr.MRType.hasValue,
                ),
                IconWithText(
                  getFormatedProductLineCategoryName(
                    mr.ProductLineName,
                    mr.CategoryName,
                    mr.SubCategoryName,
                  ),
                  customSpace: '  ',
                  icon: FontAwesome.cubes_solid,
                ),
                IconWithText(
                  mr.Remark,
                  icon: Icons.chat,
                  visible: mr.Remark.hasValue,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: _controller.productList.length,
        itemBuilder: (BuildContext context, int index) {
          var item = _controller.productList[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.ProductName.value,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWithBoldText(
                          'Requested Qty :',
                          boldText:
                              '${item.Quantity.toStringAsFixed(item.UOMDecimalPoint)} ${item.UnitConversionUOM}',
                        ),
                        IconWithText(
                          'PR Qty : ',
                          visible: isModuleVisible('PURCHASEREQUISITION_BASIC'),
                          showBoldAfterText: true,
                          icon: FontAwesome.check_solid,
                          iconColor: Colors.green,
                          visibleIcon:
                              _controller.showCheckMark == 'ApprovedPRQty',
                          boldText:
                              '${item.ApprovedPRQuantity.toStringAsFixed(item.UOMDecimalPoint)} ${item.UnitConversionUOM}',
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          'Dispatch Qty : ',
                          showBoldAfterText: true,
                          icon: FontAwesome.check_solid,
                          iconColor: Colors.green,
                          visibleIcon: _controller.showCheckMark ==
                              'ApprovedDispatchQty',
                          boldText:
                              '${item.ApprovedQuantity.toStringAsFixed(item.UOMDecimalPoint)} ${item.UnitConversionUOM}',
                        ),
                        IconWithText(
                          'MO Qty : ',
                          visible: isModuleVisible('MANUFACTURINGORDER_BASIC'),
                          showBoldAfterText: true,
                          icon: FontAwesome.check_solid,
                          iconColor: Colors.green,
                          visibleIcon:
                              _controller.showCheckMark == 'ApprovedMOQty',
                          boldText:
                              '${item.ApprovedMOQuantity.toStringAsFixed(item.UOMDecimalPoint)} ${item.UnitConversionUOM}',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
