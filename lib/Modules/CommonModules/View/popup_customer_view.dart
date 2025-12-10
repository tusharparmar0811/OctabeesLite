import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/CommonModules/Controller/popup_customer_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';

late CustomerPopupController popupController;
bool lazyLoadOn = false;
ScrollController scrollController = ScrollController();

class CustomerPopUpPage extends StatefulWidget {
  const CustomerPopUpPage({
    super.key,
  });

  @override
  State<CustomerPopUpPage> createState() => _CustomerPopUpPageState();
}

class _CustomerPopUpPageState extends State<CustomerPopUpPage> {
  late final String LeadId;

  Future<List<CsvLead>?>? BusinessSearch;

  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 30) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        // await Future.delayed(Duration(seconds: 5));
        await popupController.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  getFAB() {
    if (hasRights('CUSTOMER_DETAILS', 'EDIT') ||
        hasRole('Administrator') && kOrderType == 'Complaint') {
      return FloatingActionButton(
        onPressed: () async {
          return showAlertDialog('Confirmation',
              'Are you sure, you want to fetch the current location as the customer address?',
              onConfirm: () async {
                Get.back();
                await createCustomer(true);
              },
              cancelText: 'No, Thanks',
              confirmText: 'Yes, Please',
              closeAutoOnCancel: false,
              onCancel: () async {
                Get.back();
                await createCustomer(false);
              });
        },
        child: const Icon(
          Icons.add,
          size: 30,
        ),
      );
    }
  }

  createCustomer(bool location) async {
    var map = {
      'FromListing': false,
      'isPopup': true,
      'setLocation': location,
    };
    var result = await Get.toNamed(Routes.EditCustomer, arguments: map);
    if (result != null) {
      Get.back(result: result);
    }
  }

  @override
  void initState() {
    popupController = Get.put(CustomerPopupController());
    scrollController = ScrollController()..addListener(_scrollListener);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Customer List'),
      floatingActionButton: getFAB(),
      body: LoadingModel(
        bottom: false,
        child: Obx(
          () => popupController.showLoading.value
              ? const Center(child: CircularProgressIndicator.adaptive())
              : popupController.customerList.isNotEmpty
                  ? SizedBox(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      child: Scrollbar(
                        controller: scrollController,
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          controller: scrollController,
                          scrollDirection: Axis.vertical,
                          shrinkWrap: true,
                          itemCount: popupController.customerList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return _businessCustomer(
                                popupController.customerList[index]);
                          },
                        ),
                      ),
                    )
                  : const Center(
                      child: Text('No Customer Available'),
                    ),
        ),
      ),
    );
  }
}

Widget _businessCustomer(CsvLead item) {
  return Container(
    margin: const EdgeInsets.fromLTRB(12, 6, 12, 0),
    child: Card(
      shape: stCardShape,
      elevation: 10,
      color: Colors.white,
      child: Container(
        margin: const EdgeInsets.all(8),
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // IconWithText(
              //      item.EntityPrefixNo
              //     icon: FontAwesome.hashtag,
              //     customSpace: '  ',
              //     visible: !IsNullOrEmpty(item.EntityPrefixNo) &&
              //         item.EntityPrefixNo != '0',
              // ),
              IconWithText(
                "${item.CustomerName ?? ""}(${item.ContactName ?? ""})",
                icon: FontAwesome.user_large_solid,
                customSpace: '  ',
                visible: !IsNullOrEmpty(
                    '${item.CustomerName ?? ""}(${item.ContactName ?? ""})'),
              ),
              IconWithText(
                item.EmailId,
                icon: FontAwesome.envelope,
                visible: !IsNullOrEmpty(item.EmailId),
                customSpace: '  ',
              ),
              IconWithText(
                item.ContactNo,
                icon: FontAwesome.phone_solid,
                visible: !IsNullOrEmpty(item.ContactNo),
                customSpace: '  ',
              ),
              IconWithText(
                item.FullAddress,
                icon: FontAwesome.house_solid,
                customSpace: '  ',
                visible: !IsNullOrEmpty(item.FullAddress),
              ),
            ],
          ),
          onTap: () {
            Get.back(result: item.toJson());
          },
        ),
      ),
    ),
  );
}
