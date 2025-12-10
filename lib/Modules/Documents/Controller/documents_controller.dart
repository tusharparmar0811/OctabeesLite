// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';

class DocumentLibraryController extends GetxController {
  var folderList = <DocumentListVM>[].obs;
  var isDocumentLoadig = false.obs;
  var docSearch = DocumentSearch();
  RxList<DocumentListVM> parentIdList = <DocumentListVM>[].obs;
  RxString folderPath = '/'.obs;
  RxBool showRight = false.obs,
      editRight = false.obs,
      disableExternalUpload = false.obs;
  String screencode = '';
  late Storage localStorage;
  bool isDocumentUploaded = false;

  @override
  void onInit() {
    localStorage = Storage();
    docSearch.ReferenceId = KBasicInfoId.string;
    docSearch.PageType = kOrderType;
    folderList.clear();
    checkRights();
    super.onInit();
  }

  @override
  void onReady() async {
    isDocumentUploaded = false;

    await setVariablesFromLocalStorage();
    super.onReady();
  }

  setVariablesFromLocalStorage() async {
    String cookiesStringValue = '';
    cookiesStringValue = await localStorage.getItem('DisableExternalUpload');
    if (!IsNullOrEmpty(cookiesStringValue) &&
        cookiesStringValue.replaceAll(' ', '').toLowerCase() == 'true') {
      disableExternalUpload.value = true;
    }
    disableExternalUpload.refresh();
  }

  void onDispose() async {
    folderPath.value = '/';
    parentIdList.clear();
    folderList.clear();
    showRight.value = false;
    editRight.value = false;
    Get.delete<DocumentLibraryController>();
    super.onDelete();
  }

  @override
  void onClose() {
    showRight.value = false;
    editRight.value = false;
    super.onClose();
  }

  setRights() {
    // TODO: Set Rights Here
    /* set Order wise screencode over here && Right code can be in any case (lower/caps)*/
    if (kOrderType == 'Lead') {
      screencode = 'LEAD_DOCUMENTS';
    } else if (kOrderType == 'Quotation') {
      screencode = 'QUO_DOCUMENTS';
    } else if (kOrderType == 'Costing') {
      screencode = 'COST_DOCUMENTS';
    } else if (kOrderType == 'CustomerOrderNew') {
      screencode = 'CUSTNEW_DOCUMENTS';
    } else if (kOrderType == 'CustomerOrder') {
      screencode = 'CUST_DOCUMENTS';
    } else if (kOrderType == 'PurchaseOrder') {
      screencode = 'PURC_DOCUMENTS';
    } else if (kOrderType == 'Invoice') {
      screencode = 'INV_DOCUMENTS';
    } else if (kOrderType == 'Bill Receipt') {
      screencode = 'BILL_DOCUMENTS';
    } else if (kOrderType == 'OMProjects') {
      screencode = 'OMP_DOCUMENTS';
    } else if (kOrderType == 'Complaint') {
      screencode = 'COMPAINT_DOCUMENTS';
    } else if (kOrderType == 'AMC') {
      screencode = 'AMC_DOC';
    } else if (kOrderType == 'Contractor') {
      screencode = 'CONTRACTOR_DOC';
    } else if (kOrderType == 'Customer') {
      screencode = 'CUSTOMER_DOC';
    } else if (kOrderType == 'Dealer') {
      screencode = 'DEALER_DOC';
    } else if (kOrderType == 'Vendor') {
      screencode = 'VENDOR_DOC';
    } else if (kOrderType == 'Tender') {
      screencode = 'TENDER_DOCUMENTS';
    } else if (kOrderType == 'EmployeeProfile') {
      screencode = 'EMPDOCUMENTS_BASIC';
    } else if (kOrderType == 'DPR') {
      screencode = 'DPR_DOC';
    } else if (kOrderType == 'SubOrder') {
      screencode = 'CUST_DOCUMENTS';
    }
  }

