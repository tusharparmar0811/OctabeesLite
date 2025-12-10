import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/Controller/edit_product_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

late ProductPageController _controller;

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  void initState() {
    _controller = Get.put(ProductPageController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Product Details'),
        body: Obx(
          () => _controller.ShowLoading.value
              ? const Center(child: CircularProgressIndicator.adaptive())
              : SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: FormBuilder(
                      key: _formKey,
                      child: Card(
                        shape: stCardShape,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(children: [
                            CommonTextField(
                              isMandatory: true,
                              label: 'Product Name',
                              value:
                                  _controller.billingProduct.value.Name ?? '',
                              onTap: () {
                                _controller.ShowProductPopup();
                              },
                              validator: (String? value) {
                                if (IsNullOrEmpty(
                                    _controller.billingProduct.value.Name)) {
                                  return 'Product Name'.tr + 'Is Required'.tr;
                                }

                                if (IsNullOrEmpty(_controller.billingProduct
                                        .value.ProductVariantId) ||
                                    IsNullOrEmpty(_controller
                                        .billingProduct.value.ProductId)) {
                                  return 'Product Name'.tr + 'Is Required'.tr;
                                }
                                return null;
                              },
                            ),
                            CommonTextField(
                              visible: kIsTextProductDescriptionEnable,
                              label: 'Description',
                              value: _controller
                                      .billingProduct.value.ItemDescription ??
                                  '',
                              onChanged: (value) {
                                _controller.billingProduct.value
                                    .ItemDescription = value;
                              },
                            ),
                            CommonTextField(
                                isMandatory: true,
                                textInputType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                label: 'Quantity',
                                value:
                                    '${_controller.billingProduct.value.NoOfUnit ?? ""}',
                                onChanged: (value) {
                                  _controller.billingProduct.value.NoOfUnit =
                                      double.tryParse(value);
                                },
                                validator: (String? value) {
                                  if (IsNullOrEmpty(value)) {
                                    return 'Quantity'.tr + 'Is Required'.tr;
                                  } else if ((double.tryParse(
                                              value ?? '0.00') ??
                                          0.00) ==
                                      0.00) {
                                    return 'Quantity'.tr +
                                        ' can not be Zero'.tr;
                                  }
                                  return null;
                                }),
                            CommonDropDown(
                              label: 'UOM',
                              dropDownElements: _controller.listOfUOM,
                              value: _controller
                                  .billingProduct.value.UnitConversionId,
                              onChanged: (dynamic newvalue) {
                                if (newvalue != null) {
                                  _controller.billingProduct.value
                                      .UnitConversionId = newvalue.Id;
                                }
                              },
                            )
                          ]),
                        ),
                      ),
                    ),
                  ),
                ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _controller.SaveBillingItem();
            }
          },
          icon: const Icon(Icons.save),
          label: const Text('Save'),
        ),
      ),
    );
  }
}
