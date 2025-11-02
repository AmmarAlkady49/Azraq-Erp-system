import 'dart:convert';

class ItemModel {
  final int id;
  final String unit;
  final String name;
  final String barcode;
  final double salePrice;
  final double purchasePrice;
  final int stockQuantity;

  ItemModel({
    required this.id,
    required this.unit,
    required this.name,
    required this.barcode,
    required this.salePrice,
    required this.purchasePrice,
    required this.stockQuantity,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'unit': unit,
      'name': name,
      'barcode': barcode,
      'salePrice': salePrice,
      'purchasePrice': purchasePrice,
      'stockQuantity': stockQuantity,
    };
  }

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      id: map['id'] as int,
      unit: map['unit'] as String,
      name: map['name'] as String,
      barcode: map['barcode'] as String,
      salePrice: map['salePrice'] as double,
      purchasePrice: map['purchasePrice'] as double,
      stockQuantity: map['stockQuantity'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory ItemModel.fromJson(String source) =>
      ItemModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
