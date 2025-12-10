import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';

import '../Controller/popup_project_controller.dart';

var projectSearchText = ''.obs;
bool lazyLoadOn = false;
Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
bool isSearched = false;

// ignore: must_be_immutable
class ProjectPopUpView extends StatelessWidget {
  final projectPopUpController = Get.put(ProjectPopUpController());
  final quickSearchProject = TextEditingController(text: '').obs;
  ScrollController listController = ScrollController();
  final TextEditingController editingController = TextEditingController();
  ProjectPopUpView({super.key});

  @override
  Widget build(BuildContext context) {
    isSearched = false;
    listController = ScrollController()
      ..addListener(() async {
        if (listController.position.extentAfter < 10) {
          if (!lazyLoadOn) {
            lazyLoadOn = true;
            await projectPopUpController.onLazyLoad();
            lazyLoadOn = false;
          }
        }
      });
    getFAB() {
      if (hasRights('CUSTOMER_DETAILS', 'EDIT') ||
          hasRole('Administrator') &&
              projectPopUpController.orderNo.toLowerCase() == 'customer') {
        return FloatingActionButton(
          onPressed: () async {
            var map = {
              'FromListing': false,
              'isPopup': false,
              'setLocation': true,
            };
            var result = await Get.toNamed(Routes.EditCustomer, arguments: map);
            Get.back(result: result);
          },
          child: const Icon(
            Icons.add,
            size: 30,
          ),
        );
      }
    }

    return LoadingModel(
      bottom: false,
      child: Scaffold(
        floatingActionButton: getFAB(),
        appBar: commonAppBar(
          projectPopUpController.title,
          bottom: SearchWidget(editingController: editingController),
        ),
        body: GetBuilder<ProjectPopUpController>(
          builder: (projectPopUpController) {
            if (projectPopUpController.showLoading.value) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              );
            } else {
              if (projectPopUpController.orderNoList.isEmpty &&
                  isSearched.isFalse) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          'Please search Company name or Order no as Required.'.tr
                          ),
                      if(projectPopUpController.title.value == 'Lead')
                      TextButton(
                          onPressed: () async {
                            projectPopUpController.isSaveFromCheckInOut =
                                true.obs;
                            KBasicInfoId.value = '';
                            var map = {
                              'FromListing': false,
                              'isPopup': false,
                              'setLocation': true,
                            };
                            var result = await Get.toNamed(Routes.EDIT_LEAD, arguments: map);
                            Get.back(result: result);

                          },
                          child: const Text('Add New')),
                    ],
                  ),
                );
              } else if (projectPopUpController.orderNoList.isEmpty &&
                  isSearched.isTrue) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('No Records Found'.tr),
                      if(projectPopUpController.title.value == 'Lead')
                      TextButton(
                          onPressed: () async {
                            projectPopUpController.isSaveFromCheckInOut =
                                true.obs;
                            KBasicInfoId.value = '';
                            var map = {
                              'FromListing': false,
                              'isPopup': false,
                              'setLocation': true,
                            };
                            var result = await Get.toNamed(Routes.EDIT_LEAD, arguments: map);
                            Get.back(result: result);

                          },
                          child: const Text('Add New')),
                    ],
                  ),
                );
              }
              else {
                return Scrollbar(
                  thumbVisibility: true,
                  controller: listController,
                  child: ListView.builder(
                    controller: listController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: projectPopUpController.orderNoList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var item = projectPopUpController.orderNoList[index];
                      if (item.Name != null) {
                        return GestureDetector(
                          child: Card(
                            margin: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 10,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonOrderNoAndDateWidget(
                                    orderNo: item.OrderNo,
                                    orderDate: item.OrderDate,
                                  ),
                                  CommonCompanyNameOrCustomerName(
                                    entityName: item.EntityName,
                                    customerName: item.Name,
                                  ),
                                  CommonAddressWidget(
                                    fullAddress: item.FullAddress ?? '',
                                  )
                                ],
                              ),
                            ),
                            // child: ListTile(
                            //   subtitle: Column(
                            //     mainAxisAlignment: MainAxisAlignment.start,
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Text(item.OrderNo ?? ''),
                            //       Text(item.EntityName ?? ''),
                            //     ],
                            //   ),
                            //   title: Text(item.Name ?? ''),
                            //   // trailing: Text(index.toString()),
                            //   leading: const Icon(FontAwesome.cubes,
                            //       size: 20.0, color: Colors.blue),
                            // ),
                          ),
                          onTap: () {
                            Get.back(result: item.toJson());
                          },
                        );
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                );
              }
            }
          },
        ),
      ),
    );
  }
}

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
    required this.editingController,
  });

  final TextEditingController editingController;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.blue,
              width: 2.0,
            ),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        height: kToolbarHeight,
        child: GetBuilder<ProjectPopUpController>(
          builder: (projectPopUpController) => TextFormField(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            autofocus: true,
            controller: editingController,
            textAlignVertical: TextAlignVertical.bottom,
            maxLines: 1,
            style: const TextStyle(fontSize: 16, color: Colors.black),
            decoration: InputDecoration(
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              // filled: true,
              hintText: 'Search Using 3 characters',
              prefixIcon: InkWell(
                onTap: () {
                  _onSearchChanged(
                      editingController.text.toString(),
                      projectPopUpController);
                },
                child: Icon(
                  FontAwesome.magnifying_glass_solid,
                  color: Colors.grey[500],
                ),
              ),
              suffixIcon: (!projectPopUpController.clearQuickSearch.value)
                  ? null
                  : IconButton(
                      onPressed: () {
                        editingController.clear();
                        projectPopUpController.clearSearch();
                      },
                      icon: Icon(
                        FontAwesome.xmark_solid,
                        color: Colors.grey[500],
                      ),
                    ),
            ),
            onChanged: (textValue) {
              _onSearchChanged(textValue, projectPopUpController);
            },
          ),
        ),
      ),
    );
  }
}

class CommonCompanyNameOrCustomerName extends StatelessWidget {
  const CommonCompanyNameOrCustomerName(
      {super.key, required this.entityName, this.customerName});
  final String? entityName;
  final String? customerName;

  @override
  Widget build(BuildContext context) {
    if (IsNullOrEmpty(entityName)) {
      return IconWithText(
        customerName ?? '',
        showOverflow: true,
        style: const TextStyle(
          fontSize: header2,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        icon: FontAwesome.user_large_solid,
        iconSize: 12,
        textAlign: TextAlign.center,
      );
    } else {
      return IconWithText(
        '${entityName ?? ''} ${customerName != null ? '($customerName)' : ''}',
        style: const TextStyle(
          fontSize: header1,
          fontWeight: FontWeight.w500,
          color: Colors.blue,
        ),
      );
    }
  }
}

void _onSearchChanged(
    String textValue, ProjectPopUpController projectPopUpController) {
  projectPopUpController.clearQuickSearch.value = true;
  const duration = Duration(milliseconds: 800);
  searchOnStoppedTyping.cancel();
  searchOnStoppedTyping = Timer(duration, () {
    if (textValue.length >= 3) {
      isSearched = true;
      projectPopUpController.search(textValue);
    } else if (textValue.isEmpty) {
      isSearched = false;
      projectPopUpController.clearSearch();
    }
  });
}
