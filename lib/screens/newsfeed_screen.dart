
import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: postList.length,
      itemBuilder: (context, index) {
        final post = postList[index];

        return PostCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          numOfComments: post.comments,
          hasImage: post.hasImage,
          imagePath: post.imagePath,
          avatarPath: post.avatarPath,
        );
      },
    );
  }
}
