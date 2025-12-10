// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/Lead/Controller/edit_lead_controller.dart';
import 'package:octabees/Modules/Lead/Controller/view_lead_controller.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../CommonModules/View/notes_tab_view.dart';
import '../../CommonModules/View/tasks_view.dart';
import '../../Documents/View/documents_view.dart';
import '../../Job/View/quick_task_view.dart';

LeadViewController controller = LeadViewController();
TextEditingController addNoteController = TextEditingController();
bool lazyLoadOn = false;
final _formKey = GlobalKey<FormState>();
EditLeadController editLeadController = Get.put(EditLeadController());
AdditionalFieldListModel? item;
var callLog = CallLog();
var call2 = controller.CALL.value;
late Rx<Lead> lead;

class LeadView extends StatefulWidget {
  const LeadView({super.key});

  @override
  State<LeadView> createState() => _LeadViewState();
}

class _LeadViewState extends State<LeadView> {
  @override
  void initState() {
    controller = Get.put(LeadViewController());
    lead = editLeadController.lead;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        floatingActionButton: multipleActionFAB(),
        appBar: commonAppBar('Lead Details'),
        body: const LeadDetails(),
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: Obx(() {
          call2 = controller.CALL.value;
          if (controller.initLoading.value) {
            return const SizedBox.shrink();
          }
          return Container(
            margin: const EdgeInsets.only(bottom: 5, top: 5),
            height: 40,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      child: Center(child: Text('Cancel'.tr)),
                    ),
                  ),
                ),
                Visibility(
                  visible: checkRightWithVisibility(
                          'Lead', 'LEAD_BASIC', 'EDIT') ||
                      checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT'),
                  child: Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 10, right: 10),
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: ElevatedButton(
                        onPressed: () {
                          controller.onLeadEdit();
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.green,
                        ),
                        child: Center(
                          child: IconWithText(
                            'edit'.tr,
                            padding: EdgeInsets.zero,
                            icon: FontAwesome.pencil_solid,
                            iconColor: Colors.white,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class LeadDetails extends StatefulWidget {
  const LeadDetails({
    super.key,
  });

  @override
  State<LeadDetails> createState() => _LeadDetailsState();
}

class _LeadDetailsState extends State<LeadDetails> {
  final ScrollController _singleChildScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.initLoading.value
        ? const SizedBox.shrink()
        : Container(
            margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            child: SingleChildScrollView(
              controller: _singleChildScrollController,
              keyboardDismissBehavior:
               ScrollViewKeyboardDismissBehavior.onDrag,
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  ApprovalPage(
                      margin: const EdgeInsets.all(5),
                      approvalDetail:
                          controller.leadView.value.LastApprovalDetails),
                  //Basic Details
                  const BasicDetails(),
                  //Products
                  CollapsibleCard(
                    textStyle: stCCNonExpandedHeaderTextStyle,
                    visible: checkRightWithVisibility(
                      'Lead', 'LEAD_PROD', 'VIEW') &&
                            controller.showProductTabVisible,
                    header: 'productsTab'.tr,
                    child: controller.editBillingProductList.isNotEmpty
                        ? ListView.builder(
                            // scrollDirection: Axis.vertical,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                             controller.editBillingProductList.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return commonBillingProductsItemBuilder(
                                controller.editBillingProductList[index],
                              );
                            },
                          )
                        : Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(8.0),
                            child: Text('No Records Found'.tr),
                          ),
                  ),
                  //Other Details- additionalFields
                  CommonOtherDetailsWidget(
                    additionalFieldData:
                        controller.leadView.value.AdditionalFieldGroup,
                  ),
                  NotesTab(),
                  CallLogCollapsibleCard(call: call2),
                  LeadDetailsCollapsibleCard(),
                  CollapsibleCard(
                    textStyle: stCCNonExpandedHeaderTextStyle,
                    visible: (hasRights('LEAD_Competitor', 'VIEW') ||
                            hasRole('Administrator')) &&
                        isModuleVisible('LEAD_Competitor'),
                    header: 'Competitors'.tr,
                    child: controller.competitorListing.isNotEmpty
                        ? ListView.separated(
                            physics: const NeverScrollableScrollPhysics(),
                            separatorBuilder:
                                (BuildContext context, int index) =>
                                    const Divider(),
                            itemCount: controller.competitorListing.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return competitorDataListing(
                                  controller.competitorListing[index],
                                  null,
                                  null);
                            },
                          )
                        : Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(8.0),
                            child: Text('No Records Found'.tr),
                          ),
                  ),

                  const ImagesBuilder(),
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
          )
          );
  }
}

