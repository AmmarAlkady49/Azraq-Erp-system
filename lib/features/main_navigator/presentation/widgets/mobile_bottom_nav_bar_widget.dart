import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/colors.dart';
import '../../data/models/nav_item_model.dart';

class MobileBottomNavBarWidget extends StatefulWidget {
  final List<NavItemModel> navItems;
  final int selectedIndex;
  final Function(int) onItemSelected;
  const MobileBottomNavBarWidget({
    super.key,
    required this.navItems,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<MobileBottomNavBarWidget> createState() =>
      _MobileBottomNavBarWidgetState();
}

class _MobileBottomNavBarWidgetState extends State<MobileBottomNavBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.withValues(alpha: 0.2), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              widget.navItems.length,
              (index) => _buildNavItem(
                data: widget.navItems[index],
                index: index,
                selectedIndex: widget.selectedIndex,
                onItemSelected: (widget.onItemSelected),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildNavItem({
  required NavItemModel data,
  required int index,
  required int selectedIndex,
  required Function(int) onItemSelected,
}) {
  final isSelected = selectedIndex == index;

  return Expanded(
    child: GestureDetector(
      onTap: () {
        if (selectedIndex != index) {
          onItemSelected(index);
        }
      },
      child: Container(
        color: Colors.transparent,

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: isSelected ? 3.h : 0),
              width: double.infinity,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Icon(
                data.icon,
                color: isSelected ? AppColors.primary : Colors.grey[600],
                size: 26.sp,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              data.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.font12GreyW500.copyWith(
                color: isSelected ? AppColors.primary : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
