import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';

import '../../../all_models.dart';
import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../Model/common_models.dart';

class NotesController extends GetxController {
  RxList<DateWiseNoteList> noteViewList = <DateWiseNoteList>[].obs;
  RxBool isAddNoteVisible = false.obs;
  late APIRepository appServices;
  bool viewRight = false;
  bool editRight = false;
  String screenCode = '';

  @override
  void onInit() {
    appServices = APIRepository();
    setRights();
    checkRights();
    super.onInit();
  }

  setRights() {
    // TODO: Set Rights Here
    if (kOrderType == 'Lead') {
      screenCode = 'LEAD_NOTES';
    } else if (kOrderType == 'Complaint') {
      screenCode = 'COMPLAINT_NOTES';
    } else if (kOrderType == 'Quotation') {
      screenCode = 'QUO_NOTES';
    } else if (kOrderType == 'CustomerOrderNew') {
      screenCode = 'CUSTNEW_NOTES';
    } else if (kOrderType == 'CustomerOrder') {
      screenCode = 'CUST_NOTES';
    } else if (kOrderType == 'SubOrder') {
      screenCode = 'CUST_NOTES';
    } else if (kOrderType == 'Customer') {
      screenCode = 'CUSTOMER_NOTES';
    } else if (kOrderType == 'PurchaseOrder') {
      screenCode = 'PURC_NOTES';
    }
  }

  checkRights() {
    viewRight = (hasRights(screenCode, 'VIEW') || hasRole('Administrator')) &&
        isModuleVisible(screenCode);
    editRight = (hasRights(screenCode, 'EDIT') || hasRole('Administrator')) &&
        isModuleVisible(screenCode);
  }

  saveNote(String noteContent) async {
    try {
      KIsLoading.value = true;
      Note noteData = Note();
      noteData.ReferenceId = KBasicInfoId.value;
      noteData.NoteContent = noteContent;
      var result =
          await appServices.SaveData('Lead', 'CreateNote', noteData.toJson());
      if (result != null) {
        isAddNoteVisible.value = false;
        KIsLoading.value = false;
        await getNotesList();
      } else {}
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
  }

  getNotesList() async {
    try {
      KIsLoading.value = true;
      NoteSearch noteSearch = NoteSearch();
      noteSearch.ReferenceId = KBasicInfoId.value;
      noteSearch.PageType = kOrderType;
      noteSearch.length = 100;
      if (KBasicInfoId.value != '') {
        var response = await appServices.PostWithQueryString(
          'Lead',
          'GetNoteList',
          noteSearch.toJson(),
          'userrole=$KUserRole',
        );
        noteViewList.value = List<DateWiseNoteList>.from(
          response.map((x) => DateWiseNoteList.fromJson(x)),
        );
      } else {
        throw Exception('Response is null');
      }
      KIsLoading.value = false;
    } catch (ex) {
      KIsLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
  }
}
