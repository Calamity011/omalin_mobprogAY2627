
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../data/app_images.dart';
import 'custom_text.dart';
import 'app_image.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarPath,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.sp),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25.r,
            backgroundColor: FB_PRIMARY.withValues(alpha: 0.15),
            child: ClipOval(
              child: SizedBox(
                width: 50.r,
                height: 50.r,
                child: AppImage(
                  imagePath: avatarPath,
                  fallbackPath: AppImages.avatarPlaceholder,
                ),
              ),
            ),
          ),

          SizedBox(width: 10.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),

                CustomText(
                  text: 'Posted: $post',
                  fontSize: 13.sp,
                  color: Colors.black,
                ),

                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),

          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
