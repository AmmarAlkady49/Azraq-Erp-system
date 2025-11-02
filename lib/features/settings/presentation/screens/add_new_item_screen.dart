import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/helpers/responsive_helper.dart';
import 'package:flutter_application_2/core/theme/app_text_styles.dart';
import 'package:flutter_application_2/core/widgets/main_app_bar_for_mobile.dart';
import 'package:flutter_application_2/core/widgets/my_elevated_icon_button.dart';
import 'package:flutter_application_2/core/widgets/web_header.dart';
import 'package:flutter_application_2/features/settings/data/repos/settings_repo.dart';
import 'package:flutter_application_2/features/settings/presentation/widgets/build_empty_state_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/models/item_model.dart';
import '../widgets/add_item_dialog.dart';
import '../widgets/build_mobile_list_items_widget.dart';
import '../widgets/build_web_table_item_widget.dart';

class AddNewItemScreen extends StatefulWidget {
  const AddNewItemScreen({super.key});

  @override
  State<AddNewItemScreen> createState() => _AddNewItemScreenState();
}

class _AddNewItemScreenState extends State<AddNewItemScreen> {
  final List<ItemModel> items = SettingsRepo().items;

  void _showAddItemDialog(BuildContext context) {
    final isWeb = ResponsiveHelper.isWeb(context);

    showDialog(
      context: context,
      builder: (context) => AddItemDialog(
        isWeb: isWeb,
        onSave: (item) {
          setState(() {
            items.add(item);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWeb = ResponsiveHelper.isWeb(context);

    Widget content = Column(
      children: [
        // Header with Add Button
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isWeb ? 32.0 : 16.0.w,
            vertical: isWeb ? 24.0 : 18.0.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'الأصناف',
                    style: AppTextStyles.font20BlackW700.copyWith(
                      fontSize: isWeb ? 24 : 20.sp,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'إجمالي الأصناف: ${items.length}',
                    style: AppTextStyles.font14GreyW400.copyWith(
                      fontSize: isWeb ? 15 : 14.sp,
                    ),
                  ),
                ],
              ),
              MyElevatedIconButton(
                isWeb: isWeb,
                label: 'إضافة صنف جديد',
                icon: Iconsax.add,
                onTap: () => _showAddItemDialog(context),
              ),
            ],
          ),
        ),

        // Items List/Table
        Expanded(
          child: items.isEmpty
              ? BuildEmptyStateWidget(
                  isWeb: isWeb,
                  title: 'لا توجد أصناف بعد',
                  subtitle: 'اضغط على زر إضافة صنف جديد لبدء الإضافة',
                  icon: Iconsax.box,
                )
              : isWeb
              ? BuildWebTableItemWidget(items: items)
              : BuildMobileListItemsWidget(items: items),
        ),
      ],
    );

    if (isWeb) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(
          child: Column(
            children: [
              WebHeader(
                title: "إدارة الأصناف",
                leadingIcon: Iconsax.box,
                showBackButton: true,
              ),
              Expanded(
                child: Center(
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: ResponsiveHelper.maxWidth,
                    ),
                    child: content,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: MainAppBarForMobile(
          title: "إدارة الأصناف",
          showBackButton: true,
        ),
        body: SafeArea(child: content),
      );
    }
  }
}