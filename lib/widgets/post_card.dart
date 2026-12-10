import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.onLike,
    required this.onComment,
    this.isLiked = false,
    this.avatarAsset,
    this.avatarUrl,
    this.imageAsset,
    this.imageUrl,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final int comments;
  final bool isLiked;
  final String? avatarAsset;
  final String? avatarUrl;
  final String? imageAsset;
  final String? imageUrl;
  final VoidCallback onLike;
  final VoidCallback onComment;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  final _commentController = TextEditingController();
  final _commentFocusNode = FocusNode();

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Avatar(
                  assetPath: widget.avatarAsset,
                  imageUrl: widget.avatarUrl,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.authorName,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: widget.date,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: widget.text),
            SizedBox(height: 10.h),
            if (widget.imageAsset != null || widget.imageUrl != null) ...[
              _PostImage(
                assetPath: widget.imageAsset,
                imageUrl: widget.imageUrl,
              ),
              SizedBox(height: 10.h),
            ],
            Row(
              children: [
                Icon(Icons.thumb_up, color: AppColors.facebookBlue, size: 18.r),
                SizedBox(width: 4.w),
                CustomText(text: '${widget.likes}'),
                const Spacer(),
                Flexible(
                  child: Text(
                    '${widget.comments} Comments   5 Shares',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 13.sp, color: AppColors.grey),
                  ),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: widget.isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_outlined,
                    label: 'Like',
                    color: widget.isLiked
                        ? AppColors.facebookBlue
                        : AppColors.grey,
                    onTap: widget.onLike,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onTap: () => _commentFocusNode.requestFocus(),
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            TextField(
              controller: _commentController,
              focusNode: _commentFocusNode,
              textInputAction: TextInputAction.send,
              onSubmitted: (comment) {
                if (comment.trim().isEmpty) return;
                widget.onComment();
                _commentController.clear();
              },
              decoration: InputDecoration(
                hintText: 'Write a comment...',
                hintStyle: TextStyle(color: AppColors.grey, fontSize: 14.sp),
                filled: true,
                fillColor: AppColors.lightGrey,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 8.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({this.assetPath, this.imageUrl});

  final String? assetPath;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim() ?? '';
    final asset = assetPath?.trim() ?? '';
    if (url.isEmpty && asset.isEmpty) {
      return CircleAvatar(
        radius: 20.r,
        backgroundColor: AppColors.lightGrey,
        child: const Icon(Icons.person, color: AppColors.grey),
      );
    }
    return CircleAvatar(
      radius: 20.r,
      backgroundColor: AppColors.lightGrey,
      child: ClipOval(
        child: url.isNotEmpty
            ? Image.network(
                url,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: AppColors.grey),
              )
            : Image.asset(
                asset,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: AppColors.grey),
              ),
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  const _PostImage({this.assetPath, this.imageUrl});

  final String? assetPath;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim() ?? '';
    final asset = assetPath?.trim() ?? '';
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: url.isNotEmpty
          ? Image.network(
              url,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
              errorBuilder: _imageFallback,
            )
          : asset.isNotEmpty
          ? Image.asset(
              asset,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
              errorBuilder: _imageFallback,
            )
          : _imageFallback(context, Object(), StackTrace.current),
    );
  }

  Widget _imageFallback(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    return Container(
      width: double.infinity,
      height: 200.h,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: const CustomText(text: 'Post image', color: AppColors.grey),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.grey,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20.r),
            SizedBox(width: 6.w),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(color: color, fontSize: 14.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
