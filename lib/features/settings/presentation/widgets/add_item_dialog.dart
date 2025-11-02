import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/widgets/my_elevated_icon_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/models/item_model.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/build_my_text_field.dart';

class AddItemDialog extends StatefulWidget {
  final bool isWeb;
  final Function(ItemModel) onSave;

  const AddItemDialog({super.key, required this.isWeb, required this.onSave});

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _barcodeController = TextEditingController();
  final _nameController = TextEditingController();
  final _purchasePriceController = TextEditingController();
  final _salePriceController = TextEditingController();
  final _quantityController = TextEditingController();
  String _selectedUnit = 'قطعة';

  final List<String> _units = ['قطعة', 'كرتونة', 'كيلو', 'متر', 'لتر'];

  @override
  void dispose() {
    _barcodeController.dispose();
    _nameController.dispose();
    _purchasePriceController.dispose();
    _salePriceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        width: widget.isWeb ? 600 : double.infinity,
        constraints: BoxConstraints(
          maxWidth: widget.isWeb
              ? 600
              : MediaQuery.of(context).size.width * 0.9,
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(widget.isWeb ? 32 : 24.w),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Iconsax.box_add,
                          color: AppColors.primary,
                          size: widget.isWeb ? 28 : 24.sp,
                        ),
                      ),
                      SizedBox(width: widget.isWeb ? 16 : 12.w),
                      Expanded(
                        child: Text(
                          'إضافة صنف جديد',
                          style: AppTextStyles.font20BlackW700.copyWith(
                            fontSize: widget.isWeb ? 22 : 20.sp,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),

                  SizedBox(height: widget.isWeb ? 24 : 20.h),

                  // Barcode
                  BuildMyTextField(
                    controller: _barcodeController,
                    label: 'الباركود',
                    icon: Iconsax.barcode,
                    hint: 'أدخل رقم الباركود',
                    validator: (value) {
                      if (value?.isEmpty ?? true) return 'الباركود مطلوب';
                      return null;
                    },
                    isWeb: widget.isWeb,
                  ),

                  SizedBox(height: widget.isWeb ? 16 : 14.h),

                  // Name
                  BuildMyTextField(
                    controller: _nameController,
                    label: 'اسم الصنف',
                    icon: Iconsax.box,
                    hint: 'أدخل اسم الصنف',
                    validator: (value) {
                      if (value?.isEmpty ?? true) return 'اسم الصنف مطلوب';
                      return null;
                    },
                    isWeb: widget.isWeb,
                  ),

                  SizedBox(height: widget.isWeb ? 16 : 14.h),

                  // Prices Row
                  Row(
                    children: [
                      Expanded(
                        child: BuildMyTextField(
                          controller: _purchasePriceController,
                          label: 'سعر الشراء',
                          icon: Iconsax.money_recive,
                          hint: '0.00',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value?.isEmpty ?? true) return 'مطلوب';
                            if (double.tryParse(value!) == null) {
                              return 'رقم غير صحيح';
                            }
                            return null;
                          },
                          isWeb: widget.isWeb,
                        ),
                      ),
                      SizedBox(width: widget.isWeb ? 16 : 12.w),
                      Expanded(
                        child: BuildMyTextField(
                          controller: _salePriceController,
                          label: 'سعر البيع',
                          icon: Iconsax.money_send,
                          hint: '0.00',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value?.isEmpty ?? true) return 'مطلوب';
                            if (double.tryParse(value!) == null) {
                              return 'رقم غير صحيح';
                            }
                            return null;
                          },
                          isWeb: widget.isWeb,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: widget.isWeb ? 16 : 14.h),

                  // Quantity and Unit Row
                  Row(
                    children: [
                      Expanded(
                        child: BuildMyTextField(
                          controller: _quantityController,
                          label: 'الكمية في المخزون',
                          icon: Iconsax.archive,
                          hint: '0',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value?.isEmpty ?? true) return 'مطلوب';
                            if (int.tryParse(value!) == null) {
                              return 'رقم غير صحيح';
                            }
                            return null;
                          },
                          isWeb: widget.isWeb,
                        ),
                      ),
                      SizedBox(width: widget.isWeb ? 16 : 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'الوحدة',
                              style: AppTextStyles.font14GreyW400.copyWith(
                                fontSize: widget.isWeb ? 15 : 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: _selectedUnit,
                              style: AppTextStyles.font12BlackW700,
                              dropdownColor: Colors.white,
                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Iconsax.weight,
                                  size: widget.isWeb ? 20 : 20.sp,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey.withValues(alpha: 0.3),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey.withValues(alpha: 0.3),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                    width: 2,
                                  ),
                                ),
                              ),
                              items: _units.map((unit) {
                                return DropdownMenuItem(
                                  value: unit,
                                  child: Text(
                                    unit,
                                    style: AppTextStyles.font12BlackW700
                                        .copyWith(
                                          fontSize: widget.isWeb ? 14 : 12.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  _selectedUnit = value!;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: widget.isWeb ? 32 : 24.h),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: MyElevatedIconButton(
                          isWeb: widget.isWeb,
                          onTap: () => Navigator.pop(context),
                          icon: null,
                          label: 'إالغاء',
                          borderColor: Colors.grey.withValues(alpha: 0.3),
                          textColor: Colors.grey[700],
                          backgroundColor: Colors.white,
                        ),
                      ),

                      SizedBox(width: widget.isWeb ? 16 : 12.w),
                      Expanded(
                        child: MyElevatedIconButton(
                          isWeb: widget.isWeb,
                          onTap: () {},
                          icon: null,
                          label: 'حفظ الصنف',
                          textColor: Colors.white,
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
