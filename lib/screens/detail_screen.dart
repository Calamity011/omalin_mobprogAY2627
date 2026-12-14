import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../data/sample_data.dart';
import '../data/app_images.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  final PostData post;

  const DetailScreen({
    super.key,
    required this.post,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.post.likes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
  }

  Widget _buildAvatar() {
    return CircleAvatar(
      radius: 20.r,
      backgroundColor: FB_PRIMARY.withValues(alpha: 0.15),
      child: ClipOval(
        child: SizedBox(
          width: 40.r,
          height: 40.r,
          child: AppImage(
            imagePath: widget.post.avatarPath,
            fallbackPath: AppImages.avatarPlaceholder,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: CustomText(
          text: post.userName,
          fontSize: 18.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // POST IMAGE
            if (post.hasImage &&
                post.imagePath != null)
              SizedBox(
                width: double.infinity,
                height: 280.h,
                child: AppImage(
                  imagePath: post.imagePath,
                  fallbackPath: AppImages.placeholder,
                ),
              ),

            // USER INFORMATION
            Padding(
              padding: EdgeInsets.all(15.w),
              child: Row(
                children: [
                  _buildAvatar(),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: post.userName,
                          fontSize: 16.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),

                        CustomText(
                          text: post.date,
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.more_horiz,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            // POST CONTENT
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 5.h,
              ),
              child: CustomText(
                text: post.content,
                fontSize: 14.sp,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 15.h),

            // LIKE COUNT
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 8.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.thumb_up,
                    color: FB_PRIMARY,
                    size: 17.sp,
                  ),

                  SizedBox(width: 6.w),

                  CustomText(
                    text: _likesCount.toString(),
                    fontSize: 13.sp,
                    color: Colors.grey.shade700,
                  ),

                  const Spacer(),

                  CustomText(
                    text: '${post.comments} Comments',
                    fontSize: 12.sp,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // ACTION BUTTONS
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 5.h,
                horizontal: 5.w,
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceAround,
                children: [

                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked
                          ? Icons.thumb_up
                          : Icons.thumb_up_alt_outlined,
                      color: _isLiked
                          ? FB_PRIMARY
                          : Colors.grey.shade700,
                    ),
                    label: CustomText(
                      text: 'Like',
                      fontSize: 13.sp,
                      color: _isLiked
                          ? FB_PRIMARY
                          : Colors.grey.shade700,
                    ),
                  ),

                  TextButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Comment action tapped',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.grey,
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                    ),
                  ),

                  TextButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Share action tapped',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.share_outlined,
                      color: Colors.grey,
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

          ],
        ),
      ),
    );
  }
}