  checkRights() async {
    //this function will check the Rights
    await setRights();
    showRight.value = (!IsNullOrEmpty(kProcessId) ||
        ((hasRights(screencode, 'VIEW') || hasRole('Administrator')) &&
            isModuleVisible(screencode)));
    editRight.value = (!IsNullOrEmpty(kProcessId) ||
        ((hasRights(screencode, 'EDIT') || hasRole('Administrator')) &&
            isModuleVisible(screencode)));
    showRight.refresh();
    editRight.refresh();
  }

  refreshList() async {
    String parentId = parentIdList.isEmpty ? '' : (parentIdList.last.Id ?? '');
    if (IsNullOrEmpty(parentId)) {
      await getDocumentList();
    } else {
      await getFileListById();
    }
  }

  getDocumentList() async {
    try {
      isDocumentLoadig.value = true;
      var appServices = APIRepository();
      var response;
      if (IsNullOrEmpty(kProcessId)) {
        response = await appServices.GetDetailsWithoutId(
          'Lead',
          'GetFolderList?ProductLineId=$kProductline&DocumentFor=$kOrderType&ReferenceId=${KBasicInfoId.string}',
        );
      } else {
        var res = await appServices.GetDetailsWithoutId('Order',
            'GetProcessDocuments?Id=${KBasicInfoId.value}&param_1=$kProcessId');
        if (res != null &&
            res.length > 0 &&
            res[0] != null &&
            res[0]['DocumentList'] != null) {
          response = res[0]['DocumentList'];
        }
      }
      if (response != null) {
        var folderListTemp = List<DocumentListVM>.from(
            response.map((x) => DocumentListVM.fromJson(x)));

        folderList = <DocumentListVM>[].obs;

        for (var value1 in folderListTemp) {
          if (value1.LookupParentId != null) {
            for (var value2 in folderListTemp) {
              if (value1.LookupParentId == value2.DocumentTypeId) {
                value1.ParentId = value2.Id;
              }
            }
          }
        }

        for (var obj in folderListTemp) {
          if (obj.ParentId == null) {
            var comment = obj.ClientComment;

            // Trim comment to 500 chars
            if (comment != null && comment.length > 500) {
              comment = comment.substring(0, 500) + '...';
            }

            obj.Comment = comment;

            // obj.Href ='/Uploads/Documents/$KTenantId/${obj.UniqueDocumentName}${obj.DocumentType}';

            // ApprovedStatus conversion
            if (obj.ApprovedStatus != null && obj.ApprovedStatus!.isNotEmpty) {
              if (obj.ApprovedStatus!.toLowerCase() == 'false') {
                obj.ApprovedStatus = 'Rejected';
              } else if (obj.ApprovedStatus!.toLowerCase() == 'true') {
                obj.ApprovedStatus = 'Approved';
              } else {
                obj.ApprovedStatus = null;
              }
            } else {
              obj.ApprovedStatus = null;
            }

            // CustomerStatus conversion
            // if (obj.CustomerStatus != null) {
            //   if (obj.CustomerStatus == false) {
            //     obj.CustomerStatus = 'Rejected';
            //   } else if (obj.CustomerStatus == true) {
            //     obj.CustomerStatus = 'Approved';
            //   } else {
            //     obj.CustomerStatus = null;
            //   }
            // } else {
            //   obj.CustomerStatus = null;
            // }

            // IsForCustomer assignment
            obj.IsForCustomer = obj.IsForCustomer == true;

            // UploadBy null or empty check
            obj.UploadBy = (obj.UploadBy != null && obj.UploadBy!.isEmpty)
                ? null
                : obj.UploadBy;

            // Direct assignments
            obj.CustomerComment = obj.CustomerComment;
            // obj.TempDocumentName = obj.DocumentName;
            // obj.IsDocRename = false;

            folderList.add(obj);
          }
        }

        if (folderList.isNotEmpty) {
          folderList.value = folderList()
            ..sort((a, b) {
              // Handle nullable 'order'
              int orderA = a.Order ?? 0;
              int orderB = b.Order ?? 0;

              int orderCompare = orderA.compareTo(orderB);
              if (orderCompare != 0) return orderCompare;

              // Assuming createdDate is non-null. If nullable, handle like above.
              if (a.CreatedDate == null && b.CreatedDate == null) return 0;
              if (a.CreatedDate == null) return 1; // a is "after" b
              if (b.CreatedDate == null) return -1; // b is "after" a
              return b.CreatedDate!.compareTo(a.CreatedDate!); // descending
            });
        }
      }
      isDocumentLoadig.value = false;
      update();
    } catch (ex) {
      isDocumentLoadig.value = false;
      InsertLog(ex);
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
    }
  }

