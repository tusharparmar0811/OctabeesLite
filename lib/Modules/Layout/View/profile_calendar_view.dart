import 'package:calendar_view/calendar_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Regularization/View/edit_regularization_view.dart';
import '../Controller/profile_calendar_controller.dart';

late ProfileCalendarController _controller;

class ProfileCalendar extends StatefulWidget {
  const ProfileCalendar({super.key});

  @override
  State<ProfileCalendar> createState() => _ProfileCalendarState();
}

class _ProfileCalendarState extends State<ProfileCalendar> {
  @override
  void initState() {
    _controller = Get.put(ProfileCalendarController());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
          appBar: commonAppBar('Calendar'),
          body: Obx(() {
            return _controller.showLoading.value
                ? const Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : MonthView(
                    controller: EventController()
                      ..addAll(_controller.calendarEventDataList),
                    // to provide custom UI for month cells.
                    cellBuilder: (
                      date,
                      events,
                      isToday,
                      isInMonth,
                      hideDaysNotInMonth,
                    ) {
                      // Return your widget to display as month cell.
                      return Column(children: [
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isToday ? Colors.blue : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            date.day.toString(),
                            style: TextStyle(
                              color: isToday
                                  ? Colors.white
                                  : (isInMonth ? Colors.black : Colors.grey),
                            ),
                          ),
                        ),
                        ...events.map((event) {
                          return Container(
                            margin: const EdgeInsets.all(1),
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: event.color,
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Text(
                              event.title, // adjust based on your event model
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        })
                      ]);
                    },
                    minMonth: DateTime(1990),
                    maxMonth: DateTime(2050),
                    initialMonth: _controller.now,
                    cellAspectRatio: 0.55,
                    onPageChange: (date, pageIndex) async {
                      await _controller.getLeaveCalendarData(
                          DateTime(date.year, date.month, 1),
                          DateTime(date.year, date.month + 1, 0));
                    },
                    onCellTap: (events, date) {
                      if (events.isNotEmpty) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(
                              'Events on ${DateFormat('dd MMM yyyy').format(date)}',
                            ),
                            content: SizedBox(
                              width: double.maxFinite,
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: events.length,
                                itemBuilder: (context, index) {
                                  final event = events[index];
                                  return Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: event.color,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          event.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        if (event.description != null)
                                          Text(
                                            event.description!,
                                            style: const TextStyle(
                                                color: Colors.white70),
                                          ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            actions: [
                              Visibility(
                                  visible: (events.any((element) =>
                                          (element.color == Colors.orange ||
                                              element.title == 'Absent') &&
                                          date.isBefore(DateTime(
                                              _controller.now.year,
                                              _controller.now.month,
                                              _controller.now.day)))) &&
                                      (hasRights('HR_REGULARIZATION_BASIC',
                                              'EDIT') ||
                                          hasRole('Administrator')),
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                      Get.to(() => EditRegularizationView(
                                            employeeId: KUserId,
                                            fromDate: date,
                                            toDate: date,
                                          )); // Navigate using GetX
                                    },
                                    child: const Text('Apply Regularization'),
                                  )),
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('OK'),
                              )
                            ],
                          ),
                        );
                      }
                    },
                    startDay:
                        WeekDays.sunday, // To change the first day of the week.
                    // This callback will only work if cellBuilder is null.
                    // onEventTap: (event, date) => print(event),
                    // onEventDoubleTap: (events, date) => print(events),
                    // onEventLongTap: (event, date) => print(event),
                    // onDateLongPress: (date) => print(date),
                    //headerBuilder: MonthHeader.hidden, // To hide month header
                    showWeekTileBorder: true, // To show or hide header border
                    hideDaysNotInMonth:
                        false, // To hide days or cell that are not in current month
                    showWeekends:
                        true, // To hide weekends default value is true
                  );
          })),
    );
  }
}
