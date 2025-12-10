import 'dart:async';
import 'dart:developer';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Modules/ProductSerial/scan_product_controller.dart';

import '../../all_models.dart';

late ScanProductController _controller;

class DispatchedList extends StatefulWidget {
  const DispatchedList({super.key});

  @override
  State<DispatchedList> createState() => _DispatchedListState();
}

class _DispatchedListState extends State<DispatchedList> {
  @override
  void initState() {
    _controller = Get.put(ScanProductController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Dispatched List'),
        body: const BodyWidget(),
      ),
    );
  }
}

class BodyWidget extends StatelessWidget {
  const BodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.deliveryChalanList.isEmpty) {
        return const Center(child: Text('No Records Found'));
      } else {
        return Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            ListView.builder(
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              itemCount: _controller.deliveryChalanList.length,
              itemBuilder: (BuildContext context, int index) {
                var item = _controller.deliveryChalanList[index];
                return GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () async {
                    await _controller.getInventoryById(item.Id ?? '');
                    _controller.searchTextController.text = '';
                    _controller.productSerialList.clear();

                    await Get.to(() => const SearchInProductList());
                  },
                  child: Card(
                    elevation: 5,
                    shape: stCardShapeMini,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonOrderNoAndDateWidget(
                            orderNo:
                                '${item.ReceiptNumber ?? ""}${item.InventoryNo ?? ""}',
                            orderDateString: item.InventoryDate,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: IconWithText(
                                  item.DriverName,
                                  icon: FontAwesome.car_solid,
                                ),
                              ),
                              StatusWidget(
                                item.Status ?? '',
                                borderRadius: 5,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      }
    });
  }
}

checkresultAndProceed(InventoryHistory? productVarientDetails) async {
  KIsLoading.value = true;
  if (productVarientDetails != null) {
    _controller.searchTextController.text = productVarientDetails.Label ?? '';
    _controller.selectedCategoryId =
        productVarientDetails.ProductCategory ?? '';
    _controller.selectedProductId =
        productVarientDetails.ProductVariantId ?? '';
    await _controller.getProductSerialNoById();
  }
  FocusManager.instance.primaryFocus?.unfocus();
  KIsLoading.value = false;
}

class ProductSerialList extends StatefulWidget {
  const ProductSerialList({super.key});

  @override
  State<ProductSerialList> createState() => _ProductSerialListState();
}

class _ProductSerialListState extends State<ProductSerialList> {
  RxBool palletWiseEntries = false.obs;
  int totalLength = 0;

  @override
  void initState() {
    bool isControllerInitialize = Get.isRegistered<ScanProductController>();
    if (!isControllerInitialize) {
      _controller = Get.put(ScanProductController());
    }

    super.initState();
  }

  @override
  void dispose() {
    palletWiseEntries.value = false;
    super.dispose();
  }

