import 'package:flutter/material.dart';
import 'package:smartify/components/arrowforward.dart';
import 'package:smartify/components/notification_send.dart';

import 'package:smartify/screens/home_screen.dart';
import 'package:smartify/screens/notification_click.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        //    centerTitle: true,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              ArrowForward(screen: HomeScreen()),
              Spacer(
                flex: 2,
              ),
              Text(
                'Notification',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
              Spacer(
                flex: 2,
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: GestureDetector(
          onTap: () {
            showModalBottomSheet(
                context: context,
                builder: (BuildContext context) {
                  return SizedBox(
                    height: 600,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: NotificationClick(),
                    ),
                  );
                });
          },
          child: Wrap(runSpacing: 10, spacing: 10, children: [
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
            Notification_send(),
          ]),
        ),
      ),
    );
  }
}
