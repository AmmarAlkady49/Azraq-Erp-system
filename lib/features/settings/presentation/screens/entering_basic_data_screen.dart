import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/helpers/responsive_helper.dart';
import 'package:flutter_application_2/core/theme/app_text_styles.dart';
import 'package:flutter_application_2/core/widgets/main_app_bar_for_mobile.dart';
import 'package:flutter_application_2/core/widgets/web_header.dart';
import 'package:flutter_application_2/features/settings/data/repos/settings_repo.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/build_mobile_list_card_widget.dart';
import '../widgets/build_web_grid_widget.dart';

class EnteringBasicDataScreen extends StatelessWidget {
  const EnteringBasicDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = ResponsiveHelper.isWeb(context);
    final dataCards = SettingsRepo().dataCards;

    Widget content = SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isWeb ? 32.0 : 16.0.w,
          vertical: isWeb ? 24.0 : 18.0.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWeb) ...[
              Text(
                'البيانات الأساسية',
                style: AppTextStyles.font20BlackW700.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 8),
              Text(
                'قم بإدارة البيانات الأساسية للنظام',
                style: AppTextStyles.font12GreyW500.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 24),
            ],
            // Grid layout for cards
            isWeb
                ? BuildWebGridWidget(cards: dataCards)
                : BuildMobileListWidget(cards: dataCards),
          ],
        ),
      ),
    );

    if (isWeb) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(
          child: Column(
            children: [
              WebHeader(
                title: "البيانات الأساسية للنظام",
                showBackButton: true,
              ),
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(
                    maxWidth: ResponsiveHelper.maxWidth,
                  ),
                  child: content,
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: MainAppBarForMobile(
          title: "البيانات الأساسية للنظام",
          showBackButton: true,
        ),
        body: SafeArea(child: content),
      );
    }
  }
}
