import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../../all_models.dart';
import '../../../Others/common.dart';
import '../Controller/expense_controller.dart';

late ExpenseController _controller;
bool lazyLoadOn = false;
ScrollController scrollController = ScrollController();

class ExpenseList extends StatefulWidget {
  const ExpenseList({super.key});

  @override
  State<ExpenseList> createState() => _ExpenseListState();
}

class _ExpenseListState extends State<ExpenseList> {
  @override
  void initState() {
    _controller = Get.put(ExpenseController());
    scrollController = ScrollController()..addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ExpenseController>();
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

  getFAB() {
    if (hasRights('EXP_BASIC', 'EDIT') ||
        hasRole('Administrator') ||
        kContractorId != '') {
      return SpeedDial(
        animatedIcon: AnimatedIcons.menu_close,
        curve: Curves.easeInCubic,
        children: [
          SpeedDialChild(
              label: 'Add New Expense',
              child: const Icon(Icons.money),
              onTap: () async {
                await Get.toNamed(Routes.EditExpense);
                KIsLoading.value = true;
                await _controller.search();
                KIsLoading.value = false;
              }),
          if ((hasRights('EXP_BASIC', 'ADVANCEPAYMENT') &&
                  hasRights('PaymentRequest_BASIC', 'EDIT')) ||
              hasRole('Administrator') && isModuleVisible('EXP_BASIC'))
            SpeedDialChild(
                label: 'Add New Pay. Req.',
                child: const Icon(Icons.payment),
                onTap: () async {
                  await Get.toNamed(Routes.AddPaymentRequest);
                  KIsLoading.value = true;
                  await _controller.search();
                  KIsLoading.value = false;
                }),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: GetBuilder<ExpenseController>(
          //     // specify type as Controller
          // init: ExpenseController(), // intialize with the Controller
          builder: (controller) {
        return DefaultTabController(
          initialIndex: 0,
          length: 2,
          child: Scaffold(
            appBar: commonAppBar(
              'Expense'.tr,
              height: 20,
              bottom: TabBar(
                padding: stPaddingZero,
                labelColor: Colors.black,
                isScrollable: false,
                indicatorSize: TabBarIndicatorSize.tab,
                physics: const NeverScrollableScrollPhysics(),
                onTap: (index) => controller.onTabChange(index),
                tabs: [
                  Tab(
                    text: 'All'.tr,
                    height: 30,
                  ),
                  Tab(
                    text: 'Today\'s'.tr,
                    height: 30,
                  ),
                ],
              ),
            ),
            body: const TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                ExpenseTabList(),
                ExpenseTabList(),
              ],
            ),
            floatingActionButton: getFAB(),
            extendBody: true,
            resizeToAvoidBottomInset: false,
            floatingActionButtonLocation:
                FloatingActionButtonLocation.miniCenterDocked,
            bottomNavigationBar: BottomAppBar(
              notchMargin: 5,
              shape: const CircularNotchedRectangle(),
              color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(Icons.home),
                    color: Colors.white,
                  ),
                  IconButton(
                    onPressed: () {
                      // _controller.expenseSearch.StartDate =
                      //     _controller.expenseSearch.StartDate;
                      // _controller.expenseSearch.EndDate =
                      //     _controller.expenseSearch.EndDate;
                      // _controller.expenseSearch.ExpenseFor =
                      //     _controller.objExpense.value.RequestedBy;
                      // _controller.expenseSearch.ExpenseCategory =
                      //     _controller.objExpense.value.ExpenseCategoryId;
                      // _controller.expenseSearch.Status = int.tryParse(
                      //     _controller.objExpense.value.StatusName ?? '');
                      controller.openSearchBottomCard();
                    },
                    icon: const Icon(
                      FontAwesome.magnifying_glass_solid,
                      size: 20,
                    ),
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class ExpenseTabList extends StatefulWidget {
  const ExpenseTabList({super.key});

  @override
  State<ExpenseTabList> createState() => _ExpenseTabListState();
}

class _ExpenseTabListState extends State<ExpenseTabList> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return GetBuilder<ExpenseController>(
      //     // specify type as Controller
      // init: ExpenseController(), // intialize with the Controller
      builder: (controller) {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.orange),
          );
        } else {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            controller: scrollController,
            child: Container(
              margin: const EdgeInsets.all(5.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (controller.showtabs.value == true)
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: TopBannerCard(
                                label: 'Total Expense Amount'.tr,
                                value: controller.expenseTotal.string,
                                backgroundColor: Colors.yellow,
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: TopBannerCard(
                                label: 'Total Approved Amount'.tr,
                                value: controller.totalApprovedAmount.string,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: TopBannerCard(
                                label: 'Total Rejected Amount'.tr,
                                value: controller.totalRejectedAmount.string,
                                backgroundColor: Colors.red,
                              ),
                            ),
                            Expanded(
                              child: TopBannerCard(
                                label: 'Total Pending Approval Amount'.tr,
                                value: controller.totalPendingAmount.string,
                                backgroundColor: Colors.yellow,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: TopBannerCard(
                                label: 'Total Paid Amount'.tr,
                                value: controller.totalPaidAmount.string,
                                backgroundColor: Colors.green,
                              ),
                            ),
                            Expanded(
                              child: TopBannerCard(
                                label: 'Total Advanced Payment'.tr,
                                value: controller.totalAdvanceAmount.string,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: TopBannerCard(
                                label: 'Total Net Payable'.tr,
                                value: controller.totalNetPayable.string,
                                backgroundColor: Colors.yellow,
                              ),
                            ),
                            Expanded(
                              child: TopBannerCard(
                                label: 'Total Sent Back Amount'.tr,
                                value: controller.totaSendBackAmount.string,
                                backgroundColor: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  if (controller.expenseList.isEmpty)
                    Container(
                      padding: EdgeInsets.only(top: size.height / 10),
                      child: Center(child: Text('No Records Found'.tr)),
                    )
                  else
                    ListView.builder(
                      scrollDirection: Axis.vertical,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.expenseList.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        if ((lazyLoadOn &&
                            index == controller.expenseList.length)) {
                          return const Center(
                            child: CircularProgressIndicator.adaptive(),
                          );
                        } else {
                          return BuildItems(
                              item: controller.expenseList[index],
                              index: index);
                        }
                      },
                    )
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

class TopBannerCard extends StatelessWidget {
  const TopBannerCard({
    super.key,
    required this.label,
    required this.value,
    required this.backgroundColor,
  });
  final String label;
  final String value;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.all(5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Container(
          width: double.maxFinite,
          // margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
              border:
                  Border(bottom: BorderSide(color: backgroundColor, width: 2)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0.00, 1), //(x,y)
                  blurRadius: 5,
                ),
              ],
              // borderRadius: BorderRadius .circular(5),
              color: Colors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                getCurrencyFormat(
                    _controller.baseCurrency, double.tryParse(value)),
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.justify,
              ),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BuildItems extends StatelessWidget {
  const BuildItems({super.key, required this.item, required this.index});
  final ExpenseViewModel item;
  final int index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () async {
        await Get.toNamed(Routes.EditExpense,
            arguments: [item.Id, item.StatusName]);
        KIsLoading.value = true;
        await _controller.search();
        KIsLoading.value = false;
      },
      child: Card(
        shape: stCardShape,
        // margin: const EdgeInsets.all(10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Container(
            decoration: BoxDecoration(
              // borderRadius: const BorderRadius.only(
              //   topLeft: Radius.circular(5),
              //   bottomLeft: Radius.circular(5),
              // ),
              border: Border(
                left: BorderSide(
                  width: 3,
                  color: GetStatusColor(item.StatusName) ?? Colors.black,
                ),
              ),
            ),
            padding: const EdgeInsets.all(5),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CommonOrderNoAndDateWidget(
                    orderNo: '${item.ExpensePrefix}',
                    orderDate: item.NewExpenseDate,
                  ),
                  IconWithText(
                    ' ${item.ProjectTitle}',
                    icon: FontAwesome.solar_panel_solid,
                    visible: item.ProjectTitle.hasValue,
                    style:
                        const TextStyle(color: Colors.black, fontSize: header2),
                  ),

                  if (item.TripName.hasValue || item.Amount != null)
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconWithText(
                          item.ExpenseCategory ?? '',
                          visible: item.ExpenseCategory.hasValue,
                          icon: FontAwesome.money_check_dollar_solid,
                          customSpace: '  ',
                          style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 15,
                              fontWeight: FontWeight.w700),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: item.PaymentStatus != null ? Colors.green : Colors.grey.shade400,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5)),
                          ),
                          child: IconWithText(
                            getCurrencyFormat(
                                _controller.baseCurrency, item.Amount),
                            padding: const EdgeInsets.all(4.0),
                            iconColor: item.PaymentStatus != null
                                ? Colors.white
                                : Colors.black,
                            style: TextStyle(
                                color: item.PaymentStatus != null
                                    ? Colors.white
                                    : Colors.black),
                          ),
                          // child: IconWithText(
                          //   '',
                          //   padding: const EdgeInsets.all(4.0),
                          //   boldText: getCurrencyFormat(
                          //       _controller.baseCurrency, item.Amount),
                          //   iconColor: Colors.black,
                          // ),
                        ),
                      ],
                    ), //Amount and created date
                  IconWithText(
                    item.ApprovedBy ?? '',
                    visible: item.ApprovedBy.hasValue,
                    icon: Icons.verified,
                  ),
                  if (item.RequestedBy.hasValue || item.StatusName.hasValue)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: IconWithText(
                            item.RequestedBy ?? '',
                            visible: item.RequestedBy.hasValue,
                            icon: FontAwesome.user_large_solid,
                            iconSize: 13,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                        ),
                        if (item.StatusName.hasValue)
                          Text(
                            '${item.StatusName ?? ''} ',
                            style: TextStyle(
                              color: GetStatusColor(item.StatusName),
                            ),
                          ),
                      ],
                    ), //Emp name and Status

                  IconWithText(
                    'Trip Name: ${item.TripName ?? ''}',
                    // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                    visible: item.TripName.hasValue,
                    icon: FontAwesome.plane_departure_solid,
                    customSpace: '   ',
                  ),
                  IconWithText(
                    item.Project ?? '',
                    // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                    icon: FontAwesome.cubes_solid,
                    visible: item.Project.hasValue,
                  ), //approved by

                  IconWithText(
                    ' Created on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                    // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                    padding: EdgeInsets.zero,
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
        ),
      ),
    );
  }
}
