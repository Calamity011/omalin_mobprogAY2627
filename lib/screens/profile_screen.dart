
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../data/app_images.dart';
import '../data/sample_data.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          _buildProfileHeader(),

          Container(
            color: Colors.white,
            child: TabBar(
              labelColor: FB_PRIMARY,
              unselectedLabelColor: Colors.grey,
              indicatorColor: FB_PRIMARY,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              children: [
                _buildPostsTab(),
                _buildAboutTab(),
                _buildPhotosTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildProfileHeader() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // COVER PHOTO AND PROFILE PICTURE
          SizedBox(
            height: 190.h,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 145.h,
                  child: AppImage(
                    imagePath: AppImages.profileCover,
                    fallbackPath: AppImages.placeholder,
                  ),
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: CircleAvatar(
                      radius: 48.r,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 44.r,
                        backgroundColor: Colors.grey.shade200,
                        child: ClipOval(
                          child: SizedBox(
                            width: 88.r,
                            height: 88.r,
                            child: AppImage(
                              imagePath: AppImages.myAvatar,
                              fallbackPath:
                                  AppImages.avatarPlaceholder,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PROFILE NAME
          CustomText(
            text: profileName,
            fontSize: 21.sp,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),

          SizedBox(height: 5.h),

          // PROFILE BIO
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: CustomText(
              text: profileBio,
              fontSize: 12.sp,
              color: Colors.grey.shade700,
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 12.h),

          // FOLLOWERS AND FOLLOWING
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCount(
                profileFollowers,
                'Followers',
              ),

              SizedBox(width: 30.w),

              _buildCount(
                profileFollowing,
                'Following',
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // PROFILE BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                buttonName:
                    _isFollowing ? 'Following' : 'Follow',
                onPressed: () {
                  setState(() {
                    _isFollowing = !_isFollowing;
                  });
                },
                buttonType: CustomButtonType.elevated,
                buttonColor: FB_PRIMARY,
                fontColor: Colors.white,
              ),

              SizedBox(width: 10.w),

              CustomButton(
                buttonName: 'Message',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Message button tapped'),
                    ),
                  );
                },
                buttonType: CustomButtonType.outlined,
                outlineColor: FB_PRIMARY,
                fontColor: FB_PRIMARY,
              ),
            ],
          ),

          SizedBox(height: 12.h),
        ],
      ),
    );
  }


  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }

    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }

    return count.toString();
  }

  Widget _buildCount(int count, String label) {
    return Column(
      children: [
        CustomText(
          text: _formatCount(count),
          fontSize: 15.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),

        CustomText(
          text: label,
          fontSize: 11.sp,
          color: Colors.grey.shade600,
        ),
      ],
    );
  }


  Widget _buildPostsTab() {
    return ListView.builder(
      padding: EdgeInsets.only(top: 5.h),
      itemCount: profilePostList.length,
      itemBuilder: (context, index) {
        final post = profilePostList[index];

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


  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(15.w),
      children: [
        CustomText(
          text: 'About Me',
          fontSize: 18.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),

        SizedBox(height: 12.h),

        Card(
          elevation: 1,
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              children: profileAbout.map((item) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        item.icon,
                        color: FB_PRIMARY,
                        size: 24.sp,
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: item.title,
                              fontSize: 14.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),

                            SizedBox(height: 4.h),

                            CustomText(
                              text: item.description,
                              fontSize: 12.sp,
                              color: Colors.grey.shade700,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildPhotosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(5.w),
      itemCount: AppImages.profilePhotos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.h,
      ),
      itemBuilder: (context, index) {
        final image = AppImages.profilePhotos[index];

        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: AppImage(
            imagePath: image,
            fallbackPath: AppImages.placeholder,
          ),
        );
      },
    );
  }
}
