import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_text_styles.dart';
import '../theme/colors.dart';

class MyElevatedIconButton extends StatelessWidget {
  final bool isWeb;
  final Function() onTap;
  final String label;
  final IconData? icon;
  final Color? iconColor;
  final Color? textColor;
  final Color? backgroundColor;
  final Color? borderColor;
  const MyElevatedIconButton({
    super.key,
    required this.isWeb,
    required this.onTap,
    this.icon,
    this.iconColor = Colors.white,
    required this.label,
    this.textColor = Colors.white,
    this.backgroundColor = AppColors.primary,
    this.borderColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: icon == null
          ? const SizedBox.shrink()
          : Icon(icon, size: isWeb ? 20 : 20.sp, color: iconColor),
      label: Text(
        label,
        style: AppTextStyles.font16BlackW600.copyWith(
          fontSize: isWeb ? 15 : 14.sp,
          color: textColor,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: EdgeInsets.symmetric(
          horizontal: isWeb ? 24 : 16.w,
          vertical: isWeb ? 16 : 12.h,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: borderColor!),
        ),
      ),
    );
  }
}
