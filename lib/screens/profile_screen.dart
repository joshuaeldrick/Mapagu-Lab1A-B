import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          _ProfileHeader(),
          TabBar(
            labelColor: AppColors.facebookBlue,
            unselectedLabelColor: AppColors.grey,
            indicatorColor: AppColors.facebookBlue,
            tabs: const [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView(
                  padding: EdgeInsets.only(top: 4.h),
                  children: [
                    PostCard(
                      authorName: 'Joshua Mapagu',
                      date: 'Today',
                      text: 'Enjoying the day!',
                      likes: 12,
                      comments: 3,
                      avatarAsset: 'assets/images/avatar_me.png',
                      onLike: () {},
                      onComment: () {},
                    ),
                  ],
                ),
                ListView(
                  padding: EdgeInsets.all(8.w),
                  children: const [
                    CustomInfo(
                      name: 'About Joshua',
                      description:
                          'I am a mobile programming student who enjoys learning Flutter and building useful apps.',
                    ),
                  ],
                ),
                GridView.builder(
                  padding: EdgeInsets.all(4.w),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                  ),
                  itemCount: _profilePhotos.length,
                  itemBuilder: (context, index) => Image.asset(
                    _profilePhotos[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: AppColors.lightGrey,
                      child: const Icon(Icons.image, color: AppColors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const _profilePhotos = [
  'assets/images/avatar_me.png',
  'assets/images/avatar_classmate.png',
  'assets/images/post_image.jpg',
];

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 150.h,
          width: double.infinity,
          child: Image.asset(
            'assets/images/post_image.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.lightGrey,
              child: const Icon(Icons.image, color: AppColors.grey),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(12.w, 0, 12.w, 8.h),
          child: Column(
            children: [
              Transform.translate(
                offset: Offset(0, -32.h),
                child: CircleAvatar(
                  radius: 42.r,
                  backgroundColor: AppColors.white,
                  child: CircleAvatar(
                    radius: 38.r,
                    backgroundImage: const AssetImage(
                      'assets/images/avatar_me.png',
                    ),
                    onBackgroundImageError: (error, stackTrace) {},
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(0, -26.h),
                child: Column(
                  children: [
                    Text(
                      'Joshua Mapagu',
                      key: const ValueKey('profile-name'),
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '1,000 followers  ·  500 following',
                      style: TextStyle(color: AppColors.grey, fontSize: 14.sp),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        CustomButton(
                          label: 'Follow',
                          icon: Icons.person_add,
                          backgroundColor: AppColors.facebookBlue,
                          foregroundColor: AppColors.white,
                          onPressed: () {},
                        ),
                        SizedBox(width: 8.w),
                        CustomButton(
                          label: 'Message',
                          icon: Icons.message,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
