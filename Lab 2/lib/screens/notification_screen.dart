
import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationItem {
  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.profileImage,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImage;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<NotificationItem> _notifications = [
    NotificationItem(
      name: 'Iris Santos',
      post: 'photo',
      description: 'liked your recent post.',
      profileImage: 'assets/images/profile_iris.png',
    ),
    NotificationItem(
      name: 'Angela Cruz',
      post: 'status update',
      description: 'commented: This is so nice!',
    ),
    NotificationItem(
      name: 'Mark Reyes',
      post: 'story',
      description: 'reacted to your story.',
    ),
    NotificationItem(
      name: 'Sofia Garcia',
      post: 'photo',
      description: 'mentioned you in a comment.',
    ),
    NotificationItem(
      name: 'Joshua Lim',
      post: 'status update',
      description: 'liked your recent post.',
    ),
    NotificationItem(
      name: 'Bea Mendoza',
      post: 'video',
      description: 'shared your post.',
    ),
    NotificationItem(
      name: 'Carlo Dizon',
      post: 'photo',
      description: 'commented: Great shot!',
    ),
    NotificationItem(
      name: 'Nina Flores',
      post: 'story',
      description: 'reacted ❤️ to your story.',
    ),
    NotificationItem(
      name: 'Paolo Garcia',
      post: 'status update',
      description: 'started following you.',
    ),
    NotificationItem(
      name: 'Iris Santos',
      post: 'photo',
      description: 'tagged you in a post.',
      profileImage: 'assets/images/profile_iris.png',
    ),
    NotificationItem(
      name: 'Mika Tan',
      post: 'photo',
      description: 'liked your recent post.',
    ),
    NotificationItem(
      name: 'Daniel Lee',
      post: 'status update',
      description: 'commented: I agree!',
    ),
    NotificationItem(
      name: 'Ella Ramos',
      post: 'story',
      description: 'mentioned you in her story.',
    ),
    NotificationItem(
      name: 'Gabby Torres',
      post: 'photo',
      description: 'sent you a friend request.',
    ),
    NotificationItem(
      name: 'Luis Bautista',
      post: 'video',
      description: 'reacted to your post.',
    ),
    NotificationItem(
      name: 'Chloe Rivera',
      post: 'status update',
      description: 'liked your recent post.',
    ),
    NotificationItem(
      name: 'Miguel Aquino',
      post: 'photo',
      description: 'commented: Looking good!',
    ),
    NotificationItem(
      name: 'Trisha Co',
      post: 'story',
      description: 'replied to your story.',
    ),
    NotificationItem(
      name: 'Andre Villanueva',
      post: 'photo',
      description: 'shared a memory with you.',
    ),
    NotificationItem(
      name: 'Kate Navarro',
      post: 'status update',
      description: 'liked your recent post.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, thickness: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];

          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
            profileImage: item.profileImage,
          );
        },
      ),
    );
  }
}
