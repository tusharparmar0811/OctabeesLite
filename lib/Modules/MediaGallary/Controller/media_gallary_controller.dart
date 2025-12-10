import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/extension.dart';

import '../../../Services/common_services.dart';
import '../../../all_models.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

class MediaGallaryController extends GetxController {
  RxBool showPhotosLoading = false.obs;
  List<DocumentViewModelList> documentsList = <DocumentViewModelList>[];
  List<DocumentViewModelList> mediaTypeList = <DocumentViewModelList>[];
  List<DocumentListVM> uploadExtraMedia = <DocumentListVM>[];
  RxString itemDescription = ''.obs;
  RxString documentTypeId = ''.obs;
  RxBool isForCustomer = false.obs;
  bool addRight = false;
  bool deleteRight = false;
  bool showRight = false;
  String screenCode = '';

  @override
  void onInit() async {
    await setRights();
    await checkRights();
    super.onInit();
  }

  void onDispose() async {
    isForCustomer.value = false;
    documentTypeId.value = '';
    itemDescription.value = '';
    documentsList.clear();
    mediaTypeList.clear();
    showPhotosLoading.value = false;
    Get.delete<MediaGallaryController>();
    super.onDelete();
  }

  setRights() {
    // TODO: Set Rights Here
    if (kOrderType == 'Lead') {
      screenCode = 'LEAD_MEDIA';
    } else if (kOrderType == 'Quotation') {
      screenCode = 'QUO_MEDIA_GALLERY';
    } else if (kOrderType == 'Costing') {
      screenCode = 'COST_MEDIA';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_MEDIA';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_MEDIA';
    } else if (kOrderType == 'PurchaseOrder') {
      screenCode = 'PURC_MEDIA';
    } else if (kOrderType == 'Invoice') {
      screenCode = 'INV_MEDIA';
    } else if (kOrderType == 'Bill') {
      screenCode = 'BILL_MEDIA';
    } else if (kOrderType == 'OMProjects') {
      screenCode = 'OMP_MEDIA';
    } else if (kOrderType == 'Complaint') {
      screenCode = 'COMPAINT_MEDIA';
    } else if (kOrderType == 'DPR') {
      screenCode = 'DPR_MEDIA';
    } else if (kOrderType == 'AMC') {
      screenCode = 'AMC_MEDIA';
    } else if (kOrderType == 'SubOrder') {
      screenCode = 'CUST_MEDIA';
    }
  }

  checkRights() {
    setRights();
    showRight = ((hasRights(screenCode, 'VIEW') || hasRole('Administrator')) &&
            isModuleVisible(screenCode)) ||
        (kOrderType == 'Task' && KJobId.hasValue);

    addRight = ((hasRights(screenCode, 'EDIT') || hasRole('Administrator')) &&
            isModuleVisible(screenCode)) ||
        (kOrderType == 'Task' && KJobId.hasValue);

    deleteRight =
        ((hasRights(screenCode, 'DELETE') || hasRole('Administrator')) &&
                isModuleVisible(screenCode)) ||
            (kOrderType == 'Task' && KJobId.hasValue);

    update();
  }

  getPhotos() async {
    try {
      KIsLoading.value = true;
      mediaTypeList.clear();
      showPhotosLoading.value = true;
      var response = await APIRepository().GetDetailsWithoutId('Lead',
          'GetDocumentByModuleList?ProductLineId=$kProductline&DocumentFor=$kOrderType&RefrenceId=${KBasicInfoId.string}&UploadFor=MediaGallery');

      documentsList = List<DocumentViewModelList>.from(
          response['m_Item1'].map((x) => DocumentViewModelList.fromJson(x)));
      for (var item in documentsList) {
        mediaTypeList.add(item);
      }
      uploadExtraMedia = List<DocumentListVM>.from(
          response['m_Item2'].map((x) => DocumentListVM.fromJson(x)));
      var addExtraMedia = DocumentViewModelList();
      addExtraMedia.Name = 'Extra Media';
      addExtraMedia.DocumentList = uploadExtraMedia;
      documentsList.insert(0, addExtraMedia);
    } catch (ex) {
      InsertLog(ex);
    } finally {
      showPhotosLoading.value = false;
      KIsLoading.value = false;
      update();
    }
  }

  Future<bool> uploadfile({ProgressCallback? onSendProgress}) async {
    KIsLoading.value = true;
    update();
    try {
      var doctype = documentsList
          .firstWhere((element) => element.ID == documentTypeId.value);
      var check = await uploadFileService(
          isForCustomer: false,
          documentTypeId: documentTypeId.string,
          isDocument: false,
          itemDescription: itemDescription.string,
          documentList: doctype.DocumentList,
          onSendProgress: onSendProgress);
      if (check != null) {
        await getPhotos();
        return true;
      }
      return false;
    } finally {
      KIsLoading.value = false;
      update();
    }
  }

  Future<bool> openCameraAndUpload({ProgressCallback? onSendProgress}) async {
    KIsLoading.value = true;
    update();
    try {
      var check = await takaAPhotoService(
        itemDescription: itemDescription.string,
        documentTypeId: documentTypeId.string,
        isDocument: false,
        isForCustomer: false,
        onSendProgress: onSendProgress,
      );
      if (check != null) {
        await getPhotos();
        return true;
      } else {
        return false;
      }
    } finally {
      KIsLoading.value = false;
      update();
    }
  }

  deleteImage(String? id) {
    KIsLoading.value = true;
    update();
    showDeleteAlert(() async {
      if (id.isNotEmpty) {
        KIsLoading.value = true;
        update();
        var response = await deleteImageById(id ?? '');
        if (response != null) {
          await getPhotos();
        }
        KIsLoading.value = false;
        update();
      }
    });
    KIsLoading.value = false;

    update();
  }

  Future<bool> uploadFromGallery({ProgressCallback? onSendProgress}) async {
    KIsLoading.value = true;
    update();
    try {
      var doctype = documentsList
          .firstWhere((element) => element.ID == documentTypeId.value);
      var check = await uploadAPhotoService(
        itemDescription: itemDescription.string,
        documentTypeId: documentTypeId.string,
        isDocument: false,
        isForCustomer: false,
        onSendProgress: onSendProgress,
        documentList: doctype.DocumentList,
      );
      if (check != null) {
        await getPhotos();
        return true;
      }
      return false;
    } finally {
      KIsLoading.value = false;
      update();
    }
  }
}
