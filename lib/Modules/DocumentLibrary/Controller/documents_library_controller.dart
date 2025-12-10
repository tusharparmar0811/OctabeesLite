import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

class DocumentLibraryMainController extends GetxController {
  var draw = 1;
  int start = 0;
  int totalRecords = 0;
  var folderList = <DocumentListVM>[].obs;
  var isDocumentLoadig = false.obs;
  var docSearch1 = MainDocumentLibrary();
  var docSearch = DocumentSearch();
  var search = SearchDocumentLibrary();
  RxList<DocumentListVM> parentIdList = <DocumentListVM>[].obs;
  RxString folderPath = ''.obs;
  RxBool showRight = false.obs,
      editRight = false.obs,
      disableExternalUpload = false.obs;
  String screencode = '';
  late Storage localStorage;
  bool isDocumentUploaded = false;
  String parentFolderId = '';
  RxList parentFolderIdList = [].obs;
  var progress = 0.0.obs;
  String documentLocation = '';
  String cookiesStringValue = '';

  @override
  void onInit() {
    localStorage = Storage();
    docSearch.ReferenceId = KBasicInfoId.string;
    docSearch.PageType = kOrderType;
    folderList.clear();
    parentIdList;
    super.onInit();
  }

  @override
  void onReady() async{
    await setValueFromStorage();
    if(cookiesStringValue.hasValue) {
      documentLocation = '$KURL/CUD/$KTenantId/Documents/';
    } else {
      documentLocation = '$KURL/Uploads/Documents/$KTenantId/';
    }
  }
  
  refreshList() async {
    String parentId = parentIdList.isEmpty ? '' : (parentIdList.last.Id ?? '');
    if (IsNullOrEmpty(parentId)) {
      await getDocumentList();
    } else {
      await getFileListById(parentId);
    }
  }

  void onDispose() {
    parentIdList.clear();
    Get.delete<DocumentLibraryMainController>();
  }

