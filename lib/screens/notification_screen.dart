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
          description: 'reacted to your post.',
          avatarAsset: 'assets/images/avatar_me.png',
        ),
      ],
    );
  }
}
