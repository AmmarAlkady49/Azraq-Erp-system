import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';
import '../theme/colors.dart';

class MainAppBarForWeb extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData? leadingIcon;
  const MainAppBarForWeb({super.key, required this.title, this.leadingIcon});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      titleTextStyle: AppTextStyles.font20BlackW700
          .copyWith(fontSize: 24)
          .copyWith(color: Colors.white),
      leading: leadingIcon != null
          ? IconButton(
              icon: Icon(leadingIcon, size: 28, color: Colors.black),
              onPressed: () => Navigator.of(context).pop(),
            )
          : null,
      backgroundColor: AppColors.primary.withValues(alpha: 0.9),
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.5),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
