import 'package:material_ui/material_ui.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const notifications = [
      CustomInfo(
        name: 'Joshua Mapagu',
        subtitle: 'Posted: Post',
        description: 'reacted to your post.',
        avatarAsset: 'assets/images/avatar_me.png',
      ),
      CustomInfo(
        name: 'Mika Santos',
        description: 'commented on your photo.',
        avatarAsset: 'assets/images/avatar_classmate2.png',
      ),
      CustomInfo(
        name: 'Andrea Reyes',
        description: 'liked your recent post.',
        avatarAsset: 'assets/images/avatar_classmate3.png',
      ),
      CustomInfo(
        name: 'Paolo Garcia',
        description: 'mentioned you in a comment.',
        avatarAsset: 'assets/images/avatar_classmate4.png',
      ),
      CustomInfo(
        name: 'Ella Cruz',
        description: 'reacted to your post.',
        avatarAsset: 'assets/images/avatar_classmate5.jpg',
      ),
      CustomInfo(
        name: 'Nathan Lim',
        description: 'commented: "Well done!"',
        avatarAsset: 'assets/images/avatar_classmate6.jpg',
      ),
      CustomInfo(
        name: 'Joshua Mapagu',
        description: 'shared a new photo.',
        avatarAsset: 'assets/images/avatar_me.png',
      ),
      CustomInfo(
        name: 'Mika Santos',
        description: 'liked your photo.',
        avatarAsset: 'assets/images/avatar_classmate2.png',
      ),
      CustomInfo(
        name: 'Andrea Reyes',
        description: 'reacted to your post.',
        avatarAsset: 'assets/images/avatar_classmate3.png',
      ),
      CustomInfo(
        name: 'Paolo Garcia',
        description: 'commented on your post.',
        avatarAsset: 'assets/images/avatar_classmate4.png',
      ),
      CustomInfo(
        name: 'Ella Cruz',
        description: 'liked your recent post.',
        avatarAsset: 'assets/images/avatar_classmate5.jpg',
      ),
      CustomInfo(
        name: 'Nathan Lim',
        description: 'mentioned you in a comment.',
        avatarAsset: 'assets/images/avatar_classmate6.jpg',
      ),
      CustomInfo(
        name: 'Joshua Mapagu',
        description: 'commented: "See you there!"',
        avatarAsset: 'assets/images/avatar_me.png',
      ),
      CustomInfo(
        name: 'Mika Santos',
        description: 'reacted to your photo.',
        avatarAsset: 'assets/images/avatar_classmate2.png',
      ),
      CustomInfo(
        name: 'Andrea Reyes',
        description: 'shared your post.',
        avatarAsset: 'assets/images/avatar_classmate3.png',
      ),
      CustomInfo(
        name: 'Paolo Garcia',
        description: 'liked your photo.',
        avatarAsset: 'assets/images/avatar_classmate4.png',
      ),
      CustomInfo(
        name: 'Ella Cruz',
        description: 'commented on your recent post.',
        avatarAsset: 'assets/images/avatar_classmate5.jpg',
      ),
      CustomInfo(
        name: 'Clefford M. Canoy',
        description: 'liked your post.',
        avatarAsset: 'assets/images/avatar_classmate1.png',
      ),
      CustomInfo(
        name: 'Joshua Mapagu',
        description: 'liked your photo.',
        avatarAsset: 'assets/images/avatar_me.png',
      ),
      CustomInfo(
        name: 'Mika Santos',
        description: 'commented: "Looking great!"',
        avatarAsset: 'assets/images/avatar_classmate7.jpg',
      ),
      CustomInfo(
        name: 'Alex Morgan',
        subtitle: 'Posted: Photo',
        description: 'commented on your photo.',
        avatarUrl:
            'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=160',
      ),
    ];

    return ListView(children: notifications);
  }
}
