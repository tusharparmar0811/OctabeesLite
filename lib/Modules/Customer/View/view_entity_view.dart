import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/View/notes_tab_view.dart';
import 'package:octabees/Modules/CommonModules/View/tasks_view.dart';
import 'package:octabees/Modules/Customer/Controller/view_entity_controller.dart';
import 'package:octabees/Modules/Documents/View/documents_view.dart';
import 'package:octabees/Modules/Job/View/quick_task_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

late ViewEntityController _controller;
final ScrollController _singleChildScrollController = ScrollController();
RxList<SpeedDialChild> listOfAction = <SpeedDialChild>[].obs;

class EntityView extends StatefulWidget {
  const EntityView({super.key});

  @override
  State<EntityView> createState() => _ViewEntityViewState();
}

class _ViewEntityViewState extends State<EntityView> {
  @override
  void initState() {
    _controller = Get.put(ViewEntityController());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        floatingActionButton: getFAB(),
        appBar: commonAppBar(_controller.showEntityName),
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
      var item = _controller.entityDetails.value;
      return SingleChildScrollView(
        controller: _singleChildScrollController,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            children: [
              CommonCustomerDetails(
                primaryId: item.Id.value,
                companyName: item.EntityName ?? '',
                contactNo: item.ContactNo ?? '',
                customerName: item.ContactName ?? '',
                email: item.EmailId ?? '',
                address: item.FullAddress ?? '',
                isKeyCustomer: item.ISKEYCustomer ?? false,
                openCallLog: checkRightWithVisibility(
                    'Customer', 'CUSTOMER_CALL_LOG', 'VIEW'),
              ),
              if (!IsNullOrEmpty(item.ProductLineName) ||
                  !IsNullOrEmpty(item.RegistrationNo) ||
                  !IsNullOrEmpty(item.TaxNo) ||
                  !IsNullOrEmpty(item.AccountManagerName))
                Card(
                  elevation: 5,
                  shape: stCardShape,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconWithText(
                          getFormatedProductLineCategoryName(
                              item.ProductLineName,
                              item.CustomerCategoryName,
                              item.CustomerSubCategoryName),
                          customSpace: '  ',
                          visible: !IsNullOrEmpty(item.ProductLineName),
                          icon: FontAwesome.cubes_solid,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconWithText(
                              item.RegistrationNo ?? '',
                              // boldText: 'PAN Number : ',
                              customSpace: '  ',
                              icon: FontAwesome.credit_card,
                              visible: !IsNullOrEmpty(item.RegistrationNo),
                              padding: stPaddingBottom5,
                            ),
                            Flexible(
                              child: IconWithText(
                                item.TaxNo ?? '',
                                // boldText: kLabelGSTNumber + ' : ',
                                customSpace: '  ',
                                icon: FontAwesome.plus_solid,
                                visible: !IsNullOrEmpty(item.TaxNo),
                                padding: stPaddingBottom5,
                              ),
                            ),
                          ],
                        ),
                        IconWithText(
                          item.AccountManagerName ?? '',
                          // boldText: 'Account Manager : ',
                          customSpace: '  ',
                          icon: FontAwesome.user_large_solid,
                          visible: !IsNullOrEmpty(item.AccountManagerName),
                          padding: stPaddingBottom5,
                        ),
                      ],
                    ),
                  ),
                ),
              CollapsibleCard(
                textStyle: stCCNonExpandedHeaderTextStyle,
                header: 'Other Details',
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _controller.additionalfields.length,
                  itemBuilder: (BuildContext context, int index) {
                    var item = _controller.additionalfields[index];
                    return viewAdditionalFieldListing(item);
                  },
                ),
              ),
              NotesTab(),
              const DocumentLibrary(),
              CommonTaskList(callback: () async {
                await Future.delayed(const Duration(milliseconds: 300));
                _singleChildScrollController.animateTo(
                  _singleChildScrollController.position.maxScrollExtent,
                  curve: Curves.easeOut,
                  duration: const Duration(milliseconds: 300),
                );
              }),
            ],
          ),
        ),
      );
    });
  }
}

getFAB() {
  listOfAction.clear();
  bool addJobRight = !kIsApprovalPending.value &&
      (kIsDisableFields.isFalse || hasRole('Administrator')) &&
      (checkRightWithVisibility('Customer', 'CUSTOMER_TASKS', 'ADD'));
  if (addJobRight) {
    listOfAction.add(
      SpeedDialChild(
          label: 'Quick task',
          child: const Icon(Icons.notes_rounded),
          onTap: () async {
            var map = {
              'PageType': kOrderType,
            };
            await Get.to(() => const QuickTask(), arguments: map);
            KJobId.value = '';
          }),
    );
    listOfAction.add(
      SpeedDialChild(
          label: 'Add Task',
          child: const Icon(Icons.menu),
          onTap: () async {
            await Get.toNamed(Routes.CREATE_TASK, arguments: [
              kOrderType,
            ]);
          }),
    );
    listOfAction.refresh();
    return Obx(() {
      return SpeedDial(
        visible: listOfAction.isNotEmpty,
        animatedIcon: AnimatedIcons.menu_close,
        children: listOfAction,
      );
    });
  }
}
