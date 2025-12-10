import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/CommonModules/View/popup_customer_view.dart';
import 'package:octabees/Modules/CommonModules/View/popup_search_product_view.dart';
import 'package:octabees/Modules/CommonModules/View/tasks_view.dart';
import 'package:octabees/Modules/MediaGallary/Controller/media_gallary_controller.dart';
import 'package:octabees/Modules/MediaGallary/View/media_gallary_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/additional_field_service.dart';
import '../../../all_models.dart';
import '../../Documents/Controller/documents_controller.dart';
import '../../Others/app_routes.dart';

class EditComplaintController extends GetxController {
  RxBool showLoading = true.obs, loadExtraModules = false.obs;

  var countryId = '';
  List<Widget> additionalFieldsWidgetList = <Widget>[];
  RxList<StateViewModel> stateViewModel = <StateViewModel>[].obs;
  RxList<DistrictViewModel> districtViewModel = <DistrictViewModel>[].obs;
  RxList<CountryViewModel> countryList = <CountryViewModel>[].obs;
  RxList<ProcessStatusView> statusList = <ProcessStatusView>[].obs;
  RxList<DropdownList> stateList = <DropdownList>[].obs;
  RxList<CityViewModel> cityList = <CityViewModel>[].obs;
  // RxList<ComplaintOrder> ordernoList = <ComplaintOrder>[].obs;
  List<dynamic> orderno = <dynamic>[].obs;
  RxList<IDValuePair> productLine = <IDValuePair>[].obs;
  RxList<IDValuePair> complaintCategoryDropDown = <IDValuePair>[].obs;
  RxList<ProductCategoryList> productCategoryList = <ProductCategoryList>[].obs;
  RxList<CommonIdNamePair> userListComplaint = <CommonIdNamePair>[].obs;
  RxList<IDValuePair> errorMessage = <IDValuePair>[].obs;
  RxList<lookup> priorityList = <lookup>[].obs;
  RxList<IDValuePair> productSubCategory = <IDValuePair>[].obs;
  RxList<ProductVariantList> productVariant = <ProductVariantList>[].obs;
  RxList<complaintSubCategory> complaintSubCategoryList =
      <complaintSubCategory>[].obs;
  RxList<TalukaViewModel> talukaList = <TalukaViewModel>[].obs;
  RxList<OrderComplaintList> orderComplaintList = <OrderComplaintList>[].obs;
  var complaint = supportTicket().obs;
  final localStorage = Storage();
  RxList<String> assigneeList = <String>[].obs;
  RxList<String> multComplaintCategory = <String>[].obs;
  final GlobalKey<FormBuilderState> complaintKey =
      GlobalKey<FormBuilderState>();
  var ticketResult = TicketResult().obs;
  bool validateContactNo = false, isStatusDependencyEnable = false;
  RxBool onOrderNoChangeLoading = false.obs,
      updateComplaintSubCategory = false.obs;
  RxList<IDValuePair> complaintTypeList = <IDValuePair>[].obs;
  RxList<DropdownList> dealerList = <DropdownList>[].obs;
  bool showPartnerName = false;
  late APIRepository appService;
  List<String> fieldsToBeValidate = [];
  @override
  void onInit() async {
    try {
      appService = APIRepository();
      // kOrderType = 'Ticket'; //add task order type is ticket
      kOrderType = 'Complaint'; //for photo document order type is complaint
      kIsApprovalPending.value = false;
      var arg = Get.arguments;
      if (arg != null) {
        KBasicInfoId.value = (arg ?? '').toString();
      }
      String cookiesStringValue = '';
      cookiesStringValue = await localStorage.getItem('ValidateContactNo');
      validateContactNo = false;
      if (cookiesStringValue.hasValue &&
          cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
        validateContactNo = true;
      }
      cookiesStringValue =
          await localStorage.getItem('IsStatusDependencyEnable');
      if (cookiesStringValue.hasValue &&
          cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
        isStatusDependencyEnable = true;
      }
      cookiesStringValue =
          await localStorage.getItem('DealerSelectionInComplaints');
      if (cookiesStringValue.hasValue &&
          cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
        showPartnerName = true;
      }
      complaintTypeList.clear();

      await clearAllData();
      getComplaintType();
    } catch (ex) {
      showLoading.value = false;
    }
    super.onInit();
  }

