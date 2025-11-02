import 'package:flutter/widgets.dart';

class BasicDataCardModel {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String routeName;

  BasicDataCardModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.routeName,
  });
}
