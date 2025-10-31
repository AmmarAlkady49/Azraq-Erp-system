import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';

class ListTileCardSettingWidget extends StatelessWidget {
  final String title;
  final IconData leadingIcon;
  final VoidCallback onTap;
  const ListTileCardSettingWidget({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
        onTap: onTap,
        leading: Icon(leadingIcon, size: 24.sp),
        title: Text(
          title,
          style: AppTextStyles.font16BlackW500.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp),
      ),
    );
  }
}
