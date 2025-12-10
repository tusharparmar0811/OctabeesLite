import 'dart:async';

import 'package:flutter/material.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

class NotificationModel {
  late int id;
  late String title;
  late String message;
  late String notifDate;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.notifDate,
  });
}

class Notificationd extends StatefulWidget {
  @override
  _NotificationdState createState() => _NotificationdState();
}

class _NotificationdState extends State<Notificationd> {
  final Color _color1 = const Color(0xFF515151);
  final Color _color2 = const Color(0xff777777);

  // final _shimmerLoading = ShimmerLoading();

  bool _loading = true;
  Timer? _timerDummy;

  List<NotificationModel> _notificationData1 = [];

  void getData() {
    // this timer function is just for demo, so after 2 second, the shimmer loading will disappear and show the content
    _timerDummy = Timer(const Duration(seconds: 2), () {
      setState(() {
        _loading = false;
      });
    });
    _notificationData1 = [
      NotificationModel(
        id: 1,
        title: 'Notification1',
        message: 'Your order is completed',
        notifDate: '11 Sep 2019 08:40',
      ),
      NotificationModel(
        id: 2,
        title: 'Notification2',
        message: 'Your order has arrived',
        notifDate: '11 Sep 2019 08:39',
      ),
      NotificationModel(
        id: 3,
        title: 'Notification3 ',
        message:
            'Hi Robert Steven, Flash Sale is open in 10 minutes. Grab your favorite product on sale',
        notifDate: '10 Sep 2019 10:00',
      ),
      NotificationModel(
        id: 4,
        title: 'Notification4',
        message: 'Your order is being shipped by courier',
        notifDate: '9 Sep 2019 14:12',
      ),
      NotificationModel(
        id: 5,
        title: 'Notification5',
        message: 'Your order is ready to be picked up by the courier',
        notifDate: '9 Sep 2019 14:12',
      ),
      NotificationModel(
        id: 6,
        title: 'Notification6',
        message:
            'Hi Robert Steven, there is a trending product for you, check it out now',
        notifDate: '9 Sep 2019 13:00',
      ),
      NotificationModel(
        id: 7,
        title: 'Notification7',
        message: 'Your order is being processed',
        notifDate: '9 Sep 2019 12:12',
      ),
      NotificationModel(
        id: 8,
        title: 'Notification8',
        message: 'Payment has been received',
        notifDate: '9 Sep 2019 11:52',
      ),
      NotificationModel(
        id: 9,
        title: 'Notification9',
        message: 'We are waiting for your payment',
        notifDate: '9 Sep 2019 11:32',
      ),
      NotificationModel(
        id: 10,
        title: 'Notification10',
        message: 'We have received your order',
        notifDate: '9 Sep 2019 11:32',
      ),
    ];
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  void dispose() {
    _timerDummy?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: commonAppBar(
          'Notification',
          bottom: PreferredSize(
              child: Container(
                color: Colors.grey[100],
                height: 1.0,
              ),
              preferredSize: const Size.fromHeight(1.0)),
        ),
        body: RefreshIndicator(
          onRefresh: refreshData,
          child: (_loading == true)
              ? const Text('')
              : ListView(
                  children: List.generate(_notificationData1.length, (index) {
                  return _createItem(index);
                })),
        ));
  }

  Future refreshData() async {
    setState(() {
      _notificationData1.clear();
      _loading = true;
      getData();
    });
  }

  Widget _createItem(int index) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        showToastMessage('Click Title ' + _notificationData1[index].title,
            Type: 4);
      },
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                margin: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_notificationData1[index].title,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: _color1)),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(_notificationData1[index].notifDate,
                        style:
                            TextStyle(color: Colors.grey[400], fontSize: 11)),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(_notificationData1[index].message,
                        style: TextStyle(color: _color2)),
                  ],
                )),
            Divider(
              height: 1,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }
}
