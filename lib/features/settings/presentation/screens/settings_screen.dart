import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/helpers/extentions.dart';
import 'package:flutter_application_2/core/helpers/spacing.dart';
import 'package:flutter_application_2/core/routes/app_routes.dart';
import 'package:flutter_application_2/core/theme/app_text_styles.dart';
import 'package:flutter_application_2/core/widgets/main_app_bar_for_mobile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../widgets/list_tile_card_setting_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBarForMobile(title: "الإعدادات"),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 18.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: double.infinity),
              Text(
                'عام',
                style: AppTextStyles.font16BlackW600.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
              verticalSpace(12),
              ListTileCardSettingWidget(
                title: 'إدخال البيانات الاساسية',
                leadingIcon: Iconsax.personalcard,
                onTap: () => context.pushNamed(AppRoutes.enteringBasicData),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
