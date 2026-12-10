import 'package:material_ui/material_ui.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const CustomInfo(
          name: 'Joshua Mapagu',
          subtitle: 'Posted: Post',
          description: 'reacted to your post.',
          avatarAsset: 'assets/images/avatar_me.png',
        ),
        const CustomInfo(
          name: 'Alex Morgan',
          subtitle: 'Posted: Photo',
          description: 'commented on your photo.',
          avatarUrl:
              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=160',
        ),
      ],
    );
  }
}
