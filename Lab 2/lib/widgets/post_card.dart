
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.profileImage,
    this.imageAsset,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final String profileImage;
  final String? imageAsset;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        vertical: 8.h,
        horizontal: 8.w,
      ),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile picture, name, and date.
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage:
                      authorName == 'Mherylle Pascual'
                          ? const AssetImage(
                              'assets/images/profile_mherylle.png',
                            )
                          : authorName == 'Iris Santos'
                              ? const AssetImage(
                                  'assets/images/profile_iris.png',
                                )
                              : null,
                  child: authorName == 'Mherylle Pascual' ||
                          authorName == 'Iris Santos'
                      ? null
                      : Icon(
                          Icons.person,
                          size: 25.sp,
                          color: AppColors.grey,
                        ),
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: authorName,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: date,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.more_horiz,
                  color: AppColors.grey,
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Post text.
            CustomText(text: text),

            SizedBox(height: 10.h),

            // Optional post image.
            if (imageAsset != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  imageAsset!,
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    debugPrint('Post image error: $error');
                    return Container(
                      width: double.infinity,
                      height: 200.h,
                      color: AppColors.lightGrey,
                      alignment: Alignment.center,
                      child: const CustomText(
                        text: 'Unable to load post image',
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
              ),

            SizedBox(height: 10.h),

            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                const Spacer(),
                Flexible(
                  child: Text(
                    '42 Comments   5 Shares',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(),

            // Like, Comment, and Share buttons.
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: 'Like',
                    onTap: onLike,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onTap: () {},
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

            // Write a comment field.
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 8.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: AppColors.grey,
              size: 18,
            ),
            SizedBox(width: 4.w),
            Flexible(
              child: CustomText(
                text: label,
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
