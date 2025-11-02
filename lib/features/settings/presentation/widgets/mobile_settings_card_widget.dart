import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';

class MobileSettingsCardWidget extends StatelessWidget {
  final String title;
  final IconData leadingIcon;
  final VoidCallback onTap;
  const MobileSettingsCardWidget({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        overlayColor: WidgetStateProperty.all(Colors.grey.shade200),
        backgroundColor: WidgetStateProperty.all(Colors.white),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        ),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 8.w),
          Icon(leadingIcon, size: 24.sp, color: Colors.black),
          SizedBox(width: 12.w),
          Text(
            title,
            style: AppTextStyles.font16BlackW600.copyWith(
              // color: Colors.black87,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Icon(CupertinoIcons.chevron_back, size: 24.sp, color: Colors.black87),
          SizedBox(width: 8.w),
        ],
      ),
    );
  }
}