  getFileListById() async {
    isDocumentLoadig.value = true;
    docSearch.ReferenceId = KBasicInfoId.string;
    docSearch.PageType = kOrderType;
    docSearch.ParentId =
        (parentIdList.isEmpty ? '' : (parentIdList.last.Id ?? ''));
    docSearch.DocumentTypeId =
        (parentIdList.isEmpty ? '' : (parentIdList.last.DocumentTypeId ?? ''));
    var response = await APIRepository()
        .SaveData('Lead', 'GetFileListById', docSearch.toJson());
    folderList.value = List<DocumentListVM>.from(
        response.map((x) => DocumentListVM.fromJson(x)));

    if (docSearch.ParentId != null) {
      var t1 = folderList.where((x) => x.ParentId == docSearch.ParentId);
      if (t1.isNotEmpty) {
        folderList.value = t1.toList();
      }
    }

    isDocumentLoadig.value = false;
    update();
  }

  getFAB() {
    if (!kIsApprovalPending.value &&
        (kIsDisableFields.isFalse || hasRole('Administrator')) &&
        !IsNullOrEmpty(KBasicInfoId.value) &&
        editRight.isTrue &&
        kShowAddDocument.value) {
      return Obx(() {
        return Visibility(
          visible: ((parentIdList.isNotEmpty && disableExternalUpload.isTrue) ||
              disableExternalUpload.isFalse),
          child: FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () async {
              KIsLoading.value = true;
              RxInt showUploaded = 0.obs;
              RxInt showTotal = 1.obs;
              showpercent(showUploaded, showTotal);
              var parent = parentIdList.lastOrNull;

              var response = await uploadFileService(
                  documentTypeId:
                      (parent == null ? '' : (parent.DocumentTypeId ?? '')),
                  isForCustomer: false,
                  isDocument: true,
                  parentId: (parent == null ? '' : (parent.Id ?? '')),
                  documentList: folderList.toList(),
                  onSendProgress: (int uploaded, int total) {
                    showUploaded.value = uploaded;
                    showTotal.value = total;
                    showUploaded.refresh();
                    if (uploaded == total) {
                      isDocumentUploaded = true;
                    }
                  });
              if (parent != null && response != null) {
                // when user upload the document first time and no document is available
                // then a folder will be created in document table and then it should be updated in our list
                // because first time's Id is a Temp Id provided by Sql
                if (parent.Id != response[0]['ParentId']) {
                  parent.Id = response[0]['ParentId'];
                }
              }
              Get.back();
              await refreshList();
              KIsLoading.value = false;
            },
          ),
        );
      });
    }
  }

  clearDocumentList() {
    folderList.clear();
  }
  //   return SpeedDial(
  //     animatedIcon: AnimatedIcons.menu_close,
  //     children: [
  //       SpeedDialChild(
  //           label: 'Create Folder',
  //           child: const Icon(Icons.folder_shared_rounded),
  //           onTap: () {
  //             showToastMessage('functionality available soon...');
  //           }),
  //       SpeedDialChild(
  //           visible: editRight,
  //           label: 'Upload File',
  //           child: const Icon(Icons.file_open),
  //           onTap: () async {
  //             KIsLoading.value = true;
  //             var response = await uploadFileService(
  //               isDocument: true,
  //               parentId:
  //                   (parentIdList.isEmpty ? '' : (parentIdList.last.Id ?? '')),
  //             );
  //             await refreshList();
  //             KIsLoading.value = false;
  //           })
  //     ],
  //   );
  // }
}
