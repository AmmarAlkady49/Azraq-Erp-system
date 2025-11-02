import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/helpers/extentions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'mobile_settings_card_widget.dart';
import 'web_settings_card_widget.dart';

class SettingsScreenContentWidget extends StatelessWidget {
  final bool isWeb;
  const SettingsScreenContentWidget({super.key, required this.isWeb});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 32.0 : 16.0.w,
        vertical: isWeb ? 24.0 : 18.0.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: double.infinity),
          Text(
            'إعدادات النظام',
            style: AppTextStyles.font16BlackW600.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: isWeb ? 18 : 16.sp,
            ),
          ),
          verticalSpace(isWeb ? 16 : 12.h),

          // Use different card widgets based on platform
          if (isWeb)
            WebSettingsCardWidget(
              title: 'البيانات الأساسية للنظام',
              subtitle: 'الأصناف، العملاء، الموردين، والخزنة',
              leadingIcon: Iconsax.folder_2,
              onTap: () => context.pushNamed(AppRoutes.enteringBasicData),
            )
          else
            MobileSettingsCardWidget(
              title: 'البيانات الأساسية للنظام',
              leadingIcon: Iconsax.folder_2,
              onTap: () => context.pushNamed(AppRoutes.enteringBasicData),
            ),
        ],
      ),
    );
  }
}
