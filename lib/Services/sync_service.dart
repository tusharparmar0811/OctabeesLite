import 'dart:convert';

import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as Const;
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Services/storage_service.dart';

import '../all_models.dart';

APIRepository http = APIRepository();

int CurrentDataLength = 30;
SyncData() async {
  try {
    await GetLeadList();
    showToastMessage('SYNC Successfully', Type: 1);
  } catch (ex) {
    InsertLog(ex);
    showToastMessage('There is Some Error While syncing Data', Type: 2);
    rethrow;
  }
}

GetLeadList() async {
  var storage = Storage();
  // try {
  List<LeadList> listOfLead = [];

  var search = LeadSearch();
  search.BranchId = Const.KBranchId;
  search.LeadType = 2;
  search.IsFromMobileAPP = true;
  search.start = 0;
  search.length = CurrentDataLength;

  var response = await http.SaveData(
    'Lead',
    'GetLeadList?userrole=' + Const.KUserRole,
    search.toJson(),
  );
  await storage.setItem('LeadData', json.encode(response));

  listOfLead =
      List<LeadList>.from(response['data'].map((x) => LeadList.fromJson(x)));

  for (var element in listOfLead) {
    if (element.Id != null) {
      var LeadId = element.Id!;
      // LeadIdList.add(LeadId);
      var viewResponse = await http.GetDetailsWithoutId(
          'Lead', 'ViewLeadDetails?LeadId=$LeadId&CostingId=null');
      await storage.setItem(
          'ViewLeadDetails_$LeadId', json.encode(viewResponse));
    }
  }
}