  @override
  void onReady() async {
    try {
      await onInitCall();
    } catch (ex) {
      Get.back();
    }

    super.onReady();
  }

  void onDispose() async {
    complaint.value = supportTicket();
    kOrderType = '';
    KBasicInfoId.value = '';
    kProductline = '';
    KIsLoading.value = false;
    additionalFieldsWidgetList.clear();
    kIsApprovalPending.value = false;
    Get.delete<EditComplaintController>();
    Get.delete<DocumentLibraryController>();
    Get.delete<MediaGallaryController>();
    super.onDelete();
  }

  clearAllData() async {
    kIsApprovalPending.value = false;
    complaint.value = supportTicket();
    stateList.clear();
    cityList.clear();
    districtViewModel.clear();
    talukaList.clear();
    userListComplaint.clear();
    statusList.clear();
    additionalFieldsWidgetList.clear();
    productLine.clear();
    complaintCategoryDropDown.clear();
    productCategoryList.clear();
    priorityList.clear();
    productSubCategory.clear();
    productVariant.clear();
    complaintSubCategoryList.clear();
  }

  onInitCall() async {
    try {
      KIsLoading.value = true;
      showLoading.value = true;
      getDealerList();
      //START basicInfo related code
      if (KBasicInfoId.value.isEmpty) {
        //newcase
        KBasicInfoId.value = '';
        assigneeList.add(KUserId);

        await getPriorityList();
        await getProductLineByUser(); //productLine
        await getCategoryTypeByName(); //complaintCategory

        // await GetProductVariantByIds(); //dependent upon product line
        // await GetComplaintSubCategoryById();
      } else {
        //edit case

        await getTicketListById(KBasicInfoId.value);
      }
      showLoading.value = false;
      KIsLoading.value = false;
    } catch (ex) {
      showLoading.value = false;
      KIsLoading.value = false;
      InsertLog(ex);
      showToastMessage('Error Occured while Fetching Data');
    }
    await Future.delayed(const Duration(milliseconds: 300), () {
      loadExtraModules.value = true;
      mediaGalleryController.checkRights();
    });
  }