class BasicDetails extends StatelessWidget {
  const BasicDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CommonCustomerDetails(
          primaryId: controller.leadView.value.Id.value,
          companyName: controller.leadView.value.CompanyName,
          contactNo: controller.leadView.value.ContactNo,
          customerName: controller.leadView.value.CustomerName,
          email: controller.leadView.value.Email,
          address: controller.leadView.value.CompAddress,
          openCallLog: controller.openCallLog,
          latitude: controller.Latitude,
          longitude: controller.Longitude,
          sendEmailRights: !kIsApprovalPending.value &&
              checkRightWithVisibility('Lead', 'LEAD_LETTERS', 'VIEW'),
          emailCallBack: () async {
            await controller.sendLetter();
          },
        ),
        Card(
          shape: stCardShape,
          elevation: 10,
          color: Colors.white,
          child: Container(
            width: double.maxFinite,
            margin: const EdgeInsets.all(15),
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonOrderNoAndDateWidget(
                  orderNo:
                      '${controller.leadView.value.LeadPrefix ?? ''}${controller.leadView.value.LeadNo}',
                  orderDate: controller.leadView.value.LeadDate,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: IconWithText(
                        getFormatedProductLineCategoryName(
                            controller.leadView.value.ProductCategory,
                            controller.leadView.value.CategoryName,
                            controller.leadView.value.SubCategoryName),
                        customSpace: '  ',
                        icon: FontAwesome.cubes_solid,
                        iconSize: 14,
                      ),
                    ),
                    StatusWidget(
                      controller.leadView.value.StatusName ?? '',
                      colorCode: controller.leadView.value.ColorCode,
                    ),
                  ],
                ),
                IconWithText(
                  controller.leadView.value.LeadAssignees ?? '',
                  visible:
                      !IsNullOrEmpty(controller.leadView.value.LeadAssignees),
                  customSpace: ' ',
                  // textAlign: TextAlign.justify,
                  icon: FontAwesome.user_large_solid,
                  iconSize: 14,
                  showOverflow: true,
                  maxLine: 2,
                ),
                IconWithText(
                  'Created by ${controller.leadView.value.LeadCreatedBy ?? 'N/A'} on ${GetDateInFormat(controller.leadView.value.CreatedDate, showDateTime: true)}',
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
      ],
    );
  }
}

Widget competitorDataListing(
    CompetitorDataListModel competitorItem, Function? edit, Function? delete) {
  bool showWon =
      competitorItem.IsOrderAssigned.toString().toLowerCase() == 'true'
          ? true
          : false;

  return ListTile(
    title: RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black),
        children: [
          TextSpan(text: competitorItem.CompetitorName ?? ''),
          if (showWon)
            const TextSpan(
              text: '\nWon',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    ),
    subtitle: Text(competitorItem.Remarks ?? ''),
    trailing: Padding(
      padding: const EdgeInsets.all(2.0),
      child: Text(
        getCurrencyFormat('₹', competitorItem.Amount),
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: showWon ? Colors.green : Colors.red,
        ),
      ),
    ),
  );
}

