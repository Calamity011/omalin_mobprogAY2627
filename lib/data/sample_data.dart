
import 'app_images.dart';
import 'package:flutter/material.dart';

class PostData {
  final String userName;
  final String content;
  final String date;
  final int likes;
  final int comments;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;

  const PostData({
    required this.userName,
    required this.content,
    required this.date,
    this.likes = 0,
    this.comments = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });
}

const List<PostData> postList = [
  PostData(
    userName: 'Maria Santos',
    content: 'Kamusta everyone! Anyone ready for finals week?',
    date: 'November 28',
    likes: 100,
    comments: 12,
    avatarPath: AppImages.avatar1,
  ),
  PostData(
    userName: 'Juan Dela Cruz',
    content: 'Kicking off the holiday season with the Prime Monkey!',
    date: 'November 28',
    likes: 200,
    comments: 42,
    hasImage: true,
    imagePath: AppImages.post1,
    avatarPath: AppImages.avatar2,
  ),
  PostData(
    userName: 'Ana Reyes',
    content: 'Finally finished my cleaning!',
    date: 'November 27',
    likes: 58,
    comments: 9,
    avatarPath: AppImages.avatar3,
  ),
  PostData(
    userName: 'Carlo Mendoza',
    content: 'Cookies!!!!!',
    date: 'November 25',
    likes: 312,
    comments: 28,
    hasImage: true,
    imagePath: AppImages.post2,
    avatarPath: AppImages.avatar4,
  ),
  PostData(
    userName: 'Bea Villanueva',
    content: 'Study group tonight at the library, 7PM. Bring snacks!',
    date: 'November 24',
    likes: 45,
    comments: 15,
    avatarPath: AppImages.avatar5,
  ),
  PostData(
    userName: 'Miguel Torres',
    content: 'Treated myself for some MAPO TOFUUU!',
    date: 'November 22',
    likes: 489,
    comments: 63,
    hasImage: true,
    imagePath: AppImages.post3,
    avatarPath: AppImages.avatar2,
  ),
  PostData(
    userName: 'Isabel Cruz',
    content: 'Anyone selling a used Arduino kit? Message me.',
    date: 'November 20',
    likes: 12,
    comments: 7,
    avatarPath: AppImages.avatar1,
  ),
  PostData(
    userName: 'Paolo Garcia',
    content: 'Weekend Chill Coffee with the gang!',
    date: 'November 18',
    likes: 276,
    comments: 31,
    hasImage: true,
    imagePath: AppImages.post4,
    avatarPath: AppImages.avatar3,
  ),
  PostData(
    userName: 'Camille Ramos',
    content: 'Reminder: tulog tulog din tol!',
    date: 'November 15',
    likes: 134,
    comments: 22,
    avatarPath: AppImages.avatar4,
  ),
  PostData(
    userName: 'Daniel Aquino',
    content: 'DQ muna hehe...',
    date: 'November 12',
    likes: 87,
    comments: 14,
    hasImage: true,
    imagePath: AppImages.post5,
    avatarPath: AppImages.avatar5,
  ),
];

class NotificationData {
  final String name;
  final String post;
  final String description;
  final String? avatarPath;

  // Identifies which post this notification opens.
  final int postIndex;

  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.postIndex,
    this.avatarPath,
  });
}