  Future<void> setValueFromStorage() async{
    

    cookiesStringValue = await localStorage
        .getItem('IsMultipleTenant');
    cookiesStringValue;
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
        folderList.value = List<DocumentListVM>.from(
            response.map((x) => DocumentListVM.fromJson(x)))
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

        for (var value1 in folderList) {
          if (value1.LookupParentId != null) {
            for (var value2 in folderList) {
              if (value1.LookupParentId == value2.DocumentTypeId) {
                value1.ParentId = value2.Id;
              }
            }
          }
        }
        folderList.value = List<DocumentListVM>.from(
            response.map((x) => DocumentListVM.fromJson(x)));
      }
      isDocumentLoadig.value = false;
      update();
    } catch (ex) {
      isDocumentLoadig.value = false;
      InsertLog(ex);
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
    }
  }

  getFolderList() async {
    try {
      isDocumentLoadig.value = true;
      var appServices = APIRepository();
      search.TenantId = KTenantId;
      search.Type = (!IsNullOrEmpty(search.ParentId) ? null : 'folder');
      search.ParentId = (IsNullOrEmpty(search.ParentId) ? '' : search.ParentId);
      search.length = 15;
      var response = await appServices.SaveData(
          'DocumentLibrary', 'GetFolderList', search.toJson());
      response;

      if (response != null) {
        start += kLength;
        draw += 1;

        totalRecords = response['recordsFiltered'];
        folderList.value = List<DocumentListVM>.from(
            response['data'].map((x) => DocumentListVM.fromJson(x)));
      }
      isDocumentLoadig.value = false;
      update();
    } catch (ex) {
      isDocumentLoadig.value = false;
      InsertLog(ex);
      showToastMessage('An Error Occure While Fetching Data!', Type: 2);
    }
  }

  getFileListById(Id) async {
    isDocumentLoadig.value = true;
    docSearch.ReferenceId = KBasicInfoId.string;
    docSearch.PageType = kOrderType;
    docSearch.ParentId =
        (parentIdList.isEmpty ? '' : (parentIdList.last.Id ?? ''));
    docSearch.DocumentTypeId =
        (parentIdList.isEmpty ? '' : (parentIdList.last.DocumentTypeId ?? ''));
    var response =
        await APIRepository().SaveData('Lead', 'GetFileListById', Id);
    folderList.value = List<DocumentListVM>.from(
        response.map((x) => DocumentListVM.fromJson(x)));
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
                  onSendProgress: (int uploaded, int total) {
                    showUploaded.value = uploaded;
                    showTotal.value = total;
                    showUploaded.refresh();
                    if (uploaded == total) {
                      isDocumentUploaded = true;
                    }
                  });
              if (parent != null && response != null) {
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

  getFilesByFolderName(id) async {
    await APIRepository()
        .SaveData('DocumentLibrary', 'GetFilesByFolderName', parentFolderId);
  }

  getFilesByFolderName2(id) async {
    var jsonResponse;
    isDocumentLoadig.value = true;
    docSearch.PageType = kOrderType;
    var response = await APIRepository().GetDetailsWithoutId(
        'DocumentLibrary', 'GetFilesByFolderName?ParentId=$parentFolderId');
    response;
    if (response != null) {
      if (response is Map<String, dynamic>) {
        jsonResponse = response;
      } else {
        try {
          jsonResponse = jsonDecode(response);
        } catch (e) {
          print('Failed to decode JSON');
          return;
        }
      }
    }

    if (jsonResponse is Map<String, dynamic>) {
      DocumentListVM libraryItem =
          DocumentListVM.fromJson(jsonResponse);
      folderList.value = [libraryItem];
    } else {
      print('error');
    }
    isDocumentLoadig.value = false;
    update();
  }

  backButton() {
    if (parentFolderIdList.length == 1) {
      search.ParentId = null;
      getFolderList();
      parentFolderIdList.clear();
    } else {
      parentFolderIdList.removeLast();
      search.ParentId = parentFolderIdList.last;
      getFolderList();
    }
  }

  downloadFile(String url, String path) async {
    Dio dio = Dio();

    try {
      var response = dio.download(
        url,
        path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            progress.value = received / total;
          }
        },
      );
      response;
    } catch (e) {
      print("Download error: $e");
    }
  }

  downloadFile2() async {
    var url =
        'https://test.octabees.com/Uploads/Documents/cc6800ad-d245-40a5-8793-2234ce910a8f/1bd6fbda-144c-4c36-acaa-bfd9e614075d.txt';
    var fileNameWithExtension = 'Local Query.txt';
    var response = await downloadAFileService(url, fileNameWithExtension);
    response;

    if (response == true) {
      print('File downloaded successfully');
    } else {
      print('Failed to download');
    }
  }

  downloadFiles() async {
    List<Map<String, String>> documents = [];
    List<Map<String, String>> folders = [];
    search.ParentId = parentFolderIdList.last;
    String? uniqueDocumentName;
    String? type;
    bool? result;
    

    var response = await APIRepository()
        .SaveData('DocumentLibrary', 'GetFolderList', search.toJson());
    response;

    if (response != null) {
      List<dynamic> dataList = response['data'];
      for (var item in dataList) {
        if (item['Type'] != 'Folder') {
          String name = item['UniqueDocumentName'] ?? '';
          String type = item['Type'] ?? '';
          documents.add({
            'UniqueDocumentName': name,
            'Type': type,
          });
        } else {
          String name = item['Id'] ?? '';
          String type = item['Type'] ?? '';
          folders.add({
            'UniqueDocumentName': name,
            'Type': type,
          });
        }
      }
    }

    for (var document in documents) {
      uniqueDocumentName = document['UniqueDocumentName'] ?? '';
      type = document['Type'] ?? '';
      var fileName = uniqueDocumentName.value + type.value;
      String url = documentLocation + fileName;
      result = await downloadAFileService(url, fileName);
    }

    if (result == true) {
      showToastMessage('File Downloaded Successfully...', Type: 1);
    } else {
      showToastMessage('Failed to download...', Type: 2);
    }
  }
}
