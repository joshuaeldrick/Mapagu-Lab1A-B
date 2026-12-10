import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.description,
    this.avatarAsset,
    this.avatarUrl,
    this.subtitle,
  });

  final String name;
  final String description;
  final String? avatarAsset;
  final String? avatarUrl;
  final String? subtitle;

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
            _InfoAvatar(assetPath: avatarAsset, imageUrl: avatarUrl),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: name, fontWeight: FontWeight.bold),
                  if (subtitle != null && subtitle!.trim().isNotEmpty)
                    CustomText(
                      text: subtitle!,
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

class _InfoAvatar extends StatelessWidget {
  const _InfoAvatar({this.assetPath, this.imageUrl});

  final String? assetPath;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim() ?? '';
    final asset = assetPath?.trim() ?? '';
    if (url.isEmpty && asset.isEmpty) {
      return CircleAvatar(
        radius: 24.r,
        backgroundColor: AppColors.lightGrey,
        child: const Icon(Icons.person, color: AppColors.grey),
      );
    }

    return CircleAvatar(
      radius: 24.r,
      backgroundColor: AppColors.lightGrey,
      child: ClipOval(
        child: url.isNotEmpty
            ? Image.network(
                url,
                width: 48.r,
                height: 48.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: AppColors.grey),
              )
            : Image.asset(
                asset,
                width: 48.r,
                height: 48.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: AppColors.grey),
              ),
      ),
    );
  }
}
