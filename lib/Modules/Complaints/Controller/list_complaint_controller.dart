import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../../all_models.dart';

class ComplaintListController extends GetxController {
  var draw = 1;
  int start = 0;
  int totalRecords = 0;
  int index = 0;
  RxBool showLoading = false.obs;
  var supportTicketSearch = SupportTicketSearch();
  RxList<SupportTicketList> supportTicketList = <SupportTicketList>[].obs;
  RxBool clearQuickSearch = false.obs;
  String? statusForCloseComplaint;
  late APIRepository appServices;
  @override
  void onInit() {
    appServices = APIRepository();
    super.onInit();
  }

  @override
  void onReady() async {
    KIsLoading.value = true;
    showLoading.value = true;
    kOrderType = 'Complaint';

    await onComplaintTabChange(1);
    statusForCloseComplaint =
        await Storage().getItem('StatusForCloseComplaint');
    KIsLoading.value = false;
    showLoading.value = false;

    super.onReady();
  }

  void onDispose() async {
    //
    kOrderType = '';
    KIsLoading.value = false;
    Get.delete<ComplaintListController>();
    super.onDelete();
  }

  onLazyLoad() async {
    if (start < totalRecords) {
      await getTicketList();
    }
  }

  getTicketList({Function? callback}) async {
    try {
      KIsLoading.value = true;

      supportTicketSearch.BranchId = KBranchId;
      supportTicketSearch.IsFromMobileAPP = true;
      supportTicketSearch.draw = draw.toString();
      supportTicketSearch.start = start;
      supportTicketSearch.length = kLength;

      var response = await appServices.SaveData('SupportTicket',
          'GetTicketList?userrole=$KUserRole', supportTicketSearch.toJson());
      if (response != null) {
        start += kLength;
        draw += 1;
        totalRecords = response['recordsFiltered'];
        var addToList = List<SupportTicketList>.from(
            response['data'].map((x) => SupportTicketList.fromJson(x)));

        for (var item in addToList) {
          item.FullAddress =
              (item.FullAddress.isEmpty ? '' : '${item.FullAddress},') +
                  (item.CityName.isEmpty ? '' : ' ${item.CityName},') +
                  (item.StateName.isEmpty ? '' : ' ${item.StateName},') +
                  (item.CountryName.isEmpty ? '' : ' ${item.CountryName},') +
                  (item.Zipcode.isEmpty ? '' : ' ${item.Zipcode}');
          item.FullAddress = item.FullAddress?.trim();
        }
        if (callback != null) {
          callback(addToList);
          // showLoading.value = false;
          // KIsLoading.value = false;
          //
        } else {
          supportTicketList.addAll(addToList);

          KIsLoading.value = false;
        }
        // showLoading.value = false;
        // KIsLoading.value = false;
      }
    } catch (ex) {
      showLoading.value = false;
      KIsLoading.value = false;
      InsertLog(ex);
      rethrow;
    }
  }

  clearSearch() async {
    draw = 1;
    start = 0;
    supportTicketSearch.CommonSearch = null;
    supportTicketList.clear();
    await getTicketList();
  }

  search() async {
    start = 0;
    totalRecords = 0;
    supportTicketList.clear();
    await getTicketList();
  }

  onComplaintTabChange(int index) async {
    KIsLoading.value = true;

    start = 0;
    totalRecords = 0;
    supportTicketSearch = SupportTicketSearch();
    supportTicketList.clear();
    switch (index) {
      case 0:
        supportTicketSearch.ProcessStatus = null;

        break;
      //case 0 for all's list
      case 1:
        //case 1 for New List
        supportTicketSearch.ProcessStatus = 'New';
        break;
      case 2:
        //case 2 for Assigned List
        supportTicketSearch.ProcessStatus = 'Assigned';
        break;
      case 3:
        //case 3 for In progress List
        supportTicketSearch.ProcessStatus = 'In Progress';
        break;
      case 4:
        //case 4 for Resolved List'
        supportTicketSearch.ProcessStatus = 'Resolved';
        break;
      case 5:
        //case 5 for Rejected List
        supportTicketSearch.ProcessStatus = 'Rejected';
        break;

      case 6:
        //case 6 for Could not resolved List
        supportTicketSearch.ProcessStatus = 'Could Not Resolved';
        break;
      case 7:
        //case 7 for cancelled List
        supportTicketSearch.ProcessStatus = 'Cancelled';
        break;
    }

    await getTicketList(callback: (addToList) {
      supportTicketList.clear();
      supportTicketList.addAll(addToList);
      showLoading.value = false;
      KIsLoading.value = false;
    });
    // KIsLoading.value = false;
    //
  }

  onListItemTap(id) async {
    KBasicInfoId.value = '';
    KIsLoading.value = true;
    await Get.toNamed(Routes.EditComplaint, arguments: id);
    await search();
    KIsLoading.value = false;
    KBasicInfoId.value = '';
    // EditComplaintView
  }

  openSearchBottomCard(context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(5),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () async {
                      Navigator.pop(context);
                      supportTicketList.clear();
                      await clearSearch();
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //cancel
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      KIsLoading.value = true;
                      totalRecords = 0;
                      start = 0;
                      supportTicketList.clear();
                      Get.back();
                      await getTicketList();
                      KIsLoading.value = false;
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ), //done
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    CommonTextField(
                      decoration: const InputDecoration(
                          hintText: 'Name, Order#, Ticket#, Zipcode'),
                      label: 'Common Search',
                      value: supportTicketSearch.CommonSearch ?? '',
                      onChanged: (value) {
                        supportTicketSearch.CommonSearch = value;
                      },
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      elevation: 5,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
}
