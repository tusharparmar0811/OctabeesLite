import 'dart:convert';

import 'package:calendar_view/calendar_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/all_models.dart';

class ProfileCalendarController extends GetxController {
  RxBool showLoading = false.obs;

  DateTime now = DateTime.now();
  late APIRepository appService;

  RxList<EmmployeeTimeSheet> employeeTimeSheetList = <EmmployeeTimeSheet>[].obs;
  RxList<CalendarEventData> calendarEventDataList = <CalendarEventData>[].obs;
  @override
  void onInit() {
    appService = APIRepository();
    super.onInit();
  }

  @override
  onReady() async {
    await getLeaveCalendarData(
        DateTime(now.year, now.month, 1), DateTime(now.year, now.month + 1, 0));
    super.onReady();
  }

  @override
  void onClose() {
    Get.delete<ProfileCalendarController>();
    super.onClose();
  }

  getLeaveCalendarData(DateTime monthStartDate, DateTime monthEndDate) async {
    try {
      dynamic data = {
        'UserId': KUserId,
        'StartDate': monthStartDate.toIso8601String(),
        'EndDate': monthEndDate.toIso8601String()
      };
      var response = await appService.PostWithQueryString(
          'TimeSheet', 'GetLeaveCalendarData', jsonEncode(data), null);
      if (response != null) {
        employeeTimeSheetList.value = List<EmmployeeTimeSheet>.from(
            response.map((x) => EmmployeeTimeSheet.fromJson(x)));

        calendarEventDataList.value = employeeTimeSheetList
            .where((e) => e.DayDate != null)
            .where((e) =>
                e.CheckIn != null ||
                e.CheckOut != null ||
                e.IsHoliday == true ||
                e.IsOffDay == true ||
                (e.ActualLeaveCount != null && e.ActualLeaveCount! > 0) ||
                (!e.DayDate!.isAfter(now)))
            .map((e) => CalendarEventData(
                  date: e.DayDate!, // Required
                  title: _getEventTitle(e),
                  description: e.TotalWorkingHours != null
                      ? _getEventDescription(e.TotalWorkingHours ?? '')
                      : null,
                  startTime: e.CheckIn,
                  endTime: e.CheckOut,
                  event: e, // Optional: for accessing original model later
                  color: _getEventColor(e),
                ))
            .toList()
            .obs;
      }
    } catch (e) {
      InsertLog(e);
    } finally {
      calendarEventDataList.refresh();
    }
  }

  String _getEventTitle(EmmployeeTimeSheet e) {
    if (e.ActualLeaveCount != null && e.ActualLeaveCount! > 0) {
      if (e.ActualLeaveCount == 0.5) {
        return 'On Half-Day Leave (${e.LeaveType ?? ''})';
      } else if (e.ActualLeaveCount! >= 1) {
        return 'On Leave (${e.LeaveType ?? ''})';
      }
    }
    if (e.IsHoliday == true) return 'Holiday: ${e.HolidayName ?? ''}';
    if (e.IsOffDay == true) return 'Off Day';
    if (e.CheckIn != null || e.CheckOut != null) {
      return 'Present at ${DateFormat('hh:mm a').format(e.CheckIn!)}${e.CheckOut != null ? ' - ${DateFormat('hh:mm a').format(e.CheckOut!)}' : ''}';
    }
    return 'Absent';
  }

  String _getEventDescription(String totalWorkingHours) {
    return 'Worked for $totalWorkingHours';
  }

  Color _getEventColor(EmmployeeTimeSheet e) {
    if (e.ActualLeaveCount != null && e.ActualLeaveCount! > 0) {
      if (e.ActualLeaveCount == 0.5 &&
          !hasMetExpectedHours(
              e.TotalWorkingHours ?? '00:00:00', e.MinHalfDayHours ?? '04:30:00', e)) {
        return Colors.orange;
      }
      return Colors.lightBlue;
    }
    if (e.IsHoliday == true) return Colors.grey;
    if (e.IsOffDay == true) return Colors.black;
    if (e.CheckIn != null && e.CheckOut != null) {
      if (hasMetExpectedHours(
          e.TotalWorkingHours ?? '00:00:00', e.ExpectedWorkingHours ?? '09:00:00', e)) {
        return Colors.green;
      } else {
        return Colors.orange;
      }
    }
    if (e.CheckIn == null && e.CheckOut == null) return Colors.redAccent;
    if (e.CheckIn == null || e.CheckOut == null) return Colors.orange;
    return Colors.redAccent;
  }

  bool hasMetExpectedHours(
      String totalWorkingHours, String expectedWorkingHours, EmmployeeTimeSheet e) {
    List<String> parts = totalWorkingHours.split(':');
    Duration total = Duration(
        hours: int.parse(parts[0]), minutes: int.parse(parts[1]), seconds: 00);
    parts = expectedWorkingHours.split(':');
    Duration expected = Duration(
        hours: int.parse(parts[0]), minutes: int.parse(parts[1]), seconds: 00);

    return total >= expected;
  }
}
