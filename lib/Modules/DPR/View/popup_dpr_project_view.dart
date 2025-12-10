import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/DPR/Controller/popup_dpr_project_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../../all_models.dart';

late DPRProjectPopupController _controller;

class DPRProjectPopUpPageView extends StatefulWidget {
  const DPRProjectPopUpPageView({super.key});

  @override
  State<DPRProjectPopUpPageView> createState() =>
      _DPRProjectPopUpPageViewState();
}

class _DPRProjectPopUpPageViewState extends State<DPRProjectPopUpPageView> {
  final TextEditingController quickSearch = TextEditingController();
  bool lazyLoadOn = false;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    FocusManager.instance.primaryFocus?.unfocus();
    _controller = Get.put(DPRProjectPopupController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<DPRProjectPopupController>();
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
    return GetBuilder<DPRProjectPopupController>(
      builder: (controller) => LoadingModel(
        bottom: false,
        child: Scaffold(
          appBar: commonAppBar(
            '',
            bottom: PreferredSize(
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
                child: Visibility(
                  visible: KIsLoading.isFalse,
                  child: Obx(
                    () => TextFormField(
                        controller: quickSearch,
                        autofocus: true,
                        onTap: () =>
                            FocusManager.instance.primaryFocus?.unfocus(),
                        // initialValue: _controller.orderNoSearch.value.OrderNo,
                        textAlignVertical: TextAlignVertical.bottom,
                        maxLines: 1,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30)),
                          // filled: true,
                          hintText: 'Search Using 3 charcters'.tr,
                          prefixIcon: Icon(
                            FontAwesome.magnifying_glass_solid,
                            color: Colors.grey[500],
                          ),
                          suffixIcon: (!controller.clearQuickSearch.value)
                              ? null
                              : IconButton(
                                  onPressed: () {
                                    quickSearch.text = '';
                                    controller.clearQuickSearch.value = false;
                                    controller.orderNoSearch.value.OrderNo = '';
                                    controller.clearSearch();
                                    controller.update();
                                  },
                                  icon: Icon(
                                    FontAwesome.xmark_solid,
                                    color: Colors.grey[500],
                                  ),
                                ),
                        ),
                        onChanged: (textValue) {
                          controller.clearQuickSearch.value = true;
                          Future.delayed(const Duration(seconds: 1), () {
                            if (textValue.length >= 3) {
                              controller.orderNoSearch.value.OrderNo =
                                  textValue;
                              controller.search();
                            } else if (textValue.isEmpty) {
                              controller.clearSearch();
                            }
                          });
                        }),
                  ),
                ),
              ),
            ),
          ),
          body: Visibility(
            // visible: KIsLoading.isFalse,
            child: controller.projectList.isNotEmpty
                ? SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(),
                    controller: scrollController,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.projectList.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return _ProjectView(controller.projectList[index]);
                      },
                    ),
                  )
                : Center(
                    child: Text('No Records Found'.tr),
                  ),
          ),
        ),
      ),
    );
  }
}

Widget _ProjectView(ProjectList item) {
  return Container(
    margin: const EdgeInsets.fromLTRB(12, 6, 12, 0),
    child: GestureDetector(
      onTap: () {
        Get.back(result: item.toJson());
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 10,
        color: Colors.white,
        child: ListTile(
          subtitle: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.OrderPrefixNo ?? ''),
              Text(item.ContactName ?? ''),
            ],
          ),
          title: Text(item.BusinessName ?? ''),
          // trailing: Text(index.toString()),
          leading: const Icon(FontAwesome.cubes_solid,
              size: 20.0, color: Colors.blue),
        ),
      ),
    ),
  );
}
