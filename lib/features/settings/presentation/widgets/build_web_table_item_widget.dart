import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/models/item_model.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/colors.dart';

class BuildWebTableItemWidget extends StatefulWidget {
  final List<ItemModel> items;
  const BuildWebTableItemWidget({super.key, required this.items});

  @override
  State<BuildWebTableItemWidget> createState() =>
      _BuildWebTableItemWidgetState();
}

class _BuildWebTableItemWidgetState extends State<BuildWebTableItemWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        ),
        child: Table(
          columnWidths: const {
            0: FlexColumnWidth(1.5),
            1: FlexColumnWidth(2),
            2: FlexColumnWidth(1.2),
            3: FlexColumnWidth(1.2),
            4: FlexColumnWidth(1),
            5: FlexColumnWidth(1),
            6: FlexColumnWidth(1),
          },
          children: [
            // Header
            TableRow(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              children: [
                _buildTableHeader('الباركود'),
                _buildTableHeader('اسم الصنف'),
                _buildTableHeader('سعر الشراء'),
                _buildTableHeader('سعر البيع'),
                _buildTableHeader('الكمية'),
                _buildTableHeader('الوحدة'),
                _buildTableHeader('إجراءات'),
              ],
            ),
            // Data rows
            ...widget.items.map(
              (item) => TableRow(
                children: [
                  _buildTableCell(item.barcode),
                  _buildTableCell(item.name),
                  _buildTableCell(
                    '${item.purchasePrice.toStringAsFixed(2)} ج.م',
                  ),
                  _buildTableCell('${item.salePrice.toStringAsFixed(2)} ج.م'),
                  _buildTableCell(item.stockQuantity.toString()),
                  _buildTableCell(item.unit),
                  _buildTableActions(item),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableHeader(String text) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        text,
        style: AppTextStyles.font14GreyW400.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTableCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        text,
        style: AppTextStyles.font14GreyW400.copyWith(color: Colors.black87),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTableActions(ItemModel item) {
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              // Edit functionality
            },
            icon: const Icon(Iconsax.edit_2, size: 18),
            color: AppColors.primary,
            tooltip: 'تعديل',
          ),
          IconButton(
            onPressed: () {
              setState(() {
                widget.items.remove(item);
              });
            },
            icon: const Icon(Iconsax.trash, size: 18),
            color: Colors.red,
            tooltip: 'حذف',
          ),
        ],
      ),
    );
  }
}
