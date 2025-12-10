import 'package:flexible_tree_view/flexible_tree_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Job/View/quick_task_view.dart';
import 'package:octabees/Modules/Materials/View/inventory_view.dart';
import 'package:octabees/Modules/Order/Controller/view_order_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/ProductSerial/scan_product_view.dart';

import '../../../all_models.dart';
import '../../CommonModules/View/notes_tab_view.dart';
import '../../CommonModules/View/tasks_view.dart';
import '../../Documents/View/documents_view.dart';
import '../../MediaGallary/View/media_gallary_view.dart';
import '../../Others/style.dart';
import 'WBS_date_view.dart';

late OrderController _controller;
final ScrollController _singleChildScrollController = ScrollController();
final nodes = <TreeNode>[];
RxList<SpeedDialChild> listOfAction = <SpeedDialChild>[].obs;
RxInt currentIndex = 0.obs;

class OrderView extends StatefulWidget {
  const OrderView({super.key});

  @override
  State<OrderView> createState() => _OrderViewState();
}

class _OrderViewState extends State<OrderView> {
  List<Tab> tabList = [];
  List<Widget> tabWidget = [];
  bool showProductTab = checkRightWithVisibility(
          'Quotation', 'QUO_PRODUCT', 'VIEW') ||
      checkRightWithVisibility('CustomerOrderNew', 'CUSTNEW_PRODUCT', 'VIEW') ||
      checkRightWithVisibility('SubOrder', 'SUBORDER_DETAILS', 'VIEW') ||
      checkRightWithVisibility('PurchaseOrder', 'PURC_PRODUCT', 'VIEW');
  @override
  void initState() {
    _controller = Get.put(OrderController());
    currentIndex.value = 0;
    listOfAction.clear();
    tabList.add(const Tab(
      text: 'Basic Details',
      height: 30,
    ));
    tabWidget.add(const BasicDetails());

    if (showProductTab) {
      tabList.add(const Tab(
        text: 'Products',
        height: 20,
      ));
      tabWidget.add(const ProductDetails());
    }

    _controller.generateNodes();
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<OrderController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (kOrderType != 'CustomerOrder') {
          return LoadingModel(
            child: DefaultTabController(
              length: tabList.length,
              initialIndex: 0,
              child: Scaffold(
                floatingActionButton: getFAB(),
                appBar: commonAppBar(
                  _controller.orderTypeHeader.value,
                  height: 20,
                  bottom: TabBar(
                    padding: stPaddingZero,
                    labelColor: Colors.black,
                    isScrollable: false,
                    indicatorSize: TabBarIndicatorSize.tab,
                    physics: const NeverScrollableScrollPhysics(),
                    enableFeedback: true,
                    tabs: tabList,
                    onTap: (index) async {
                      currentIndex.value = index;
                      if (index == 0) {
                        // _controller.showLoading.value = true;
                        // KIsLoading.value = true;
                        // _controller.viewOrderDetailsById();
                        // KIsLoading.value = false;
                        // _controller.showLoading.value = false;
                      } else {
                        await _controller.getAllProductTabData();
                      }
                    },
                  ),
                ),
                body: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: tabWidget,
                ),
                bottomNavigationBar: const FinalAmount(),
              ),
            ),
          );
        } else {
          return LoadingModel(
            child: Scaffold(
              floatingActionButton: getFAB(),
              appBar: commonAppBar(
                _controller.orderTypeHeader.value,
              ),
              body: const BasicDetails(),
            ),
          );
        }
      },
    );
  }

  getFAB() {
    // TODO: Set Rights Here
    listOfAction.clear();

    // #region check Rigths here in Variables
    bool addJobRight = !kIsApprovalPending.value &&
        (kIsDisableFields.isFalse || hasRole('Administrator')) &&
        (checkRightWithVisibility('Quotation', 'QUO_JOBS', 'ADD') ||
            checkRightWithVisibility('CustomerOrder', 'CUST_JOBS', 'ADD',
                optionalOrderType: 'SubOrder') ||
            checkRightWithVisibility(
                'CustomerOrderNew', 'CUSTNEW_JOBS', 'ADD') ||
            checkRightWithVisibility('PurchaseOrder', 'PURC_JOBS', 'ADD'));
    bool sendLetterRight =
        !kIsApprovalPending.value && _controller.sendLetterRight;
    bool addExpense = (!kIsApprovalPending.value &&
            checkRightWithVisibility('CustomerOrder', 'CUST_EXPENSE', 'EDIT') ||
        checkRightWithVisibility('PurchaseOrder', 'PURC_EXPENSE', 'EDIT'));
    bool convertQuoteToCustomerOrder =
        (kIsDisableFields.isFalse || hasRole('Administrator')) &&
            (((hasRights('CUSTNEW_BASIC_INFO', 'EDIT') ||
                        hasRights('CUSTNEW_BASIC_INFO', 'ADD') ||
                        hasRole('Administrator')) &&
                    isModuleVisible('CUSTNEW_BASIC_INFO')) &&
                kOrderType == 'Quotation');
    // #endregion

    if (addExpense) {
      listOfAction.add(SpeedDialChild(
          label: 'Add Expense',
          child: const Icon(FontAwesome.money_check_dollar_solid),
          onTap: () async {
            await Get.toNamed(Routes.EditExpense, arguments: [
              null,
              null,
              'CustomerOrder',
              _controller.orderList.value.Id
            ]);
            KBasicInfoId.value = _controller.orderList.value.Id ?? '';
            kOrderType = _controller.orderList.value.OrderType ?? '';
          }));
    }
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
              await _controller.refreshOrderDetails();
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
              await _controller.refreshOrderDetails();
            }),
      );
    }
    if (sendLetterRight) {
      listOfAction.add(
        SpeedDialChild(
            label: 'Send Letter',
            child: const Icon(FontAwesome.file_pen_solid),
            onTap: () async {
              await _controller.sendLetter();
            }),
      );
    }
    if (convertQuoteToCustomerOrder) {
      listOfAction.add(
        SpeedDialChild(
          label: 'Convert to Customer Order',
          child: const Icon(FontAwesome.first_order_brand),
          onTap: () => _controller.convertQuoteToCustomerOrder(),
        ),
      );
    }
    if (checkRightWithVisibility('CustomerOrder', 'CUST_Inventory', 'VIEW',
        optionalOrderType: 'SubOrder')) {
      listOfAction.add(
        SpeedDialChild(
          label: 'Serial #',
          child: const Icon(LineAwesome.barcode_solid),
          onTap: () async {
            KIsLoading.value = true;
            var map = {
              'ProjectId': KBasicInfoId.value,
              'RoutingLocation': 'ProjectViewSerial'
            };
            await Get.to(() => const DispatchedList(), arguments: map);
            KIsLoading.value = false;
          },
        ),
      );
    }

    listOfAction.refresh();
    return Obx(() {
      return SpeedDial(
        visible: listOfAction.isNotEmpty && currentIndex.value == 0,
        animatedIcon: AnimatedIcons.menu_close,
        children: listOfAction,
      );
    });
  }
}