// 20 notifications connected to 10 posts.
const List<NotificationData> notificationList = [
  NotificationData(
    name: 'Maria Santos',
    post: 'Nov 28',
    description: 'liked your post.',
    avatarPath: AppImages.avatar1,
    postIndex: 0,
  ),
  NotificationData(
    name: 'Juan Dela Cruz',
    post: 'Dec 2',
    description: 'commented: "Congrats!"',
    avatarPath: AppImages.avatar2,
    postIndex: 1,
  ),
  NotificationData(
    name: 'Ana Reyes',
    post: 'Nov 27',
    description: 'shared your post.',
    avatarPath: AppImages.avatar3,
    postIndex: 2,
  ),
  NotificationData(
    name: 'Carlo Mendoza',
    post: 'Nov 25',
    description: 'liked your photo.',
    avatarPath: AppImages.avatar4,
    postIndex: 3,
  ),
  NotificationData(
    name: 'Bea Villanueva',
    post: 'Nov 24',
    description: 'mentioned you in a comment.',
    avatarPath: AppImages.avatar5,
    postIndex: 4,
  ),
  NotificationData(
    name: 'Miguel Torres',
    post: 'Nov 22',
    description: 'sent you a friend request.',
    avatarPath: AppImages.avatar2,
    postIndex: 5,
  ),
  NotificationData(
    name: 'Isabel Cruz',
    post: 'Nov 20',
    description: 'liked your comment.',
    avatarPath: AppImages.avatar1,
    postIndex: 6,
  ),
  NotificationData(
    name: 'Paolo Garcia',
    post: 'Nov 18',
    description: 'tagged you in a photo.',
    avatarPath: AppImages.avatar3,
    postIndex: 7,
  ),
  NotificationData(
    name: 'Camille Ramos',
    post: 'Nov 15',
    description: 'commented: "Nice one!"',
    avatarPath: AppImages.avatar4,
    postIndex: 8,
  ),
  NotificationData(
    name: 'Daniel Aquino',
    post: 'Nov 12',
    description: 'liked your post.',
    avatarPath: AppImages.avatar5,
    postIndex: 9,
  ),
  NotificationData(
    name: 'Maria Santos',
    post: 'Nov 10',
    description: 'replied to your comment.',
    avatarPath: AppImages.avatar1,
    postIndex: 0,
  ),
  NotificationData(
    name: 'Juan Dela Cruz',
    post: 'Nov 9',
    description: 'invited you to a group.',
    avatarPath: AppImages.avatar2,
    postIndex: 1,
  ),
  NotificationData(
    name: 'Ana Reyes',
    post: 'Nov 8',
    description: 'liked your photo.',
    avatarPath: AppImages.avatar3,
    postIndex: 2,
  ),
  NotificationData(
    name: 'Carlo Mendoza',
    post: 'Nov 7',
    description: 'shared a memory with you.',
    avatarPath: AppImages.avatar4,
    postIndex: 3,
  ),
  NotificationData(
    name: 'Bea Villanueva',
    post: 'Nov 6',
    description: 'commented: "Haha same!"',
    avatarPath: AppImages.avatar5,
    postIndex: 4,
  ),
  NotificationData(
    name: 'Miguel Torres',
    post: 'Nov 5',
    description: 'liked your post.',
    avatarPath: AppImages.avatar2,
    postIndex: 5,
  ),
  NotificationData(
    name: 'Isabel Cruz',
    post: 'Nov 4',
    description: 'accepted your friend request.',
    avatarPath: AppImages.avatar1,
    postIndex: 6,
  ),
  NotificationData(
    name: 'Paolo Garcia',
    post: 'Nov 3',
    description: 'mentioned you in a post.',
    avatarPath: AppImages.avatar3,
    postIndex: 7,
  ),
  NotificationData(
    name: 'Camille Ramos',
    post: 'Nov 2',
    description: 'liked your comment.',
    avatarPath: AppImages.avatar4,
    postIndex: 8,
  ),
  NotificationData(
    name: 'Daniel Aquino',
    post: 'Nov 1',
    description: 'shared your post.',
    avatarPath: AppImages.avatar5,
    postIndex: 9,
  ),
];

const String profileName = 'Matt Omalin';

const String profileBio =
    'BSIT Student | Interested in Technology and Programming';

const int profileFollowers = 1200;
const int profileFollowing = 350;

class AboutData {
  final String title;
  final String description;
  final IconData icon;

  const AboutData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

const List<AboutData> profileAbout = [
  AboutData(
    title: 'Education',
    description: 'BSIT Student',
    icon: Icons.school,
  ),
  AboutData(
    title: 'Field of Study',
    description: 'Information Technology',
    icon: Icons.computer,
  ),
  AboutData(
    title: 'Interests',
    description: 'Programming, Technology, Mobile and Web Development',
    icon: Icons.favorite,
  ),
  AboutData(
    title: 'Skills',
    description: 'Flutter, Dart, HTML, CSS and JavaScript',
    icon: Icons.code,
  ),
];

final List<PostData> profilePostList = [
  PostData(
    userName: profileName,
    content: 'Welcome to my profile! This is my personal space.',
    date: 'December 9',
    likes: 120,
    comments: 15,
    hasImage: true,
    imagePath: AppImages.post1,
    avatarPath: AppImages.myAvatar,
  ),
  PostData(
    userName: profileName,
    content: 'Working on my Flutter mobile application!',
    date: 'December 8',
    likes: 85,
    comments: 10,
    hasImage: true,
    imagePath: AppImages.pc,
    avatarPath: AppImages.myAvatar,
  ),
  PostData(
    userName: profileName,
    content: 'Learning something new every day. Keep improving!',
    date: 'December 7',
    likes: 65,
    comments: 8,
    avatarPath: AppImages.myAvatar,
  ),
];
