import 'package:material_ui/material_ui.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const NotificationWidget(
          name: 'Joshua Mapagu',
          description: 'reacted to your post.',
          avatarAsset: 'assets/images/avatar_me.png',
        ),
      ],
    );
  }
}
