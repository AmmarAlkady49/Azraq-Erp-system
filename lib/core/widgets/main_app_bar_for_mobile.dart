import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/theme/app_text_styles.dart';
import 'package:flutter_application_2/core/theme/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainAppBarForMobile extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  const MainAppBarForMobile({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      titleTextStyle: AppTextStyles.font20BlackW700.copyWith(
        color: Colors.white,
        fontSize: 22.sp,
      ),
      centerTitle: true,
      backgroundColor: AppColors.primary.withValues(alpha: 0.9),
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.5),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
