
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../data/app_images.dart';
import '../data/sample_data.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'app_image.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
  }

  void _openDetailScreen() {
    final post = PostData(
      userName: widget.userName,
      content: widget.postContent,
      date: widget.date,
      likes: _likesCount,
      comments: widget.numOfComments,
      hasImage: widget.hasImage,
      imagePath: widget.imagePath,
      avatarPath: widget.avatarPath,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          post: post,
        ),
      ),
    );
  }

  Widget _buildAvatar({
    double radius = 20,
    String? path,
  }) {
    return CircleAvatar(
      radius: radius.r,
      backgroundColor: FB_PRIMARY.withValues(alpha: 0.15),
      child: ClipOval(
        child: SizedBox(
          width: radius.r * 2,
          height: radius.r * 2,
          child: AppImage(
            imagePath: path,
            fallbackPath: AppImages.avatarPlaceholder,
          ),
        ),
      ),
    );
  }

  Widget _buildPostImage() {
    if (!widget.hasImage) {
      return SizedBox(height: 6.h);
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: SizedBox(
          width: double.infinity,
          height: 400.h,
          child: AppImage(
            imagePath: widget.imagePath,
            fallbackPath: AppImages.placeholder,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 6.h,
      ),
      elevation: 1.5,
      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: _openDetailScreen,

        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // USER INFORMATION
              Row(
                children: [
                  _buildAvatar(
                    radius: 20,
                    path: widget.avatarPath,
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),

                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),

                            SizedBox(width: 4.w),

                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: 14.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    Icons.more_horiz,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),

              SizedBox(height: 8.h),

              // POST CONTENT
              CustomText(
                text: widget.postContent,
                fontSize: 13.sp,
                color: Colors.black87,
              ),

              // POST IMAGE
              _buildPostImage(),

              // LIKE AND COMMENT COUNT
              Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.thumb_up,
                          size: 14.sp,
                          color: _isLiked
                              ? FB_PRIMARY
                              : Colors.grey.shade600,
                        ),

                        SizedBox(width: 5.w),

                        CustomText(
                          text: '$_likesCount',
                          fontSize: 12.sp,
                          color: Colors.grey.shade700,
                        ),
                      ],
                    ),

                    CustomText(
                      text: '${widget.numOfComments} Comments',
                      fontSize: 12.sp,
                      color: Colors.grey.shade700,
                    ),
                  ],
                ),
              ),

              const Divider(height: 1),

              // ACTION BUTTONS
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceAround,
                children: [
                  _PostActionButton(
                    icon: _isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_alt_outlined,
                    label: 'Like',
                    color: _isLiked
                        ? FB_PRIMARY
                        : Colors.grey.shade700,
                    onPressed: _toggleLike,
                  ),

                  _PostActionButton(
                    icon: Icons.chat_bubble_outline,
                    label: 'Comment',
                    color: Colors.grey.shade700,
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
                  ),

                  _PostActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    color: Colors.grey.shade700,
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
                  ),
                ],
              ),

              const Divider(height: 1),

              SizedBox(height: 8.h),

              // COMMENT FIELD
              Row(
                children: [
                  _buildAvatar(
                    radius: 15,
                    path: AppImages.myAvatar,
                  ),

                  SizedBox(width: 8.w),

                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 7.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius:
                            BorderRadius.circular(20.r),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8.h),

              CustomText(
                text: 'View comments',
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _PostActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        size: 18.sp,
        color: color,
      ),
      label: CustomText(
        text: label,
        fontSize: 13.sp,
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
