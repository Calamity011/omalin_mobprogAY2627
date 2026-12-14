
import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../widgets/custom_info.dart';
import 'detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  void _openPost(BuildContext context, int postIndex) {
    if (postIndex < 0 || postIndex >= postList.length) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          post: postList[postIndex],
        ),
      ),
    );
  }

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

            onTap: () {
              _openPost(context, item.postIndex);
            },
          );
        },
      ),
    );
  }
}
