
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
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarPath;
  final VoidCallback? onTap;

  Widget _buildAvatar() {
    final hasImage =
        avatarPath != null && avatarPath!.trim().isNotEmpty;

    return CircleAvatar(
      radius: 25.r,
      backgroundColor: FB_PRIMARY.withValues(alpha: 0.15),

      child: ClipOval(
        child: SizedBox(
          width: 50.r,
          height: 50.r,

          child: hasImage
              ? AppImage(
                  imagePath: avatarPath,
                  fallbackPath: AppImages.avatarPlaceholder,
                )
              : Icon(
                  Icons.person,
                  size: 30.sp,
                  color: FB_PRIMARY,
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: EdgeInsets.all(15.sp),

          child: Row(
            children: [

              // PROFILE IMAGE OR PERSON ICON
              _buildAvatar(),

              SizedBox(width: 10.w),

              // NOTIFICATION INFORMATION
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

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

              const Icon(
                Icons.more_horiz,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
