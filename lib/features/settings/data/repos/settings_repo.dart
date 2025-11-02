import 'package:flutter/material.dart';
import 'package:flutter_application_2/features/settings/data/model/basic_data_card_model.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/models/item_model.dart';
import '../../../../core/routes/app_routes.dart';

class SettingsRepo {
  final List<BasicDataCardModel> dataCards = [
    BasicDataCardModel(
      title: 'إدخال الأصناف',
      description: 'إضافة وإدارة أصناف المنتجات',
      icon: Iconsax.box,
      color: Colors.blue,
      routeName: AppRoutes.addNewItem
    ),
    BasicDataCardModel(
      title: 'إدخال العملاء',
      description: 'إضافة وإدارة بيانات العملاء',
      icon: Iconsax.people,
      color: Colors.green,
      routeName: AppRoutes.addNewItem
    ),
    BasicDataCardModel(
      title: 'إدخال الموردين',
      description: 'إضافة وإدارة بيانات الموردين',
      icon: Iconsax.truck_fast,
      color: Colors.orange,
      routeName: AppRoutes.addNewItem
    ),
    BasicDataCardModel(
      title: 'إدارة الخزنة',
      description: 'إضافة وإدارة الخزن والحسابات',
      icon: Iconsax.wallet_3,
      color: Colors.purple,
      routeName: AppRoutes.addNewItem
    ),
  ];

  // Sample data - replace with your actual data source
  final List<ItemModel> items = [
    ItemModel(
      id: 1,
      barcode: '123456789',
      name: 'منتج تجريبي 1',
      purchasePrice: 50.0,
      salePrice: 75.0,
      stockQuantity: 100,
      unit: 'قطعة',
    ),
    ItemModel(
      id: 2,
      barcode: '987654321',
      name: 'منتج تجريبي 2',
      purchasePrice: 120.0,
      salePrice: 180.0,
      stockQuantity: 50,
      unit: 'كرتونة',
    ),
  ];
}