multipleActionFAB() {
  return Obx(
    () {
      bool addJobRight = false,
          sendLetterRight = false,
          convertToQuotationRight = false,
          updateGEOLocation = false;
      if (!kIsApprovalPending.value) {
        addJobRight = (kIsDisableFields.isFalse || hasRole('Administrator')) &&
            ((hasRights('LEAD_JOBS', 'ADD') || hasRole('Administrator')) &&
                (isModuleVisible('LEAD_JOBS')));
        sendLetterRight =
            checkRightWithVisibility('Lead', 'LEAD_LETTERS', 'VIEW');

        updateGEOLocation = controller.isGeoLocationAvailable.value;
      }
      bool leadBasic = checkRightWithVisibility('Lead', 'LEAD_BASIC', 'EDIT') ||
          checkRightWithVisibility('Lead', 'LEAD_BASIC', 'ADD');
      bool leadList =
          checkRightWithVisibility('Lead', 'LEAD_LISTING', 'EDIT') ||
              checkRightWithVisibility('Lead', 'LEAD_LISTING', 'ADD');
      convertToQuotationRight = ((leadBasic || leadList) &&
          checkRightWithVisibility('Lead', 'QUO_BASIC_INFO', 'ADD') &&
          (kIsDisableFields.isFalse || hasRole('Administrator')));

      return SpeedDial(
        visible: !KIsLoading.value,
        overlayColor: const Color(0xFFE8EAF6),
        animatedIcon: AnimatedIcons.menu_close,
        children: [
          SpeedDialChild(
              visible: addJobRight,
              label: 'Quick Task',
              child: const Icon(Icons.notes_rounded),
              onTap: () async {
                var map = {
                  'PageType': 'Lead',
                };
                await Get.to(() => const QuickTask(), arguments: map);
                await tasksController.refreshTaskList();
              }),
          SpeedDialChild(
              visible: addJobRight,
              label: 'Add Task',
              child: const Icon(Icons.menu),
              onTap: () async {
                KisFromLead.value = true;
                await Get.toNamed(Routes.CREATE_TASK);
                await tasksController.refreshTaskList();
              }),
          SpeedDialChild(
              visible: updateGEOLocation,
              label: 'Get GEO Location',
              child: const Icon(Icons.pin_drop),
              onTap: () async {
                showAlertDialog('Update Geo Location',
                    'Are you sure you want to update the Geo Location?',
                    onConfirm: () async {
                  Get.back();
                  await controller.saveGeoLocation();
                });
                //
              }),
          SpeedDialChild(
              visible: sendLetterRight,
              label: 'Send Letter',
              child: const Icon(FontAwesome.file_pen_solid),
              onTap: () async {
                await controller.sendLetter();
              }),
          SpeedDialChild(
            visible: convertToQuotationRight,
            label: 'Convert to ${kQuotationName.string}',
            child: const Icon(FontAwesome.file_invoice_dollar_solid),
            onTap: () async {
              await controller.convertLeadToQuotation();
            },
          ),
        ],
      );
    },
  );
}

class CallLogHistory extends StatelessWidget {
  final CallLogList cll;

  const CallLogHistory({super.key, required this.cll});

