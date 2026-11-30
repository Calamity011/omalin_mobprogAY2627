import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {

    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: notificationList.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notificationList[index];
          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
            avatarPath: item.avatarPath,
          );
        },
      ),
    );
  }
}
