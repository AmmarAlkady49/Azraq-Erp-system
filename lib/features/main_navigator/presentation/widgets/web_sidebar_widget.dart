import 'package:flutter/material.dart';
import 'package:flutter_application_2/features/main_navigator/presentation/widgets/build_sidebar_item.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/colors.dart';
import '../../data/models/nav_item_model.dart';

class WebSidebarWidget extends StatelessWidget {
  final List<NavItemModel> navItems;
  final int selectedIndex;
  final Function(int) onItemSelected;

  const WebSidebarWidget({
    super.key,
    required this.navItems,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          left: BorderSide(color: Colors.grey.withValues(alpha: 0.2), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(3, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header/Logo Section
          Container(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.dashboard_rounded,
                  color: AppColors.primary,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  'لوحة التحكم',
                  style: AppTextStyles.font20BlackW700.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),

          Divider(color: Colors.grey.withValues(alpha: 0.2), height: 1),

          const SizedBox(height: 16),

          // Navigation Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: navItems.length,
              itemBuilder: (context, index) {
                return BuildSidebarItem(
                  data: navItems[index],
                  index: index,
                  selectedIndex: selectedIndex,
                  onItemSelected: onItemSelected,
                );
              },
            ),
          ),

          // Footer Section (optional)
          Divider(color: Colors.grey.withValues(alpha: 0.2), height: 1),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'الإصدار 1.0.0',
              style: AppTextStyles.font12GreyW500.copyWith(
                color: Colors.grey[500],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
