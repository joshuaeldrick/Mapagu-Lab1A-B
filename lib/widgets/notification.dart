import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.description,
    this.avatarAsset,
  });

  final String name;
  final String description;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24.r,
              backgroundColor: AppColors.lightGrey,
              backgroundImage: avatarAsset == null
                  ? null
                  : AssetImage(avatarAsset!),
              child: avatarAsset == null
                  ? const Icon(Icons.person, color: AppColors.grey)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: name, fontWeight: FontWeight.bold),
                  CustomText(
                    text: 'Posted: Post',
                    color: AppColors.grey,
                    fontSize: 13,
                  ),
                  SizedBox(height: 4.h),
                  CustomText(text: description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
