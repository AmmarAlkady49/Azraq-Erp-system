import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';

class BuildEmptyStateWidget extends StatelessWidget {
  final bool isWeb;
  final IconData icon;
  final String title;
  final String subtitle;
  const BuildEmptyStateWidget({super.key,
    required this.isWeb,
    this.icon = Icons.inbox,
    required this.title ,
    required this.subtitle ,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: isWeb ? 80 : 64.sp,
            color: Colors.grey[300],
          ),
          SizedBox(height: isWeb ? 16 : 12.h),
          Text(
            title,
            style: AppTextStyles.font16BlackW600.copyWith(
              fontSize: isWeb ? 18 : 16.sp,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            subtitle,
            style: AppTextStyles.font14GreyW400.copyWith(
              fontSize: isWeb ? 15 : 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}