  @override
  Widget build(BuildContext context) {
    var callLog = cll;
    return CardWiseStructure(
      child: Container(
        decoration:  BoxDecoration(
          color: Colors.white,
          border: Border(left: BorderSide(color: callLog.CallStatusName == 'Interested'
                          ? Colors.green
                          : callLog.CallStatusName == 'Not Interested'
                              ? Colors.red
                              : callLog.CallStatusName ==
                                      'Purchased other Service'
                                  ? Colors.black
                                  : callLog.CallStatusName == 'Call me Later'
                                      ? Colors.orange
                                      : callLog.CallStatusName ==
                                              'Do Not Call Me'
                                          ? Colors.grey
                                          : Colors.blue, width: 4)),
          // border: Border.all(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconWithText(
                    icon: FontAwesome.pencil_solid,
                    iconColor: Colors.grey,
                    callLog.CreatedByName.toString(),
                    style: TextStyle(color: Colors.grey),
                  ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Call Date Time',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    callLog.CallStatusName.toString(),
                    style: TextStyle(
                      color: callLog.CallStatusName == 'Interested'
                          ? Colors.green
                          : callLog.CallStatusName == 'Not Interested'
                              ? Colors.red
                              : callLog.CallStatusName ==
                                      'Purchased other Service'
                                  ? Colors.black
                                  : callLog.CallStatusName == 'Call me Later'
                                      ? Colors.orange
                                      : callLog.CallStatusName ==
                                              'Do Not Call Me'
                                          ? Colors.grey
                                          : Colors.blue, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    callLog.CallDateTime != null
                        ? DateFormat('dd/MM/yyyy hh:mm a')
                            .format(callLog.CallDateTime!)
                        : '-',
                    style: TextStyle(color: Color.fromARGB(255, 63, 59, 59)),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Next Call Date Time',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    callLog.NextCallDateTime != null
                        ? DateFormat('dd/MM/yyyy hh:mm a')
                            .format(callLog.NextCallDateTime!)
                        : '-',
                    style: TextStyle(color: Color.fromARGB(255, 63, 59, 59)),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              callLog.CallDescription.value == null ||
                      callLog.CallDescription.value.isEmpty
                  ? SizedBox.shrink()
                  : IconWithText(
                      icon: FontAwesome.comment_dots_solid,
                      callLog.CallDescription.toString(),
                      maxLine: 30,
                      style: TextStyle(color: Color.fromARGB(255, 63, 59, 59)),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class CallLogCollapsibleCard extends StatelessWidget {
  final List<CallLogList> call;
  const CallLogCollapsibleCard({super.key, required this.call});

  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      header: 'Call Log',
      initiallyExpanded: false,
      child: call2.isNotEmpty
          ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: call2.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return CallLogHistory(
                  cll: call2![index],
                );
              },
            )
          : Container(
              margin: const EdgeInsets.all(15.0),
              child: const Text('No Call Logs',
                  style: TextStyle(fontSize: 15.0, color: Colors.black)),
            ),
    );
  }
}

class LeadDetailsCollapsibleCard extends StatelessWidget {
  const LeadDetailsCollapsibleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      header: 'Lead Details',
      textStyle: stCCNonExpandedHeaderTextStyle,
      child: Align(
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Lead Date',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(controller.leadView.value.LeadDate != null
                    ? DateFormat('dd-MM-yyyy')
                        .format(controller.leadView.value.LeadDate!)
                    : '--',
                  style: TextStyle(color: Colors.grey),
                  ),
          
              SizedBox(height: 10,),
          
              Text('Lead Source',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(controller.leadView.value.LeadSource != null
                    ? controller.leadView.value.LeadSource.toString()
                    : '--',
                  style: TextStyle(color: Colors.grey),
                  ),
          
              SizedBox(height: 10,),
          
              controller.leadView.value.LeadSource.toString() == 'Dealer' || controller.leadView.value.LeadSource.toString() == 'Business Affiliate' || controller.leadView.value.LeadSource.toString() == 'Channel Partners' || controller.leadView.value.LeadSource.toString() == 'Business Directory'
                    ? Text('Channel Partners',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))
                    : controller.leadView.value.LeadSource.toString() == 'Customer Reference'
                    ? Text('Customer Reference',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))
                    : controller.leadView.value.LeadSource.toString() == 'Other'
                    ? Text('Other Source',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))
                    : SizedBox.shrink(),

                  controller.leadView.value.LeadSource.toString() == 'Dealer' || controller.leadView.value.LeadSource.toString() == 'Business Affiliate' || controller.leadView.value.LeadSource.toString() == 'Channel Partners' || controller.leadView.value.LeadSource.toString() == 'Business Directory'
                  ? Text(controller.leadView.value.ChannelPartner ?? '--', style: TextStyle(color: Colors.grey))
                  : controller.leadView.value.LeadSource.toString() == 'Customer Reference'
                  ? Text(controller.leadView.value.CustomerReference ?? '--', style: TextStyle(color: Colors.grey)) 
                  : controller.leadView.value.LeadSource.toString() == 'Other'
                  ? Text(controller.leadView.value.LeadSourceOther ?? '--', style: TextStyle(color: Colors.grey))
                  : SizedBox.shrink(),
              
              SizedBox(height: 10,),
          
              Text('Lead Priority',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(
                  (controller.leadView.value.LeadQuality == null ||
                          controller.leadView.value.LeadQuality ==
                              'Not Available')
                      ? '--'
                      : controller.leadView.value.LeadQuality.toString(),
                  style: TextStyle(color: Colors.grey),
                )
            ],
          ),
        ),
      )
    );
  }
}