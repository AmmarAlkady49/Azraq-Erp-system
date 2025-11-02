import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/models/item_model.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/colors.dart';

class BuildMobileListItemsWidget extends StatefulWidget {
  final List<ItemModel> items;
  const BuildMobileListItemsWidget({super.key, required this.items});

  @override
  State<BuildMobileListItemsWidget> createState() =>
      _BuildMobileListItemsWidgetState();
}

class _BuildMobileListItemsWidgetState
    extends State<BuildMobileListItemsWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: widget.items.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        final item = widget.items[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: AppTextStyles.font16BlackW600.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Iconsax.edit_2, size: 20.sp),
                          color: AppColors.primary,
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              widget.items.remove(item);
                            });
                          },
                          icon: Icon(Iconsax.trash, size: 20.sp),
                          color: Colors.red,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                _buildInfoRow('الباركود', item.barcode),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoRow(
                        'سعر الشراء',
                        '${item.purchasePrice} ج.م',
                      ),
                    ),
                    Expanded(
                      child: _buildInfoRow(
                        'سعر البيع',
                        '${item.salePrice} ج.م',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoRow(
                        'الكمية',
                        item.stockQuantity.toString(),
                      ),
                    ),
                    Expanded(child: _buildInfoRow('الوحدة', item.unit)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: AppTextStyles.font12GreyW500.copyWith(
            fontSize: 13.sp,
            color: Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: AppTextStyles.font14GreyW400.copyWith(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
