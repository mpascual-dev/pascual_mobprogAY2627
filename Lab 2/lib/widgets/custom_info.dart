
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImage,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImage;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 6.h,
      ),

      leading: ClipOval(
        child: profileImage != null
            ? Image.asset(
                profileImage!,
                width: 50.w,
                height: 50.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _defaultAvatar();
                },
              )
            : _defaultAvatar(),
      ),

      title: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      subtitle: Text('$post $description'),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      width: 50.w,
      height: 50.w,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.person,
        size: 30.sp,
        color: Colors.grey.shade600,
      ),
    );
  }
}
