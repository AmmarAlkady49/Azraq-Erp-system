import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/widgets/main_app_bar_for_mobile.dart';
import 'package:flutter_application_2/core/helpers/responsive_helper.dart';
import 'package:flutter_application_2/core/widgets/web_header.dart';
import 'package:flutter_application_2/features/settings/presentation/widgets/settings_screen_content_widget.dart';
import 'package:iconsax/iconsax.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    bool isWeb = ResponsiveHelper.isWeb(context);

    if (isWeb) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WebHeader(title: "الإعدادات", leadingIcon: Iconsax.setting_2),
                // Settings Content
                Container(
                  constraints: BoxConstraints(maxWidth: 800),
                  child: SettingsScreenContentWidget(isWeb: isWeb),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: MainAppBarForMobile(title: "الإعدادات"),
        body: SafeArea(
          child: SingleChildScrollView(
            child: SettingsScreenContentWidget(isWeb: isWeb),
          ),
        ),
      );
    }
  }
}
