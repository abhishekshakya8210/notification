import 'package:abhishek/pushnotification/notificationservices.dart';
import 'package:flutter/material.dart';

class SimpleNotification extends StatefulWidget {
  const SimpleNotification({super.key});

  @override
  State<SimpleNotification> createState() => _SimpleNotificationState();
}

class _SimpleNotificationState extends State<SimpleNotification> {
  final NotificationServices notificationServices = NotificationServices();

  @override
  void initState() {
    super.initState();
    notificationServices.requestNotificationPermission();
    notificationServices.getDeviceToken();
    notificationServices.tokenRefresh();
    notificationServices.initLocalNotifications();
    notificationServices.firebaseInit();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("🚀 Firebase Push Notification Test",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.blue),)),
    );
  }
}