  getconfirmation() {
    showAlertDialog(
      'Confirmation',
      'Every pallet that was added will be removed.\n Are You sure want to continue?',
      confirmText: 'Continue',
      confirmColor: Colors.red,
      cancelText: 'Back',
      onConfirm: () {
        Get.back();
        _controller.palletGroupList = [];
        _controller.selectedGroupToShow = null;
        _controller.selectedPageNo.value = 0;
        palletWiseEntries.value = false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_controller.selectedPageNo.value == 3) {
          getconfirmation();
          return false;
        } else if (_controller.selectedPageNo.value != 0) {
          if (_controller.selectedPageNo.value == 1) {
            getconfirmation();
            return false;
          }
          _controller.selectedPageNo.value =
              _controller.selectedPageNo.value - 1;

          if (_controller.selectedPageNo.value == 0) {
            palletWiseEntries.value = false;
          }
          return false;
        }
        return true;
      },
      child: LoadingModel(
        child: Scaffold(
          appBar: commonAppBar('Product Serials'),
          bottomNavigationBar:
              Obx(() => BottomNavigationBar(show: palletWiseEntries.isFalse)),
          resizeToAvoidBottomInset: true,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.miniStartDocked,
          floatingActionButton: Obx(() {
            if (palletWiseEntries.isFalse) {
              return FloatingActionButton(
                // icon: const Text(
                //   'Save',
                //   style: TextStyle(
                //     color: Colors.white,
                //     fontWeight: FontWeight.bold,
                //     fontSize: 15,
                //   ),
                // ),
                child: const Icon(Icons.save),
                onPressed: () async {
                  if (palletWiseEntries.isFalse) {
                    await _controller.checkDuplicateNSave();
                  }
                },
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
          body: Column(
            children: [
              Obx(
                () => Visibility(
                  visible: _controller.action == 'Add',
                  child: Card(
                    elevation: 5,
                    shape: stCardShapeMini,
                    margin: const EdgeInsets.all(10),
                    child: SwitchListTile.adaptive(
                        value: palletWiseEntries.value,
                        onChanged: (check) {
                          if (check) {
                            _controller.selectedPageNo.value = 1;
                            palletWiseEntries.value = true;
                            _controller.palletGroupList = [];
                            _controller.selectedGroupToShow = null;
                          } else {
                            showAlertDialog('Confirmation',
                                'Every pallet that was added will be removed.\n Are You sure want to continue?',
                                confirmText: 'Continue',
                                confirmColor: Colors.red,
                                cancelText: 'Back', onConfirm: () {
                              Get.back();
                              _controller.palletGroupList = [];
                              _controller.selectedGroupToShow = null;
                              _controller.selectedPageNo.value = 0;
                              palletWiseEntries.value = false;
                            });
                          }
                        },
                        title: const Text('Pallet Wise#')),
                  ),
                ),
              ),
              Obx(
                () => Card(
                  elevation: 5,
                  shape: stCardShapeMini,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: _controller.isFromInventory.value
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: IconWithText(
                                  _controller.searchTextController.text,
                                  padding: stPaddingZero,
                                  icon: FontAwesome.cube_solid,
                                  iconSize: 18,
                                  customSpace: '  ',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (palletWiseEntries.value)
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: Text(
                                    '$totalLength ${_controller.selectedProductUnitString}',
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                )
                            ],
                          )
                        : CommonTextField(
                            autoFocus: true,
                            debounce: true,
                            controller: _controller.searchTextController,
                            onTap: () async {
                              Get.back();
                              // InventoryHistory? productVarientDetails =
                              //     await Get.off(() => const SearchInProductList());
                              // await checkresultAndProceed(productVarientDetails);
                            },
                            decoration: InputDecoration(
                              hintText: 'Select Product',
                              suffixIcon: IconButton(
                                onPressed: () {
                                  _controller.searchTextController.text = '';
                                  _controller.productSerialList.clear();
                                },
                                icon: Icon(
                                  FontAwesome.xmark_solid,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ),
                          ),
                  ),
                ),
              ),
              if (!KIsLoading.value == true)
                Obx(
                  () {
                    totalLength = _controller.editCaseEmptySerialList.length;
                    int alreadyReceivedQuantity = 0;
                    if (_controller.palletGroupList.isNotEmpty) {
                      alreadyReceivedQuantity = _controller.palletGroupList
                          .map((e) => e.GroupQuantity)
                          .reduce((a, b) => a + b);
                    }
                    if (palletWiseEntries.value == false &&
                        _controller.selectedPageNo.value == 0) {
                      return const ProductSerialListing();
                    } else {
                      if (_controller.selectedPageNo.value == 1) {
                        return WarpCardWidget(
                          child: PalletWiseSerial(
                            totalLength: totalLength - alreadyReceivedQuantity,
                            group: _controller.selectedGroupToShow,
                          ),
                        );
                      } else if (_controller.selectedPageNo.value == 2) {
                        return WarpCardWidget(
                          child: ScanSerialPalletWise(
                            selectedGroup: _controller.selectedGroupToShow!,
                          ),
                        );
                      } else if (_controller.selectedPageNo.value == 3) {
                        return const WarpCardWidget(
                            child: CompletePalletListing());
                      } else {
                        return const SizedBox.shrink();
                      }
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class WarpCardWidget extends StatelessWidget {
  const WarpCardWidget({
    super.key,
    required this.child,
  });
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        shape: stCardShape,
        elevation: 5,
        margin: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
        child: Padding(padding: const EdgeInsets.all(10.0), child: child),
      ),
    );
  }
}

class ScanSerialPalletWise extends StatefulWidget {
  const ScanSerialPalletWise({
    super.key,
    required this.selectedGroup,
  });

  final PalletWiseGroup selectedGroup;

  @override
  State<ScanSerialPalletWise> createState() => _ScanSerialPalletWiseState();
}

class _ScanSerialPalletWiseState extends State<ScanSerialPalletWise> {
  TextEditingController textController = TextEditingController();
  List<String> serialNoList = [];
  @override
  void initState() {
    log('Screen 2 Scan Serial# Visited');
    serialNoList = widget.selectedGroup.SerialNoList;
    super.initState();
  }

  @override
  void dispose() {
    log('Screen 2 Scan Serial# Disposed');
    super.dispose();
  }

  checkNAdd() {
    String serialNo = textController.text;
    if (serialNo.isNotEmpty) {
      if (widget.selectedGroup.GroupQuantity > serialNoList.length) {
        if (!_controller.allSerialNo.contains(serialNo)) {
          setState(() {
            serialNoList.add(serialNo);
            _controller.allSerialNo.add(serialNo);
            textController.text = '';
          });
        }
      } else {
        showToastMessage('Pallet Quantity Fullfilled', Type: 5);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShowPalletWithQtyRow(
            item: widget.selectedGroup, palletPrefix: 'Pallet # :'),
        Expanded(
          child: CreateASidebySideList(
            serialNoList: serialNoList,
            onDeleteCallBack: (int index) {
              setState(() {
                serialNoList.removeAt(index);
              });
            },
          ),
        ),
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      autovalidateMode: AutovalidateMode.always,
                      autofocus: true,
                      controller: textController,
                      decoration: const InputDecoration(hintText: 'Serial #'),
                      onFieldSubmitted: (String value) => checkNAdd(),
                      validator: (value) {
                        if (_controller.allSerialNo.contains(value)) {
                          return 'Already added to Same Or Other Pallet';
                        }
                        return null;
                      },
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, size: 30),
                    onPressed: () => checkNAdd(),
                  ),
                  IconButton(
                    icon: const Icon(BoxIcons.bx_barcode_reader, size: 30),
                    onPressed: () async {
                      String? scannedResult = await _controller.scanBarcode();
                      textController.text = scannedResult.value;
                      checkNAdd();
                    },
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                    onPressed: () {
                      _controller.selectedPageNo.value = 1;
                      _controller.selectedGroupToShow = null;
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Pallet')),
                ElevatedButton.icon(
                    onPressed: () {
                      _controller.selectedPageNo.value = 3;
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Complete')),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class ProductSerialListing extends StatelessWidget {
  const ProductSerialListing({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.loadingSerialNo.value == true ||
          KIsLoading.value == true) {
        return const CircularProgressIndicator.adaptive();
      } else if (_controller.productSerialList.isEmpty) {
        return const Center(child: Text('No Records Found'));
      } else {
        return WarpCardWidget(
          child: Padding(
            padding: stPaddingBottom20,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _controller.productSerialList.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                var item = _controller.productSerialList[index];
                var serialNoController =
                    TextEditingController(text: item.ProductSerialNo);
                var palletController = TextEditingController(text: item.Pallet);
                return ListTile(
                  minVerticalPadding: 0,
                  leading: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  contentPadding: stPaddingZero,
                  title: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: palletController,
                          decoration:
                              const InputDecoration(hintText: 'Pallet No.'),
                          onChanged: (value) {
                            item.Pallet = value;
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: TextField(
                          controller: serialNoController,
                          decoration: const InputDecoration(
                            hintText: 'Serial No.',
                          ),
                          onChanged: (value) {
                            item.ProductSerialNo = value;
                          },
                        ),
                      ),
                    ],
                  ),
                  isThreeLine: false,
                  subtitle: IconWithText(
                    item.BatchNo.value,
                    iconColor: Colors.grey,
                    icon: FontAwesome.database_solid,
                    padding: const EdgeInsets.only(top: 5),
                  ),
                  trailing: GestureDetector(
                    child: const Icon(Icons.qr_code_scanner_rounded),
                    onTap: () async {
                      String? scannedResult = await _controller.scanBarcode();
                      if (scannedResult != null) {
                        item.ProductSerialNo = scannedResult;
                        serialNoController.text = scannedResult;
                      }
                    },
                  ),
                  horizontalTitleGap: 0,
                  minLeadingWidth: 30,
                );
              },
            ),
          ),
        );
      }
    });
  }
}

class PalletWiseSerial extends StatefulWidget {
  const PalletWiseSerial({
    super.key,
    required this.totalLength,
    this.group,
  });
  final int totalLength;
  final PalletWiseGroup? group;
  @override
  State<PalletWiseSerial> createState() => _PalletWiseSerialState();
}

class _PalletWiseSerialState extends State<PalletWiseSerial> {
  TextEditingController textController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  final formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    log('Screen 1 Add Pallet With Qty Visited');

    if (widget.group == null) {
      quantityController.text = '${widget.totalLength}';
    } else {
      var selectedGroup = widget.group!;
      quantityController.text = selectedGroup.GroupQuantity.string;
      textController.text = selectedGroup.GroupName.string;
    }
    super.initState();
  }

  @override
  void dispose() {
    log('Screen 1 Add Pallet With Qty Disposed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: formKey,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 50),
              child: Text(
                'Add Pallet #',
                style: TextStyle(fontSize: 25),
              ),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                      autofocus: true,
                      controller: textController,
                      decoration: const InputDecoration(hintText: 'Pallet #'),
                      validator: (String? value) {
                        if (value.isEmpty) {
                          return 'Pallet Is Required';
                        }
                        return null;
                      }),
                ),
                IconButton(
                  icon: const Icon(BoxIcons.bx_barcode_reader, size: 30),
                  onPressed: () async {
                    String? scannedResult = await _controller.scanBarcode();
                    textController.text = scannedResult.value;
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            CommonTextField(
              controller: quantityController,
              hintText: 'Quantity',
              isMandatory: true,
              textInputType: TextInputType.number,
              validator: (String? value) {
                if (value.isEmpty) {
                  return 'Quantity is Required';
                } else if (value == '0') {
                  return 'Quantity Should Not Be Zero';
                } else {
                  if (widget.group == null) {
                    if (value.toInt() > widget.totalLength) {
                      return 'Added quantity should be less than Product\'s total quantity';
                    }
                  } else {
                    if (value.toInt() > widget.group!.GroupQuantity &&
                        value.toInt() > widget.totalLength) {
                      return 'Added quantity should be less than Product\'s total quantity';
                    }
                  }
                }
                return null;
              },
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                    onPressed: () {
                      _controller.selectedPageNo.value = 3;
                    },
                    icon: const Icon(
                      FontAwesome.list_check_solid,
                      size: 16,
                    ),
                    label: const Text('Show Pallets')),
                ElevatedButton.icon(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        if (widget.group != null) {
                          var updateEntry = _controller.palletGroupList
                              .firstWhere((element) =>
                                  element.Index == widget.group!.Index);
                          updateEntry.GroupName = textController.text;
                          updateEntry.GroupQuantity =
                              quantityController.text.toInt();
                        } else {
                          var item = PalletWiseGroup();
                          item.GroupName = textController.text;
                          item.GroupQuantity = quantityController.text.toInt();
                          item.Index = _controller.palletGroupList.length + 1;
                          _controller.palletGroupList.add(item);
                          _controller.selectedGroupToShow = item;
                        }
                        _controller.selectedPageNo.value = 2;
                      }
                    },
                    icon: const Icon(Icons.navigate_next_outlined),
                    label: const Text('Next Step')),
              ],
            ),
            if (widget.group != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                      style:
                          ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () {
                        showAlertDialog(
                          'Confirmation',
                          'Deleting a pallet will also remove the associated serial numbers for that pallet',
                          confirmText: 'Delete',
                          confirmColor: Colors.red,
                          onConfirm: () {
                            _controller.palletGroupList.remove(widget.group);
                            _controller.selectedPageNo.value = 3;
                            Get.back();
                          },
                        );
                      },
                      icon: const Icon(Icons.delete),
                      label: const Text('Delete Pallet')),
                  // ElevatedButton.icon(
                  //     onPressed: () {
                  //       if (widget.group != null) {
                  //         var updateEntry = _controller.palletGroupList
                  //             .firstWhere((element) =>
                  //                 element.Index == widget.group!.Index);
                  //         updateEntry.GroupName = textController.text;
                  //         updateEntry.GroupQuantity =
                  //             quantityController.text.toInt();
                  //       }
                  //       _controller.selectedPageNo.value = 3;
                  //     },
                  //     icon: const Icon(Icons.save),
                  //     label: const Text('Update Pallet')),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class BottomNavigationBar extends StatelessWidget {
  const BottomNavigationBar({
    super.key,
    required this.show,
  });
  final bool show;

  @override
  Widget build(BuildContext context) {
    if (!show) {
      return const SizedBox.shrink();
    } else {
      return BottomAppBar(
        notchMargin: 5,
        shape: const CircularNotchedRectangle(),
        color: Colors.blue,
        height: kMinInteractiveDimensionCupertino,
        child: GestureDetector(
          onTap: () async {
            showManualAddSheet();
          },
          child: const Center(
              child: Padding(
            padding: EdgeInsets.only(left: 50),
            child: IconWithText(
              'MANUAL ADD',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              icon: FontAwesome.plus_solid,
              iconColor: Colors.white,
              padding: stPaddingZero,
            ),
          )),
        ),
      );
    }
  }
}

class SearchInProductList extends StatefulWidget {
  const SearchInProductList({super.key});

  @override
  State<SearchInProductList> createState() => _SearchInProductListState();
}

class _SearchInProductListState extends State<SearchInProductList> {
  var searchProductList = <InventoryHistory>[].obs;
  final projectTextController = TextEditingController().obs;
  @override
  void initState() {
    searchProductList.value = _controller.productList.toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Search Product', bottom: searchWidget()),
        body: Obx(() {
          return ListView.builder(
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            itemCount: searchProductList.length,
            itemBuilder: (BuildContext context, int index) {
              var item = searchProductList[index];
              return GestureDetector(
                onTap: () async {
                  await checkresultAndProceed(item);
                  await Get.to(() => const ProductSerialList());
                },
                child: Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  shape: stCardShapeMini,
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: IconWithText(
                            item.Label ?? '',
                            icon: FontAwesome.cubes_solid,
                            padding: stPaddingZero,
                            customSpace: '  ',
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        if (_controller.routingLocation == 'ProjectViewSerial')
                          IconWithText(
                            '${(item.ReceiveQuantity ?? item.Adjustment ?? 0).toStringAsFixed(item.UOMDecimalPoint ?? 2)} ${item.UnitConversionUOM ?? ""}',
                            boldText: 'Qty. ',
                            padding: stPaddingZero,
                          )
                        else
                          IconWithText(
                            ' ${(item.NoOfUnit ?? item.Adjustment ?? 0).toStringAsFixed(item.UOMDecimalPoint ?? 2)} ${item.UnitConversionUOM ?? ""}',
                            boldText: 'Qty. ',
                            padding: stPaddingZero,
                          )
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget searchWidget() {
    RxBool showClearSearch = false.obs;
    Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          autofocus: true,
          controller: projectTextController.value,
          maxLines: 1,
          style: TextStyle(fontSize: 15, color: Colors.grey[600]),
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            // filled: true,
            hintText: 'Search Using 3 characters',
            prefixIcon: Icon(
              FontAwesome.magnifying_glass_solid,
              color: Colors.grey[500],
              size: 15,
            ),
            suffixIcon: (showClearSearch.isFalse)
                ? null
                : IconButton(
                    onPressed: () {
                      showClearSearch.value = false;
                      searchProductList.value =
                          _controller.productList.toList();
                      projectTextController.value.text = '';
                    },
                    icon: Icon(
                      FontAwesome.xmark_solid,
                      color: Colors.grey[500],
                    ),
                  ),
          ),
          onChanged: (textValue) {
            showClearSearch.value = true;
            const duration = Duration(milliseconds: 800);
            searchOnStoppedTyping.cancel();
            searchOnStoppedTyping = Timer(duration, () {
              searchProductList.value = _controller.productList
                  .where((p0) =>
                      (p0.Label ?? '').toLowerCase().contains(textValue) ||
                      (p0.Name ?? '').toLowerCase().contains(textValue))
                  .toList();
            });
          },
        ),
      );
    });
  }
}

showManualAddSheet() {
  final formKey = GlobalKey<FormBuilderState>();
  return Get.bottomSheet(
      SizedBox(
        height: Get.height / 1.7,
        child: Card(
          elevation: 5,
          shape: stCardShape,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FormBuilder(
                key: formKey,
                child: Obx(() {
                  return Column(
                    children: [
                      CommonTextField(
                        label: 'Pallet #',
                        value: _controller.generateSerial.value.Pallet.value,
                        onChanged: (String value) {
                          _controller.generateSerial.value.Pallet = value;
                        },
                      ),
                      CommonTextField(
                        label: 'Serial Prefix',
                        value: _controller.generateSerial.value.Prefix.value,
                        onChanged: (String value) {
                          _controller.generateSerial.value.Prefix = value;
                        },
                      ),
                      CommonTextField(
                        label: 'Serial No Start',
                        value:
                            '${_controller.generateSerial.value.Start ?? ''}',
                        textInputType: TextInputType.number,
                        onChanged: (String value) {
                          if (value.hasValue) {
                            _controller.generateSerial.value.Start =
                                value.toInt();
                          }
                        },
                        isMandatory: true,
                        validator: (String? value) {
                          if (_controller.generateSerial.value.Start == null) {
                            return 'Start No Is Required';
                          }
                          if (value.hasValue &&
                              int.tryParse(value ?? '') == null) {
                            return 'Please enter a number';
                          }
                          return null;
                        },
                      ),
                      CommonTextField(
                        label: 'Serial No End',
                        textInputType: TextInputType.number,
                        value: '${_controller.generateSerial.value.End ?? ''}',
                        onChanged: (String value) {
                          if (value.hasValue) {
                            _controller.generateSerial.value.End =
                                value.toInt();
                          }
                        },
                        directValidate: true,
                        validator: (String? value) {
                          if (value.hasValue &&
                              int.tryParse(value ?? '') == null) {
                            return 'Please enter a number';
                          }
                          return null;
                        },
                      ),
                      CommonTextField(
                        label: 'Padding',
                        textInputType: TextInputType.number,
                        value:
                            '${_controller.generateSerial.value.Padding ?? ''}',
                        onChanged: (String value) {
                          if (value.hasValue) {
                            _controller.generateSerial.value.Padding =
                                value.toInt();
                          }
                        },
                        directValidate: true,
                        validator: (String? value) {
                          if (value.hasValue &&
                              int.tryParse(value ?? '') == null) {
                            return 'Please enter a number';
                          }
                          return null;
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                bool check = formKey.currentState!.validate(
                                    autoScrollWhenFocusOnInvalid: true,
                                    focusOnInvalid: true);
                                if (check) {
                                  _controller.generateSerials();
                                } else {
                                  showToastMessage(
                                      'Please Fill Required Detail.');
                                }
                              },
                              icon: const Icon(
                                FontAwesome.plus_solid,
                                color: Colors.white,
                              ),
                              label: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Generate',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey),
                              onPressed: () {
                                _controller.clearSerial();
                              },
                              icon: const Icon(
                                FontAwesome.circle_xmark,
                                color: Colors.white,
                              ),
                              label: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Clear',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
      isScrollControlled: true);
}

/// set selectedPageNo = 3 for this page
class CompletePalletListing extends StatefulWidget {
  const CompletePalletListing({super.key});

  @override
  State<CompletePalletListing> createState() => _CompletePalletListingState();
}

class _CompletePalletListingState extends State<CompletePalletListing> {
  int totalAddedQty = 0;
  @override
  void initState() {
    log('Screen 3 Complete Palltization Screen Visited');
    if (_controller.palletGroupList.isNotEmpty) {
      totalAddedQty = _controller.palletGroupList
          .map((e) => e.GroupQuantity)
          .reduce((a, b) => a + b);
    }
    super.initState();
  }

  @override
  void dispose() {
    log('Screen 3 Complete Palltization Screen Disposed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Pallets',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              Text(
                'Total Added Qty: $totalAddedQty ${_controller.selectedProductUnitString}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: DottedLine(
            lineThickness: 2,
          ),
        ),
        Expanded(
          child: Center(
            child: _controller.palletGroupList.isEmpty
                ? const Text('No Pallets Added')
                : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (BuildContext context, int index) {
                      var item = _controller.palletGroupList[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                _controller.selectedGroupToShow = item;
                                _controller.selectedPageNo.value = 1;
                              },
                              child: ShowPalletWithQtyRow(
                                  item: item, palletPrefix: ' ${index + 1}.'),
                            ),
                            const Divider(color: Colors.blueGrey),
                            GestureDetector(
                              onTap: () {
                                _controller.selectedGroupToShow = item;
                                _controller.selectedPageNo.value = 2;
                              },
                              child: CreateASidebySideList(
                                serialNoList: item.SerialNoList,
                                splitListView: true,
                                onDeleteCallBack: (index) {
                                  setState(() {
                                    item.SerialNoList.removeAt(index);
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: DottedLine(
                          lineThickness: 2,
                        ),
                      );
                    },
                    itemCount: _controller.palletGroupList.length),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _controller.selectedPageNo.value = 1;
                    _controller.selectedGroupToShow = null;
                  });
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Pallet')),
            ElevatedButton.icon(
                onPressed: () {
                  _controller.selectedGroupToShow = null;
                  _controller.savePalletWiseItems();
                  // Get.back();
                },
                icon: const Icon(Icons.save),
                label: const Text('Save Pallets')),
          ],
        ),
      ],
    );
  }
}

class ShowPalletWithQtyRow extends StatelessWidget {
  const ShowPalletWithQtyRow({
    super.key,
    required this.item,
    this.palletPrefix,
  });

  final PalletWiseGroup item;
  final String? palletPrefix;

  @override
  Widget build(BuildContext context) {
    int remaining = item.GroupQuantity - item.SerialNoList.length;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: IconWithText(
              '${palletPrefix.hasValue ? palletPrefix : item.Index} ',
              boldText: item.GroupName.value,
              showBoldAfterText: true,
              padding: stPaddingZero,
            ),
          ),
          IconWithText('Qty : ',
              boldText:
                  '${item.GroupQuantity.value} ${_controller.selectedProductUnitString}',
              showBoldAfterText: true,
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0)),
          Text(
            'Remaining: $remaining',
            style: TextStyle(
                fontWeight: FontWeight.w600,
                color: remaining == 0 ? Colors.green : Colors.red),
          )
        ],
      ),
    );
  }
}

class CreateASidebySideList extends StatelessWidget {
  const CreateASidebySideList(
      {super.key,
      required this.serialNoList,
      required this.onDeleteCallBack,
      this.splitListView = false});
  final List<String> serialNoList;
  final ValueChanged<int> onDeleteCallBack;
  final bool splitListView;
  @override
  Widget build(BuildContext context) {
    if (serialNoList.isEmpty) {
      return const Center(child: Text('No Serial# Added'));
    } else if (!splitListView) {
      return ListView.builder(
        shrinkWrap: true,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const BouncingScrollPhysics(),
        itemCount: serialNoList.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            contentPadding: stPaddingZero,
            minVerticalPadding: 0,
            leading: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Text(
                '${index + 1}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            title: Text(serialNoList[index]),
            trailing: IconButton(
                icon: const Icon(Icons.delete),
                color: Colors.red,
                onPressed: () {
                  onDeleteCallBack(index);
                }),
          );
        },
      );
    } else {
      return ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: (serialNoList.length / 2).ceil(),
        separatorBuilder: (context, index) {
          return const Divider();
        },
        itemBuilder: (BuildContext context, int index) {
          int startIndex = index * 2;
          int endIndex = startIndex + 1;
          return Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Text(
                        '${index * 2 + 1}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Flexible(child: Text(serialNoList[startIndex])),
                    GestureDetector(
                      onTap: () => onDeleteCallBack(index * 2),
                      child: const Padding(
                        padding: EdgeInsets.all(2.0),
                        child: Icon(Icons.delete, color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              if (endIndex < serialNoList.length)
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Text(
                          '${(index * 2) + 2}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Flexible(child: Text(serialNoList[endIndex])),
                      GestureDetector(
                        onTap: () => onDeleteCallBack((index * 2) + 1),
                        child: const Padding(
                          padding: EdgeInsets.all(2.0),
                          child: Icon(Icons.delete, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              if (endIndex >= serialNoList.length)
                const Expanded(
                  child: SizedBox.shrink(),
                ),
            ],
          );
        },
      );
    }
  }
}
