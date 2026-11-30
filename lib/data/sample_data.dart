import 'app_images.dart';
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
    content: 'Kicking off the holiday season with the org!',
    date: 'December 2',
    likes: 200,
    comments: 42,
    hasImage: true,
    imagePath: AppImages.post1,
    avatarPath: AppImages.avatar2,
  ),
  PostData(
    userName: 'Ana Reyes',
    content: 'Finally finished my Flutter lab activity. ListView is life!',
    date: 'November 27',
    likes: 58,
    comments: 9,
    avatarPath: AppImages.avatar3,
  ),
  PostData(
    userName: 'Carlo Mendoza',
    content: 'Sunset at the campus today. Worth staying late for.',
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
    content: 'Our capstone demo went better than expected!',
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
    content: 'Weekend hike with the barkada. Mt. Pulag next!',
    date: 'November 18',
    likes: 276,
    comments: 31,
    hasImage: true,
    imagePath: AppImages.post4,
    avatarPath: AppImages.avatar3,
  ),
  PostData(
    userName: 'Camille Ramos',
    content: 'Reminder: submission of Lab Activity 2 is this Friday.',
    date: 'November 15',
    likes: 134,
    comments: 22,
    avatarPath: AppImages.avatar4,
  ),
  PostData(
    userName: 'Daniel Aquino',
    content: 'New coffee shop near campus is open. Highly recommended.',
    date: 'November 12',
    likes: 87,
    comments: 14,
    hasImage: true,
    imagePath: AppImages.post5,
    avatarPath: AppImages.avatar5,
  ),
];


class NotificationData {
  final String name; // who triggered it
  final String post; // date shown after "Posted:"
  final String description; // what happened
  final String? avatarPath;

  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    this.avatarPath,
  });
}

// 20 notifications
const List<NotificationData> notificationList = [
  NotificationData(name: 'Maria Santos', post: 'Nov 28', description: 'liked your post.', avatarPath: AppImages.avatar1),
  NotificationData(name: 'Juan Dela Cruz', post: 'Dec 2', description: 'commented: "Congrats!"', avatarPath: AppImages.avatar2),
  NotificationData(name: 'Ana Reyes', post: 'Nov 27', description: 'shared your post.', avatarPath: AppImages.avatar3),
  NotificationData(name: 'Carlo Mendoza', post: 'Nov 25', description: 'liked your photo.', avatarPath: AppImages.avatar4),
  NotificationData(name: 'Bea Villanueva', post: 'Nov 24', description: 'mentioned you in a comment.', avatarPath: AppImages.avatar5),
  NotificationData(name: 'Miguel Torres', post: 'Nov 22', description: 'sent you a friend request.', avatarPath: AppImages.avatar2),
  NotificationData(name: 'Isabel Cruz', post: 'Nov 20', description: 'liked your comment.', avatarPath: AppImages.avatar1),
  NotificationData(name: 'Paolo Garcia', post: 'Nov 18', description: 'tagged you in a photo.', avatarPath: AppImages.avatar3),
  NotificationData(name: 'Camille Ramos', post: 'Nov 15', description: 'commented: "Nice one!"', avatarPath: AppImages.avatar4),
  NotificationData(name: 'Daniel Aquino', post: 'Nov 12', description: 'liked your post.', avatarPath: AppImages.avatar5),
  NotificationData(name: 'Maria Santos', post: 'Nov 10', description: 'replied to your comment.', avatarPath: AppImages.avatar1),
  NotificationData(name: 'Juan Dela Cruz', post: 'Nov 9', description: 'invited you to a group.', avatarPath: AppImages.avatar2),
  NotificationData(name: 'Ana Reyes', post: 'Nov 8', description: 'liked your photo.', avatarPath: AppImages.avatar3),
  NotificationData(name: 'Carlo Mendoza', post: 'Nov 7', description: 'shared a memory with you.', avatarPath: AppImages.avatar4),
  NotificationData(name: 'Bea Villanueva', post: 'Nov 6', description: 'commented: "Haha same!"', avatarPath: AppImages.avatar5),
  NotificationData(name: 'Miguel Torres', post: 'Nov 5', description: 'liked your post.', avatarPath: AppImages.avatar2),
  NotificationData(name: 'Isabel Cruz', post: 'Nov 4', description: 'accepted your friend request.', avatarPath: AppImages.avatar1),
  NotificationData(name: 'Paolo Garcia', post: 'Nov 3', description: 'mentioned you in a post.', avatarPath: AppImages.avatar3),
  NotificationData(name: 'Camille Ramos', post: 'Nov 2', description: 'liked your comment.', avatarPath: AppImages.avatar4),
  NotificationData(name: 'Daniel Aquino', post: 'Nov 1', description: 'shared your post.', avatarPath: AppImages.avatar5),
];