  getComplaintType() {
    try {
      complaintTypeList.clear();
      if (isModuleVisible('INV_BASIC_INFO')) {
        var once = IDValuePair();
        once.Id = 'Invoice';
        once.Name = 'Invoice';
        complaintTypeList.add(once);
      }
      if (isModuleVisible('CUST_BASIC_INFO')) {
        var once = IDValuePair();
        once.Id = 'CustomerOrder';
        once.Name = 'Project';
        complaintTypeList.add(once);
      }
      if (isModuleVisible('CUSTNEW_BASIC_INFO')) {
        var once = IDValuePair();
        once.Id = 'CustomerOrderNew';
        once.Name = 'Customer Order';
        complaintTypeList.add(once);
      }
      if (isModuleVisible('OMPROJECTS_BASIC')) {
        var once = IDValuePair();
        once.Id = 'OMProjects';
        once.Name = 'O&M Projects';
        complaintTypeList.add(once);
      }
      if (isModuleVisible('CUSTOMER_DETAILS')) {
        var once = IDValuePair();
        once.Id = 'Customer';
        once.Name = 'Customer';
        complaintTypeList.add(once);
      }
      complaintTypeList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getTicketListById(id) async {
    try {
      var response = await appService.GetDetailsById(
          'SupportTicket', 'GetTicketListById', '$id');
      if (response != null) {
        complaint.value = supportTicket.fromJson(response);
        complaint.value.CompanyName =
            '${complaint.value.CompanyName.value}(${complaint.value.ContactName.value})';
        kProductline = complaint.value.ProductLineId.value;
        kIsApprovalPending.value =
            complaint.value.LastApprovalDetails?.IsApprovalPending ?? false;
        assigneeList.clear();
        for (assignToList assignee in complaint.value.AssignToList ?? []) {
          assigneeList.add(assignee.AssignToId.value);
        }
        assigneeList.refresh();
        multComplaintCategory.clear();
        for (ComplaintCategoryListVM complaintCat
            in complaint.value.ComplaintCategoryList ?? []) {
          multComplaintCategory.add(complaintCat.ComplaintCategoryId.value);
        }
        multComplaintCategory.refresh();
        await getComplaintSubCategoryById();

        if (complaint.value.OrderType.hasValue) {
          await getSearchOrderListForComplaint(complaint.value.OrderType.value);
        }
        if (complaint.value.ProductLineId.hasValue) {
          getProductCategoryByProductLineComplain(
              complaint.value.ProductLineId.value);
          getProductVariantByIds(complaint.value.ProductLineId.value);
        }
        if (complaint.value.ProductCategory.hasValue) {
          getProductCategoryByParentId(complaint.value.ProductCategory.value);
        }
        if (complaint.value.ProductLineId.hasValue) {
          await getAdditionalfields();
        }
        if (complaint.value.CompanyName.isEmpty &&
            complaint.value.ContactName.hasValue) {
          complaint.value.CompanyName = complaint.value.ContactName;
        }

        await getProductLineByUser();
        getUserListForComplaint(
            complaint.value.ProductLineId, complaint.value.OrderId);
        await getCategoryTypeByName();
        await getErrorMessageProductWise();
        await getPriorityList();
        await getOrderStatusById(complaint.value.ProductLineId);
        complaint.refresh();
      }
    } catch (ex) {
      InsertLog(ex);
    }
  }

  getUserListForComplaint(String? productLineId, String? orderId) async {
    try {
      if (productLineId.hasValue) {
        var response = await appService.GetDetailsById(
            'SupportTicket',
            'GetUserListForComplaint',
            '$productLineId?param_1=ComplaintAssignTo&param_2=$orderId');
        if (response != null) {
          userListComplaint.value = List<CommonIdNamePair>.from(
              response.map((x) => CommonIdNamePair.fromJson(x)));

          if (KBasicInfoId.value.isEmpty) {
            assigneeList.clear();
            assigneeList.add(KUserId);
          }
        }
      }
    } catch (e) {
      InsertLog(e);
    }
    userListComplaint.refresh();
  }

  getOrderStatusById(productLineId) async {
    try {
      bool isStatusDependent = false;
      if (complaint.value.Id.hasValue) {
        if (isStatusDependencyEnable == true && !hasRole('Administrator')) {
          isStatusDependent = true;
        }
      }

      if (complaint.value.ProductLineId.hasValue) {
        if (isStatusDependent && complaint.value.Status.hasValue) {
          var response = await appService.GetDetailsById(
              'Order', 'GetOrderVisibleStatusById', complaint.value.Status);
          if (response != null) {
            statusList.value = List<ProcessStatusView>.from(
                response.map((x) => ProcessStatusView.fromJson(x)));
            if (statusList.length == 1) {
              complaint.value.Status = statusList.first.ProcessStatusId;
            } else {
              if (complaint.value.Id.isEmpty) {
                setStatusNew();
              }
            }
          }
        } else {
          var response = await appService.GetDetailsWithoutId('Order',
              'GetOrderStatusById?ProcessLineId=$productLineId&ProcessFor=Complaint&OrderId=&ProcessStatusType=Status&CategoryId=&SubCategoryId=');
          // 'GetOrderStatusById?ProcessLineId=${supportTicketModel.value.ProductLineId.value}&ProcessFor=Complaint&OrderId=null&ProcessStatusType=Status&CategoryId=null&SubCategoryId=null');
          if (response != null) {
            statusList.value = List<ProcessStatusView>.from(
                response.map((x) => ProcessStatusView.fromJson(x)));
          }
        }
      }
      await getDynamicValidation();
    } catch (e) {
      InsertLog(e);
    }
    statusList.refresh();
  }

  getProductLineByUser() async {
    try {
      var response =
          await appService.GetDetailsWithoutId('Order', 'GetProductLineByUser');
      if (response != null) {
        productLine.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    productLine.refresh();
  }

  getCategoryTypeByName() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'CommonHR', 'GetCategoryTypeByName?Name=TicketCategory');
      if (response != null) {
        complaintCategoryDropDown.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    complaintCategoryDropDown.refresh();
  }

  getProductCategoryByProductLineComplain(String productLineId) async {
    try {
      productCategoryList.clear();

      var response = await appService.GetDetailsWithoutId('SupportTicket',
          'GetProductCategoryByProductLineComplain?Id=$productLineId');
      if (response != null) {
        productCategoryList.value = List<ProductCategoryList>.from(
            response.map((x) => ProductCategoryList.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    productCategoryList.refresh();
  }

  getErrorMessageProductWise() async {
    try {
      var response = await appService.GetDetailsWithoutId('Product',
          'GetErrorMessageProductWise?Id=${complaint.value.ProductCategory.value}&param_1=${complaint.value.ProductVariantId.value}');
      if (response != null) {
        errorMessage.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    errorMessage.refresh();
  }

  getPriorityList() async {
    try {
      var response = await appService.GetDetailsWithoutId(
          'SupportTicket', 'GetPriorityList');
      if (response != null) {
        priorityList.value =
            List<lookup>.from(response.map((x) => lookup.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    priorityList.refresh();
  }

  getProductCategoryByParentId(String productCategoryId) async {
    try {
      productSubCategory.clear();

      var response = await appService.GetDetailsWithoutId('ProductCategory',
          'GetProductCategoryByParentId?Id=$productCategoryId');
      if (response != null) {
        productSubCategory.value = List<IDValuePair>.from(
            response.map((x) => IDValuePair.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    productSubCategory.refresh();
  }

  getProductVariantByIds(String productLineId) async {
    try {
      productVariant.clear();

      var response = await appService.GetDetailsWithoutId('Common',
          'GetProductVariantByIds/$productLineId?param_1=&param_2=&param_3=IsForSale&param_4=');
      if (response != null) {
        productVariant.value = List<ProductVariantList>.from(
            response['items'].map((x) => ProductVariantList.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    productVariant.refresh();
  }

  getComplaintSubCategoryById() async {
    try {
      updateComplaintSubCategory.value = true;
      var category = multComplaintCategory.join(',');

      var response = await appService.GetDetailsWithoutId(
          'SupportTicket', 'GetComplaintSubCategoryById?Id=$category');
      if (response != null) {
        complaintSubCategoryList.value = List<complaintSubCategory>.from(
            response.map((x) => complaintSubCategory.fromJson(x)));
      }
    } catch (e) {
      InsertLog(e);
    }
    updateComplaintSubCategory.value = false;
    complaintSubCategoryList.refresh();
  }

  deleteTicketById(String id) async {
    try {
      var response = await appService.GetDetailsById(
          'SupportTicket', 'DeleteTicketById', id);
      if (response != null) {
        Get.back();
        showToastMessage('Complaint Deleted Successfully', Type: 1);
      } else {
        Get.back();
        showToastMessage('Error In Deleting Complaint ', Type: 2);
      }
    } catch (ex) {
      rethrow;
    }
  }

  saveTicket() async {
    KIsLoading.value = true;
    try {
      complaint.value.BranchId = KBranchId;
      complaint.value.SupportTicketAssignees?.clear();
      complaint.value.SupportTicketAssignees = [];
      for (var assignee in assigneeList) {
        var item = supportTicketAssignees();
        item.AssignTo = assignee;
        complaint.value.SupportTicketAssignees?.add(item);
      }
      complaint.value.ComplaintCategory?.clear();
      complaint.value.ComplaintCategory = [];

      for (var compcat in multComplaintCategory) {
        var category = complaintCategory();
        category.ComplaintCategoryId = compcat;
        complaint.value.ComplaintCategory?.add(category);
      }

      var response = await appService.SaveData(
          'SupportTicket', 'SaveTicket', complaint.value.toJson());
      if (response != null) {
        ticketResult.value = TicketResult.fromJson(response);
        complaint.value.Id = ticketResult.value.Id;
        KBasicInfoId.value = ticketResult.value.Id.value;
        await saveAdditionalFields(() {});
        showToastMessage('Complaint Saved Successfully', Type: 1);
        KIsLoading.value = true;
        showLoading.value = true;
        await getTicketListById(ticketResult.value.Id);
        showLoading.value = false;
        KIsLoading.value = false;
      }

      KIsLoading.value = false;
    } catch (ex) {
      KIsLoading.value = false;

      InsertLog(ex);
      rethrow;
    }
  }

  onProductItemTap() async {
    try {
      showLoading.value = true;
      var jsonValue = await Get.to(() => const SearchProductPopUp(),
          arguments: [
            complaint.value.ProductLineId,
            complaint.value.ProductCategory
          ]);
      if (jsonValue != null) {
        var returnedValues = ProductList.fromJson(jsonValue);
        complaint.value.ProductName = returnedValues.Name;
        complaint.value.ProductVariantId = returnedValues.ProductVariantId;
        getErrorMessageProductWise();

        showLoading.value = false;
      }
    } catch (e) {
      InsertLog(e);
    }

    showLoading.value = false;
  }

  getSearchOrderListForComplaint(String orderTypes) async {
    try {
      orderComplaintList.clear();

      if (KBasicInfoId.value.isEmpty || complaint.value.CompanyId.isEmpty) {
        var response = await appService.GetDetailsWithoutId('SupportTicket',
            'GetSearchOrderListForComplaint?OrderId=${complaint.value.OrderNo.value} &CompanyId=${complaint.value.CompanyName.value}&ContactNo=${complaint.value.ContactNo.value}&OrderType=$orderTypes&BranchId=$KBranchId&FileNo=&ConsumerNo=');

        if (response != null) {
          orderComplaintList.value = List<OrderComplaintList>.from(
              response.map((x) => OrderComplaintList.fromJson(x)));
          for (var item in orderComplaintList) {
            item.OrderNo = '${item.OrderNo} ${item.CustomerName}';
          }
        }
      } else {
        var response = await appService.GetDetailsWithoutId('Order',
            'getOrderNoData?Id=${complaint.value.CompanyId}&BranchId=$KBranchId');
        if (response != null) {
          List<ComplaintOrder> templist = List<ComplaintOrder>.from(
              response.map((x) => ComplaintOrder.fromJson(x)));
          orderComplaintList.clear();
          for (ComplaintOrder item in templist) {
            OrderComplaintList item1 = OrderComplaintList();
            item1.Address1 = item.Address1;
            item1.Address2 = item.Address2;

            item1.CustomerName = item.EntityName;
            item1.OrderID = item.OrderId;
            item1.EntityID = item.CompanyId;
            item1.OrderNo =
                '${item.Name} ${item.EntityName}(${item.ContactName})';
            orderComplaintList.add(item1);
          }
        }
      }
      // if (orderComplaintList.length == 1) {
      //   complaint.value.OrderId = orderComplaintList.first.Id;
      //   complaint.refresh();
      // }
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }

  showBusinessPopup(String? search) async {
    showLoading.value = true;
    KIsLoading.value = true;
    try {
      var result =
          await Get.to(() => const CustomerPopUpPage(), arguments:   {'search': search});
      if (result != null) {
        CsvLead item = CsvLead.fromJson(result);
        complaint.value.CompanyId = item.Id.value;
        complaint.value.CompanyName =
            '${item.CustomerName ?? result["EntityName"] ?? ""}(${item.ContactName.value})';
        complaint.value.ContactNo = item.ContactNo.value;
        complaint.value.EmailAddress = item.EmailId.value;
        complaint.value.ProductLineId = item.ProductLineId.value;
        kProductline = item.ProductLineId.value;
        await onProductLineChange(complaint.value.ProductLineId.value);
        if (complaint.value.OrderType.hasValue) {
          await getSearchOrderListForComplaint(complaint.value.OrderType.value);
        }
        complaint.refresh();
      }
    } catch (ex) {
      InsertLog(ex);
    }
    showLoading.value = false;
    KIsLoading.value = false;
  }

  //FAB
  multiFloatingActionButton() {
    if (KBasicInfoId.string.isNotEmpty && !kIsApprovalPending.value) {
      return SpeedDial(
        visible: hasRights('COMPAINT_JOBS', 'ADD') || hasRole('Administrator'),
        animatedIcon: AnimatedIcons.menu_close,
        children: [
          SpeedDialChild(
              label: 'Add Task',
              child: const Icon(Icons.add),
              onTap: () async {
                await Get.toNamed(Routes.CREATE_TASK);
                KJobId.value = '';
                await tasksController.refreshTaskList();

                KIsLoading.value = false;
              }),
          // SpeedDialChild(
          //     label: 'Quick task',
          //     child: const Icon(Icons.notes_rounded),
          //     onTap: () async {
          //       var map = {
          //         'PageType': kOrderType,
          //       };
          //       await Get.to(() => const QuickTask(), arguments: map);
          //       await tasksController.refreshTaskList();
          //       KJobId.value = '';
          //       KIsLoading.value = false;
          //     }),
        ],
      );
    }
  }

  onOrderNoChanged(OrderComplaintList newValue) async {
    KIsLoading.value = true;
    showLoading.value = true;
    try {
      complaint.value.OrderId = newValue.OrderID;
      complaint.value.OrderNo = newValue.OrderNo;

      complaint.value.CompanyName = newValue.CustomerName.value;
      complaint.value.CompanyId = newValue.EntityID.value;
      complaint.value.ContactNo = newValue.ContactNo.value;
      if (KBasicInfoId.string.isEmpty) {
        complaint.value.ProductLineId = newValue.ProductLineId.value;
        if (complaint.value.ProductLineId.hasValue) {
          await getUserListForComplaint(complaint.value.ProductLineId, null);
          await getProductCategoryByProductLineComplain(
              complaint.value.ProductLineId.value);
          await getOrderStatusById(complaint.value.ProductLineId);
          await setStatusNew();
          await getProductVariantByIds(complaint.value.ProductLineId.value);
        }
      }
      complaint.refresh();
    } catch (ex) {
      InsertLog(ex);
    }
    showLoading.value = false;
    KIsLoading.value = false;
  }

  setStatusNew() {
    try {
      var status = statusList.firstWhereOrNull((p0) =>
          ((p0.Name.value).toLowerCase().replaceAll(' ', '') == 'new' ||
              (p0.Name.value).toLowerCase().replaceAll(' ', '') == 'draft'));
      if (status != null) {
        complaint.value.Status = status.Id.value;
      }
    } catch (e) {
      InsertLog(e);
    }
  }

  getAdditionalfields() async {
    clearAdditionalFields();
    additionalFieldsWidgetList.clear();
    additionalFieldsWidgetList = await GetAdditionalField(
      complaint.value.ProductLineId,
      'Complaint',
      null,
      null,
    );
  }

  onProductLineChange(String id) async {
    try {
      KIsLoading.value = true;
      kProductline = id;
      complaint.value.ProductLineId = id;
      complaint.value.ProductCategory = '';
      complaint.value.SubProductCategory = '';
      complaint.value.ProductVariantId = '';
      complaint.value.ProductName = '';
      productCategoryList.clear();
      productSubCategory.clear();
      productVariant.clear();
      await getProductCategoryByProductLineComplain(id);
      await getProductVariantByIds(id);
      await getUserListForComplaint(complaint.value.ProductLineId, '');
      await getOrderStatusById(complaint.value.ProductLineId.value);
      setStatusNew();
      await getDynamicValidation();
      await getAdditionalfields();
      complaint.refresh();
      KIsLoading.value = false;
    } catch (ex) {
      InsertLog(ex);
      KIsLoading.value = false;
    }
  }

  getDealerList() async {
    try {
      if (showPartnerName) {
        var response = await appService.GetDetailsByExtraParam(
            'Order',
            'GetDealerDrowpdown',
            KBranchId,
            jsonEncode(KUserRole.split(',').toList()),
            null);
        if (response != null) {
          dealerList.value = List<DropdownList>.from(
              response.map((e) => DropdownList.fromJson(e)));
        }
      }
      dealerList.refresh();
    } catch (e) {
      InsertLog(e);
    }
  }

  getDynamicValidation() async {
    if (complaint.value.Status.hasValue) {
      await applyValidations(
        appService,
        (List<String> value) {
          fieldsToBeValidate = value;
        },
        leadStatus: complaint.value.Status,
        productLineId: complaint.value.ProductLineId,
      );
    }
  }

  bool checkDynamicFieldValidaion(String fieldName) {
    for (var item in fieldsToBeValidate) {
      if (item.replaceAll(' ', '').toLowerCase() ==
          fieldName.replaceAll(' ', '').toLowerCase()) {
        return true;
      }
    }

    return false;
  }
}