class FinalAmount extends StatelessWidget {
  const FinalAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
        color: Colors.white,
        child: OverflowBar(
          alignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Final Amount: ',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              getCurrencyFormat(_controller.orderList.value.CurrencySign,
                  _controller.orderList.value.TotalAmount),
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                  fontSize: 17),
            ),
          ],
        ),
      );
    });
  }
}

class BasicDetails extends StatelessWidget {
  const BasicDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (_controller.showLoading.value) {
          return const Center();
        } else {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            controller: _singleChildScrollController,
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ApprovalPage(
                      margin: const EdgeInsets.all(5),
                      approvalDetail:
                          _controller.orderList.value.LastApprovalDetails,
                      approvalWorkFlowId: _controller.approvalWorkFlowId.string,
                      callback: () async {
                        KIsLoading.value = true;
                        await _controller.viewOrderDetailsById();
                        KIsLoading.value = false;
                      },
                    ),
                  ),
                  CommonCustomerDetails(
                    primaryId: _controller.orderList.value.Id.value,
                    companyName: _controller.orderList.value.CompanyName,
                    customerName: _controller.orderList.value.CustomerName,
                    contactNo: _controller.orderList.value.ContactNo,
                    address: _controller.orderList.value.CompAddress,
                    email: _controller.orderList.value.EmailId,
                    sendEmailRights: !kIsApprovalPending.value &&
                        _controller.sendLetterRight,
                    emailCallBack: () async {
                      await _controller.sendLetter();
                    },
                  ),
                  Card(
                    elevation: 5,
                    shape: stCardShape,
                    child: Container(
                      width: double.maxFinite,
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonOrderNoAndDateWidget(
                            orderNo: _controller.orderList.value.OrderPrefixNo,
                            orderDateString:
                                _controller.orderList.value.OrderDateString,
                          ),
                          IconWithText(
                            getFormatedProductLineCategoryName(
                              _controller.orderList.value.ProductLineName,
                              _controller.orderList.value.CategoryName,
                              _controller.orderList.value.SubCategoryName,
                            ),
                            customSpace: '  ',
                            icon: FontAwesome.cubes_solid,
                            iconSize: 14,
                          ),
                          StatusWidget(
                            _controller.orderList.value.StatusName ?? '',
                            colorCode: _controller.orderList.value.ColorCode,
                          ),
                          IconWithText(
                            _controller.orderList.value.OrderAssignees ?? '',
                            customSpace: ' ',
                            visible: !IsNullOrEmpty(
                                _controller.orderList.value.OrderAssignees),
                            textAlign: TextAlign.justify,
                            icon: FontAwesome.user_large_solid,
                            iconSize: 14,
                            showOverflow: true,
                            maxLine: 2,
                          ),
                          IconWithText(
                            'Created by ${_controller.orderList.value.CreatedByName ?? 'N/A'} on ${GetDateInFormat(_controller.orderList.value.CreatedDate, showDateTime: true)}',
                            iconColor: Colors.grey,
                            iconSize: header5,
                            icon: FontAwesome.pen_solid,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: header5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ShowAdditionalFields(
                      additionalFieldList: _controller.additionalFieldList),
                  if (!_controller.showLoading.value)
                    // Common Modules Extensions
                    Column(
                      children: [
                        NotesTab(),
                        const ImagesBuilder(),
                        DocumentLibrary(
                          callback: () async {
                            KIsLoading.value = true;
                            await _controller.viewOrderDetailsById();
                            KIsLoading.value = false;
                          },
                        ),
                        CommonTaskList(
                          callback: () async {
                            await Future.delayed(
                                const Duration(milliseconds: 300));
                            _singleChildScrollController.animateTo(
                              _singleChildScrollController
                                  .position.maxScrollExtent,
                              curve: Curves.easeOut,
                              duration: const Duration(milliseconds: 300),
                            );
                          },
                        ),
                        Visibility(
                          visible: ((hasRights('CUST_PROCESS', 'VIEW') &&
                                      (hasRights('CUST_PROCESS', 'PROC_EXEC') ||
                                          hasRights(
                                              'CUST_PROCESS', 'PROC_PLAN'))) ||
                                  hasRole('Administrator')) &&
                              kOrderType == 'CustomerOrder',
                          child: GestureDetector(
                            onTap: () async {
                              _controller.getOrderProcess();
                              await Get.to(() => const ProcessTree());
                              _controller.nodes.clear();
                            },
                            child: const CommonTab(label: 'WBS'),
                          ),
                        ),
                        Visibility(
                          visible: checkRightWithVisibility(
                              'CustomerOrder', 'CUST_Inventory', 'VIEW'),
                          child: GestureDetector(
                            onTap: () async {
                              var map = {
                                'ProjectId': KBasicInfoId.string,
                                'ParentModuleName': 'CustomerOrder',
                                'OrderDetails': _controller.orderList.toJson(),
                              };
                              await Get.to(() => const InventoryOperation(),
                                  arguments: map);
                              KProjectId.value = '';
                            },
                            child: const CommonTab(label: 'Materials'),
                          ),
                        ),
                        Visibility(
                          visible: _controller.isSubProjectTab &&
                              checkRightWithVisibility(
                                  'CustomerOrder', 'SUBPROJECT_BASIC', 'VIEW'),
                          child: GestureDetector(
                            onTap: () async {
                              var map = {
                                'CustomerCategoryId':
                                    _controller.orderList.value.CategoryId
                              };
                              var basicInfoId = KBasicInfoId.value;
                              var orderType = kOrderType;
                              await Get.toNamed(Routes.SUBPROJECTLIST,
                                  arguments: map);
                              kOrderType = orderType;
                              KBasicInfoId.value = basicInfoId;
                            },
                            child: Card(
                              shape: stCardShape,
                              elevation: 5,
                              child: Container(
                                width: double.maxFinite,
                                margin: EdgeInsets.all(
                                    GetPlatform.isWindows ? 15 : 20),
                                child: const Text('Sub Project',
                                    style: stCCNonExpandedHeaderTextStyle),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

class ShowAdditionalFields extends StatelessWidget {
  const ShowAdditionalFields({super.key, required this.additionalFieldList});
  final List<ViewAdditinalFieldDetails> additionalFieldList;
  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      header: 'Other Details',
      textStyle: stCCNonExpandedHeaderTextStyle,
      child: additionalFieldList.isNotEmpty
          ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: additionalFieldList.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return viewAdditionalFieldListing(additionalFieldList[index],
                    showAnsWithoutValue: true);
              },
            )
          : Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(8.0),
              child: Text('No Records Found'.tr),
            ),
    );
  }
}

/////////
class ProcessTree extends StatelessWidget {
  const ProcessTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return LoadingModel(
        bottom: false,
        child: Scaffold(
          appBar: commonAppBar('WBS'),
          body: Card(
            margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            shape: stCardShape,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              height: double.maxFinite,
              width: double.maxFinite,
              child: FlexibleTreeView(
                  scrollable: false,
                  lineColor: Colors.brown,
                  showLines: true,
                  nodes: _controller.nodes.toList(),
                  nodeItemBuilder: (context, node) {
                    OrderProcessViewModel item = node.data;
                    Color nodeColor = (item.ACD != null)
                        ? Colors.green
                        : (item.ASD != null)
                            ? Colors.blue
                            : Colors.blueGrey;
                    if (item.OnTimeDays != null) {
                      if (item.OnTimeDays! > 0) {
                        item.OntimeDay = 'Delay : ${item.OnTimeDays} Days';
                      } else {
                        item.OntimeDay = 'OnTime';
                      }
                    }
                    return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          children: [
                            ListTile(
                                dense: true,
                                horizontalTitleGap: 0,
                                minLeadingWidth: 30,
                                minVerticalPadding: 0,
                                contentPadding: const EdgeInsets.only(
                                    left: 0.0, right: 0.0),
                                visualDensity: const VisualDensity(
                                    horizontal: 0, vertical: -4),
                                leading: node.children.isNotEmpty
                                    ? IconButton(
                                        iconSize: 20,
                                        splashRadius: 16,
                                        padding: EdgeInsets.zero,
                                        constraints: BoxConstraints.tight(
                                            const Size(30, 30)),
                                        icon: Icon(
                                            node.expanded
                                                ? FontAwesome.square_minus
                                                : FontAwesome.square_plus,
                                            color: nodeColor),
                                        onPressed: () {
                                          node.expanded = !node.expanded;
                                        },
                                      )
                                    : IconButton(
                                        iconSize: 20,
                                        splashRadius: 16,
                                        padding: EdgeInsets.zero,
                                        constraints: BoxConstraints.tight(
                                            const Size(30, 30)),
                                        icon: Icon(
                                          FontAwesome.square_minus,
                                          color: nodeColor,
                                        ),
                                        onPressed: null,
                                      ),
                                title: RichText(
                                    text: TextSpan(
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: item.ProcessNumber,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const TextSpan(text: '  '),
                                    TextSpan(
                                      text: item.Name,
                                      style: const TextStyle(
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                )),
                                trailing: !kIsApprovalPending.value &&
                                        (!(item.IsParent ?? false) ||
                                            !IsNullOrEmpty(item.Id))
                                    ? Padding(
                                        padding:
                                            const EdgeInsets.only(right: 10.0),
                                        child: FittedBox(
                                          fit: BoxFit.fill,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              if (!(item.IsParent ?? false))
                                                GestureDetector(
                                                  child: Icon(
                                                    FontAwesome.pen_solid,
                                                    size: 15,
                                                    color: nodeColor,
                                                  ),
                                                  onTap: () async {
                                                    await Get.to(() =>
                                                        WBSDateView(
                                                            process: item));
                                                    await Future.delayed(
                                                        const Duration(
                                                            milliseconds: 100),
                                                        () async {
                                                      await _controller
                                                          .getOrderProcess();
                                                      _controller.update();
                                                    });
                                                  },
                                                ),
                                              Visibility(
                                                  visible:
                                                      !IsNullOrEmpty(item.Id),
                                                  child: const SizedBox(
                                                      width: 20)),
                                              Visibility(
                                                visible:
                                                    !IsNullOrEmpty(item.Id),
                                                child: GestureDetector(
                                                  child: Icon(
                                                    FontAwesome.file,
                                                    size: 15,
                                                    color: nodeColor,
                                                  ),
                                                  onTap: () async {
                                                    _controller
                                                        .openDocument(item);
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    : null,
                                subtitle: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    IconWithText(
                                      item.OwnerName ?? '',
                                      padding: EdgeInsets.zero,
                                      customSpace: '  ',
                                      icon: FontAwesome.user_large_solid,
                                      iconSize: 12,
                                      visible: !IsNullOrEmpty(item.OwnerName),
                                    ),
                                    IconWithText(
                                      '${item.EstimatedDays} ${(item.EstimatedDays ?? 0) > 1 ? "Days" : "Day"}',
                                      visible: !IsNullOrEmpty(
                                          item.EstimatedDays.toString()),
                                      padding: EdgeInsets.zero,
                                      iconSize: 12,
                                      icon: FontAwesome.clock,
                                    ),
                                    if (item.ECD != null || item.ESD != null)
                                      Text(
                                        'Est : ${item.ESD == null ? 'N/A' : item.stESD} -> ${item.ECD == null ? 'N/A' : item.stECD}',
                                        style: const TextStyle(
                                          fontSize: 12.0,
                                        ),
                                      ),
                                    if (item.ACD != null || item.ASD != null)
                                      Text(
                                        'Act : ${item.ASD == null ? 'N/A' : item.stASD} -> ${item.ACD == null ? 'N/A' : item.stACD}',
                                        style: const TextStyle(fontSize: 12.0),
                                      ),
                                    if (!IsNullOrEmpty(item.OntimeDay))
                                      Text(
                                        item.OntimeDay ?? '',
                                        style: TextStyle(
                                            color: (item.OntimeDay ?? '')
                                                    .toLowerCase()
                                                    .contains('delay')
                                                ? Colors.red
                                                : Colors.green),
                                      ),
                                  ],
                                )),
                          ],
                        ));
                  }),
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
      return SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              ShowStaticBillingProductList(
                billingProductList: _controller.billingProductList.toList(),
                currencySign: _controller.currencySign.string,
                taxHeader: _controller.taxHeader,
                isDiscountApply: _controller.isDiscountApply,
              ),
              TDSTCSWidget(
                showTDSTCS: _controller.showTDSAndTCS.value,
                listTDSTCS: _controller.listTDSTCS.toList(),
                currencySign: _controller.currencySign.string,
              ),
              ExtraChargeInProducts(
                extraChargeDetails: _controller.extraChargeDetails.toList(),
                textHeader: _controller.taxHeader,
                currencySign: _controller.currencySign.string,
              ),
              const SizedBox(
                height: 20,
              )
            ],
          ),
        ),
      );
    });
  }
}

class ShowStaticBillingProductList extends StatelessWidget {
  const ShowStaticBillingProductList(
      {super.key,
      required this.billingProductList,
      required this.currencySign,
      this.taxHeader,
      this.isDiscountApply});

  final List<BillingProductListModel> billingProductList;
  final String currencySign;
  final String? taxHeader;
  final bool? isDiscountApply;

  @override
  Widget build(BuildContext context) {
    if (billingProductList.isEmpty) {
      return Card(
          shape: stCardShape,
          margin:
              const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 5),
          elevation: 5,
          child: Container(
              width: double.maxFinite,
              padding: const EdgeInsets.all(10),
              alignment: Alignment.center,
              child: Text('No Records Found'.tr)));
    } else {
      return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: billingProductList.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          var item = billingProductList[index];

          return GestureDetector(
            onTap: () {
              if (item.ItemDescription.hasValue &&
                  kIsTextProductDescriptionEnable) {
                Get.bottomSheet(
                  SizedBox(
                    height: Get.height * (GetPlatform.isIOS ? 0.55 : 0.6),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text('Description'),
                            ),
                            const Divider(thickness: 2),
                            Text(
                              item.ItemDescription.value,
                              textAlign: item.ItemDescription.value.length > 100
                                  ? TextAlign.justify
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  barrierColor: Colors.black38,
                  ignoreSafeArea: false,
                  backgroundColor: Colors.white,
                  isDismissible: true,
                  isScrollControlled: true,
                  shape: stCardShape,
                  enableDrag: true,
                  elevation: 5,
                );
              }
            },
            child: Card(
              shape: stCardShape,
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              elevation: 5,
              child: Container(
                margin: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.Name ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.5,
                      ),
                    ),
                    CommonDescriptionWidget(
                        description: item.ItemDescription.value),
                    Padding(
                      padding: stPaddingBottom10,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text('Qty:'),
                              Text(
                                  ' ${item.NoOfUnit.value.toStringAsFixed(item.UOMDecimalPoint.value)} ${item.UnitConversionUOM ?? ''}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text('Rate:'),
                              Text(
                                getCurrencyFormat(
                                    currencySign, item.ClientRate),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          IconWithText(
                            'Total: ',
                            boldText: getCurrencyFormat(currencySign,
                                item.ClientRate.value * item.NoOfUnit.value),
                            showBoldAfterText: true,
                          ),
                        ],
                      ),
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          'Discount: ',
                          boldText: item.DiscountType == 1
                              ? getCurrencyFormat(
                                  currencySign, item.DiscountAmount)
                              : '${item.DiscountAmount} %',
                          visible: isDiscountApply == true,
                          showBoldAfterText: true,
                        ),
                        IconWithText(
                          'Discount Price: ',
                          boldText:
                              '${getCurrencyFormat(currencySign, item.Discount)}',
                          visible: isDiscountApply == true,
                          showBoldAfterText: true,
                        ),
                      ],
                    ),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          '$taxHeader: ',
                          boldText: item.Tax ?? '',
                          showBoldAfterText: true,
                        ),
                        IconWithText(
                          '$taxHeader Amount: ',
                          boldText:
                              getCurrencyFormat(currencySign, item.GSTAmount),
                          showBoldAfterText: true,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Product Total: ${getCurrencyFormat(currencySign, item.TotalAmount)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.5,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
      );
    }
  }
}

class TDSTCSWidget extends StatelessWidget {
  const TDSTCSWidget(
      {super.key,
      required this.showTDSTCS,
      required this.listTDSTCS,
      required this.currencySign});
  final bool showTDSTCS;
  final List<IDValuePair> listTDSTCS;
  final String currencySign;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: showTDSTCS,
      child: listTDSTCS.isEmpty
          ? Card(
              elevation: 5,
              shape: stCardShape,
              child: Container(
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.all(10),
                child: OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconWithText(
                      'TDS : ',
                      boldText: getCurrencyFormat(currencySign, 0.00),
                      showBoldAfterText: true,
                      padding: EdgeInsets.zero,
                    ),
                    IconWithText(
                      'TCS : ',
                      boldText: getCurrencyFormat(currencySign, 0.00),
                      padding: EdgeInsets.zero,
                      showBoldAfterText: true,
                    ),
                  ],
                ),
              ),
            )
          : Card(
              shape: stCardShape,
              elevation: 5,
              child: Container(
                padding: const EdgeInsets.all(5),
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: listTDSTCS.length,
                  separatorBuilder: (BuildContext context, int index) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: DividerDotted(height: 1),
                    );
                  },
                  itemBuilder: (BuildContext context, int index) {
                    var item = listTDSTCS[index];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                            child: IconWithText(
                              item.Name ?? '',
                              boldText: (item.Name ?? '').contains('TDS')
                                  ? 'TDS : '
                                  : 'TCS : ',
                              padding: const EdgeInsets.all(5),
                            ),
                          ),
                          Text(
                              getCurrencyFormat(currencySign,
                                  double.tryParse(item.Value ?? '0')),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}

class ExtraChargeInProducts extends StatelessWidget {
  const ExtraChargeInProducts({
    super.key,
    required this.extraChargeDetails,
    required this.textHeader,
    required this.currencySign,
    this.initiallyExpanded = false,
  });
  final List<ExtraChargeDataViewModel> extraChargeDetails;
  final String textHeader;
  final String currencySign;
  final bool initiallyExpanded;
  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      initiallyExpanded: initiallyExpanded,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      header: 'Extra Charges',
      child: (extraChargeDetails.isEmpty)
          ? const Center(child: Text('No Records Found'))
          : ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: extraChargeDetails.length,
              separatorBuilder: (BuildContext context, int index) {
                return const Divider(
                  color: Colors.blue,
                );
              },
              itemBuilder: (BuildContext context, int index) {
                var item = extraChargeDetails[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconWithText(
                        '',
                        boldText: item.Name ?? '',
                        padding: stPaddingBottom5,
                      ),
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Charge Amount'),
                          Text(
                            (double.tryParse(item.ChargeAmount ?? '') == null)
                                ? (item.ChargeAmount ?? '')
                                : getCurrencyFormat(
                                    currencySign,
                                    double.tryParse(item.ChargeAmount ?? '0'),
                                  ),
                            style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const DividerDotted(height: 5),
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('$textHeader %'),
                          Text(
                            IsNullOrEmpty(item.Tax) ? '0.00%' : item.Tax ?? '',
                            style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const DividerDotted(height: 5),
                      OverflowBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Chargeble Price'),
                          Text(
                            (item.Effect == 2 ? '-' : '') +
                                getCurrencyFormat(
                                    currencySign, item.ChargePrice),
                            style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
