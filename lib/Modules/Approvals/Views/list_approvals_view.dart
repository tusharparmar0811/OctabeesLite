import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Approvals/Controllers/list_approvals_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

import '../../Others/app_routes.dart';
import '../../Others/common_widgets.dart';

late ApprovalController _controller;

class ListOfApprovals extends StatefulWidget {
  const ListOfApprovals({super.key});

  @override
  State<ListOfApprovals> createState() => _ListOfApprovalsState();
}

class _ListOfApprovalsState extends State<ListOfApprovals> {
  @override
  void initState() {
    _controller = Get.put(ApprovalController());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Approvals'.tr),
        body: Obx(
          () => Padding(
            padding: const EdgeInsets.only(top: 10),
            child: ListView(
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              children: _controller.approvalCountList
                  .map(
                    (item) => Stack(
                      clipBehavior: Clip.none,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await _controller.getApprovalList(item);
                            await Get.to(() => const ListOfApproval());
                            await _controller.getApprovalCount();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: CommonCardWithLeadingIcon(
                              text: getOrderNameToShow(item.NameToShow.value),
                              icon: FontAwesome.check_solid,
                              iconColor: Colors.grey,
                              setpratorColor: Colors.grey,
                            ),
                          ),
                        ),
                        Positioned(
                          top: -5,
                          right: 5,
                          child: CircleAvatar(
                            maxRadius: 17,
                            child: FittedBox(
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              child: Text(
                                '${item.TotalApprovals.value}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class ListOfApproval extends StatefulWidget {
  const ListOfApproval({super.key});

  @override
  State<ListOfApproval> createState() => _ListOfApprovalState();
}

class _ListOfApprovalState extends State<ListOfApproval> {
  @override
  void dispose() {
    _controller.approvalModel.value = ApproveModel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        getOrderNameToShow(_controller.approvalModel.value.NameToShow.value),
      ),
      body: Obx(() => _controller.listOfOrder.isNotEmpty
          ? ListView.builder(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              scrollDirection: Axis.vertical,
              physics: const BouncingScrollPhysics(),
              itemCount: _controller.listOfOrder.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                var item = _controller.listOfOrder[index];
                if (_controller.approvalModel.value.NameToShow == 'Expense') {
                  return GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () async {
                        var map = {
                          'OrderId': item.Id,
                          'OrderType': _controller
                              .approvalModel.value.ApprovalTypeName
                              ?.replaceAll(' ', ''),
                          'ApprovalWorkFlowId': item.ApprovalWorkFlowId,
                          'Title': _controller.approvalModel.value.NameToShow,
                          'CurrencySign': item.CurrencySign
                        };
                        await Get.toNamed(Routes.ApprovalDetail,
                            arguments: map);
                        kOrderType = '';
                        KBasicInfoId.value = '';
                        await _controller
                            .getApprovalList(_controller.approvalModel.value);
                      },
                      child: Card(
                        shape: stCardShape,
                        elevation: 10,
                        color: Colors.white,
                        margin: const EdgeInsets.only(
                            left: 10.0, right: 10.0, top: 10.0),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonOrderNoAndDateWidget(
                                orderNo: item.OrderNo.value,
                                orderDate: item.CreatedDate,
                              ),
                              if (!IsNullOrEmpty(item.ExpenseCategory) ||
                                  item.Amount != null)
                                OverflowBar(
                                  alignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconWithText(
                                      item.ExpenseCategory.value,
                                      visible:
                                          !IsNullOrEmpty(item.ExpenseCategory),
                                      icon:
                                          FontAwesome.money_check_dollar_solid,
                                      customSpace: '  ',
                                      style: const TextStyle(
                                          color: Colors.blue,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade400,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(5)),
                                      ),
                                      child: IconWithText(
                                        getCurrencyFormat('₹', item.Amount),
                                        //'${item.Amount ?? 0.0}',
                                        padding: const EdgeInsets.all(4.0),
                                        //icon: FontAwesome.indian_rupee_sign,
                                        iconColor: Colors.black,
                                      ),
                                    ),
                                  ],
                                ), //Amount and created date

                              IconWithText(
                                item.CustomerName.value,
                                visible: item.CustomerName.hasValue,
                                icon: FontAwesome.user_large_slash_solid,
                                iconSize: 13,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ), //approved by

                              IconWithText(
                                '${item.RequestedBy ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                                // padding: const EdgeInsets.fromLTRB(5, 0, 0, 10),
                                padding: EdgeInsets.zero,
                                iconColor: Colors.grey,
                                iconSize: header5,
                                icon: FontAwesome.pen_clip_solid,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: header5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ));
                } else if (_controller.approvalModel.value.NameToShow ==
                    'Leave') {
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      var map = {
                        'OrderId': item.Id,
                        'OrderType': _controller
                            .approvalModel.value.ApprovalTypeName
                            ?.replaceAll(' ', ''),
                        'ApprovalWorkFlowId': item.ApprovalWorkFlowId,
                        'Title': _controller.approvalModel.value.NameToShow,
                        'CurrencySign': item.CurrencySign
                      };
                      await Get.toNamed(Routes.ApprovalDetail, arguments: map);
                      kOrderType = '';
                      KBasicInfoId.value = '';
                      await _controller
                          .getApprovalList(_controller.approvalModel.value);
                    },
                    child: Card(
                      shape: stCardShape,
                      elevation: 10,
                      color: Colors.white,
                      margin: const EdgeInsets.only(
                          left: 10.0, right: 10.0, top: 10.0),

                      // shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(5.0)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: IconWithText(
                                    item.EmpName ?? '',
                                    showOverflow: true,
                                    icon: FontAwesome.user_large_solid,
                                    iconSize: header3,
                                    style: const TextStyle(
                                      fontSize: header2,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconWithText(
                                  GetDateInFormat(item.AppliedDate),
                                  icon: FontAwesome.calendar_days,
                                ),
                              ],
                            ),
                            OverflowBar(
                              alignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconWithText(
                                  'Leave Type : ',
                                  boldText: item.LeaveType ?? '',
                                  showBoldAfterText: true,
                                ),
                                IconWithText(
                                  (item.ActualLeaves ?? 0) < 2 ? 'Day' : 'Days',
                                  boldText: '${item.ActualLeaves ?? ''} ',
                                ),
                              ],
                            ),
                            OverflowBar(
                              alignment: MainAxisAlignment.start,
                              children: [
                                IconWithText(
                                  'From : ',
                                  boldText: GetDateInFormat(item.FromDate),
                                  showBoldAfterText: true,
                                ),
                                IconWithText(
                                  ' To : ',
                                  boldText: GetDateInFormat(item.ToDate),
                                  showBoldAfterText: true,
                                ),
                              ],
                            ),
                            IconWithText(
                              '${item.RequestedBy ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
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
                  );
                } else if (_controller.approvalModel.value.NameToShow ==
                    'Purchase Requisition') {
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      var map = {
                        'OrderId': item.Id,
                        'OrderType': _controller
                            .approvalModel.value.ApprovalTypeName
                            ?.replaceAll(' ', ''),
                        'ApprovalWorkFlowId': item.ApprovalWorkFlowId,
                        'Title': _controller.approvalModel.value.NameToShow,
                        'CurrencySign': item.CurrencySign,
                      };
                      await Get.toNamed(Routes.ApprovalDetail, arguments: map);
                      kOrderType = '';
                      KBasicInfoId.value = '';
                      await _controller
                          .getApprovalList(_controller.approvalModel.value);
                    },
                    child: Card(
                      shape: stCardShape,
                      elevation: 10,
                      color: Colors.white,
                      margin: const EdgeInsets.only(
                          left: 10.0, right: 10.0, top: 10.0),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonOrderNoAndDateWidget(
                              orderNo: '${item.OrderNo}',
                              orderDate: item.CreatedDate,
                            ),
                            IconWithText(
                              visible: !IsNullOrEmpty(item.CustomerName),
                              item.CustomerName,
                              iconSize: header3,
                              icon: FontAwesome.user_large_solid,
                              padding: const EdgeInsets.only(bottom: 5.0),
                              style: const TextStyle(
                                fontSize: header3,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            IconWithText(
                              visible: !IsNullOrEmpty(item.EmpName),
                              item.EmpName,
                              padding: const EdgeInsets.only(bottom: 5.0),
                              style: const TextStyle(
                                fontSize: header2,
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconWithText(
                                  visible: item.EDate != null,
                                  'Required On : ',
                                  boldText: GetDateInFormat(item.EDate),
                                  showBoldAfterText: true,
                                  padding: const EdgeInsets.only(bottom: 5.0),
                                  style: const TextStyle(
                                    fontSize: header3,
                                    color: Colors.black,
                                  ),
                                ),
                                StatusWidget(item.StatusName,
                                    colorCode: item.ColorCode)
                              ],
                            ),
                            IconWithText(
                              '${item.RequestedBy ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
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
                  );
                } else if (_controller.approvalModel.value.NameToShow ==
                    'Receive Stock') {
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      var map = {
                        'OrderId': item.Id,
                        'OrderType': _controller
                            .approvalModel.value.ApprovalTypeName
                            ?.replaceAll(' ', ''),
                        'ApprovalWorkFlowId': item.ApprovalWorkFlowId,
                        'Title': _controller.approvalModel.value.NameToShow,
                        'CurrencySign': item.CurrencySign,
                      };
                      await Get.toNamed(Routes.ApprovalDetail, arguments: map);
                      kOrderType = '';
                      KBasicInfoId.value = '';
                      await _controller
                          .getApprovalList(_controller.approvalModel.value);
                    },
                    child: Card(
                      shape: stCardShape,
                      elevation: 10,
                      color: Colors.white,
                      margin: const EdgeInsets.only(
                          left: 10.0,
                          right: 10.0,
                          top: 10.0), // shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(5.0)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonOrderNoAndDateWidget(
                              orderNo: '${item.OrderNo}',
                              orderDate: item.EDate,
                            ),
                            Visibility(
                                visible: !IsNullOrEmpty(item.CustomerName) ||
                                    !IsNullOrEmpty(item.VendorName),
                                child: IconWithText(
                                  item.CustomerName ?? item.VendorName ?? '',
                                  icon: FontAwesome.user_large_solid,
                                  iconSize: header3,
                                  padding: const EdgeInsets.only(bottom: 5.0),
                                  style: const TextStyle(
                                    fontSize: header2,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )),
                            IconWithText(
                              '${item.RequestedBy ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                              iconColor: Colors.grey,
                              iconSize: header5,
                              icon: FontAwesome.pen_solid,
                              visible: !IsNullOrEmpty(
                                  GetDateInFormat(item.CreatedDate)),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: header5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                } else if (_controller.approvalModel.value.NameToShow ==
                    'Regularization') {
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      var map = {
                        'OrderId': item.Id,
                        'OrderType': _controller
                            .approvalModel.value.ApprovalTypeName
                            ?.replaceAll(' ', ''),
                        'ApprovalWorkFlowId': item.ApprovalWorkFlowId,
                        'Title': _controller.approvalModel.value.NameToShow,
                        'CurrencySign': item.CurrencySign
                      };
                      await Get.toNamed(Routes.ApprovalDetail, arguments: map);
                      kOrderType = '';
                      KBasicInfoId.value = '';
                      await _controller
                          .getApprovalList(_controller.approvalModel.value);
                    },
                    child: Card(
                      shape: stCardShape,
                      elevation: 10,
                      color: Colors.white,
                      margin: const EdgeInsets.only(
                          left: 10.0, right: 10.0, top: 10.0),

                      // shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(5.0)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: IconWithText(
                                    item.EmpName ?? '',
                                    showOverflow: true,
                                    icon: FontAwesome.user_large_solid,
                                    iconSize: header3,
                                    style: const TextStyle(
                                      fontSize: header2,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconWithText(
                                  GetDateInFormat(item.AppliedDate),
                                  icon: FontAwesome.calendar_days,
                                ),
                              ],
                            ),
                            OverflowBar(
                              alignment: MainAxisAlignment.start,
                              children: [
                                IconWithText(
                                  'From : ',
                                  boldText: GetDateInFormat(item.FromDate),
                                  showBoldAfterText: true,
                                ),
                                IconWithText(
                                  ' To : ',
                                  boldText: GetDateInFormat(item.ToDate),
                                  showBoldAfterText: true,
                                ),
                              ],
                            ),
                            OverflowBar(
                              alignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconWithText(
                                  'Reason : ',
                                  boldText: item.Comments ?? '',
                                  showBoldAfterText: true,
                                ),
                              ],
                            ),
                            IconWithText(
                              '${item.RequestedBy ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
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
                  );
                } else {
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      var map = {
                        'OrderId': item.Id,
                        'OrderType': _controller
                            .approvalModel.value.ApprovalTypeName
                            ?.replaceAll(' ', ''),
                        'ApprovalWorkFlowId': item.ApprovalWorkFlowId,
                        'Title': _controller.approvalModel.value.NameToShow,
                        'CurrencySign': item.CurrencySign,
                      };
                      await Get.toNamed(Routes.ApprovalDetail, arguments: map);
                      kOrderType = '';
                      KBasicInfoId.value = '';
                      await _controller
                          .getApprovalList(_controller.approvalModel.value);
                    },
                    child: Card(
                      shape: stCardShape,
                      elevation: 10,
                      color: Colors.white,
                      margin: const EdgeInsets.only(
                          left: 10.0,
                          right: 10.0,
                          top: 10.0), // shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(5.0)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonOrderNoAndDateWidget(
                              orderNo: '${item.OrderNo}',
                              orderDate: item.EDate,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: IconWithText(
                                    item.CustomerName ?? '',
                                    icon: FontAwesome.user_large_solid,
                                    iconSize: header3,
                                    padding: const EdgeInsets.only(bottom: 5.0),
                                    style: const TextStyle(
                                      fontSize: header2,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                IconWithText(
                                  getCurrencyFormat(
                                      item.CurrencySign, item.Amount),
                                  showOverflow: true,
                                  padding: const EdgeInsets.only(bottom: 5.0),
                                  style: const TextStyle(
                                    fontSize: header2,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            IconWithText(
                              '${item.RequestedBy ?? 'N/A'} on ${GetDateInFormat(item.CreatedDate, showDateTime: true)}',
                              iconColor: Colors.grey,
                              iconSize: header5,
                              icon: FontAwesome.pen_solid,
                              visible: !IsNullOrEmpty(
                                  GetDateInFormat(item.CreatedDate)),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: header5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
              })
          : Center(
              child: Text('No Records Found'.tr),
            )),
    );
  }
}
