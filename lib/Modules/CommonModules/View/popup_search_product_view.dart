import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/Controller/popup_search_product_controller.dart';

import '../../Others/common_widgets.dart';

late SearchProductController popupController;

var searchText = ''.obs;
Rx<TextEditingController> quickSearchProducts = TextEditingController().obs;

class SearchProductPopUp extends StatefulWidget {
  const SearchProductPopUp({
    super.key,
  });

  @override
  State<SearchProductPopUp> createState() => _SearchProductPopUpState();
}

class _SearchProductPopUpState extends State<SearchProductPopUp> {
  @override
  void initState() {
    popupController = Get.put(SearchProductController());
    quickSearchProducts.value.text = popupController.searchProductName;
    super.initState();
    searchText.value = popupController.searchProductName;
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar(
          'Product Menu',
          bottom: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.grey[100]!,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                height: kToolbarHeight,
                child: TextFormField(
                  autofocus: true,
                  controller: quickSearchProducts.value,
                  textAlignVertical: TextAlignVertical.bottom,
                  maxLines: 1,
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  onChanged: (textValue) {
                    searchText.value = textValue;
                    if (textValue.length >= 3) {
                      popupController.getProductsPopUp(textValue.toString());
                    } else if (textValue.isEmpty) {
                      popupController.popUpItemList.clear();
                      // popupController.getProductsPopUp(textValue.toString());
                    }
                    popupController.update();
                  },
                  decoration: InputDecoration(
                    fillColor: Colors.grey[100],
                    filled: true,
                    hintText: 'Search using 3 characters',
                    prefixIcon: Icon(
                      FontAwesome.magnifying_glass_solid,
                      color: Colors.grey[500],
                    ),
                    suffixIcon: Obx(
                      () => (searchText.value == '')
                          ? const SizedBox()
                          : GestureDetector(
                              child: Icon(
                                FontAwesome.xmark_solid,
                                color: Colors.grey[500],
                              ),
                              onTap: () {
                                popupController.showLoading.value = true;
                                quickSearchProducts.value.text = '';
                                searchText.value = '';
                                popupController.popUpItemList.clear();
                                popupController.getProductsPopUp('');
                                popupController.showLoading.value = false;
                                popupController.update();
                              },
                            ),
                    ),
                  ),
                ),
              )),
        ),
        body: Obx(
          () {
            if (popupController.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else {
              if (popupController.popUpItemList.isNotEmpty) {
                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(),
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: popupController.popUpItemList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var item = popupController.popUpItemList[index];
                      return item.Name != null
                          ? Container(
                              margin: const EdgeInsets.fromLTRB(12, 6, 12, 0),
                              child: GestureDetector(
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 10,
                                  color: Colors.white,
                                  child: ListTile(
                                    title: Text(item.Name ?? ''),
                                    subtitle: Text(item.Description ?? ''),
                                    leading: const Icon(
                                        FontAwesome.cubes_stacked_solid,
                                        size: 30.0,
                                        color: Colors.blue),
                                  ),
                                ),
                                onTap: () {
                                  Get.back(result: item.toJson());
                                },
                              ),
                            )
                          : const SizedBox();
                    },
                  ),
                );
              } else {
                return const Center(
                  child: Text('No Product Available'),
                );
              }
            }
          },
        ),
      ),
    );
  }
}
