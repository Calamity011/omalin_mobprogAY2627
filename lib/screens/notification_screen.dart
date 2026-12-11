
import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: notificationList.length,
        separatorBuilder: (context, index) {
          return const Divider(height: 1);
        },
        itemBuilder: (context, index) {
          final item = notificationList[index];

          return CustomInfo(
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
