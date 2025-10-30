import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/helpers/responsive_helper.dart';
import '../../data/models/nav_item_model.dart';
import '../widgets/mobile_bottom_nav_bar_widget.dart';
import '../widgets/web_sidebar_widget.dart' hide MobileBottomNavBarWidget;

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Center(child: Text('الرئيسية', style: TextStyle(fontSize: 24))),
    Center(child: Text('العمل اليومي', style: TextStyle(fontSize: 24))),
    Center(child: Text('التقارير', style: TextStyle(fontSize: 24))),
    Center(child: Text('الإعدادات', style: TextStyle(fontSize: 24))),
  ];

  final List<NavItemModel> _navItems = [
    NavItemModel(icon: Iconsax.home, label: 'الرئيسية'),
    NavItemModel(icon: Iconsax.clipboard_text, label: 'العمل اليومي'),
    NavItemModel(icon: Iconsax.diagram, label: 'التقارير'),
    NavItemModel(icon: Iconsax.setting_2, label: 'الإعدادات'),
  ];

  @override
  Widget build(BuildContext context) {
    final isWeb = ResponsiveHelper.isWeb(context);

    if (isWeb) {
      // Web Layout with Sidebar
      return Scaffold(
        backgroundColor: Colors.white,
        body: Row(
          children: [
            WebSidebarWidget(
              navItems: _navItems,
              selectedIndex: _selectedIndex,
              onItemSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
            Expanded(
              child: _pages[_selectedIndex],
            ),
          ],
        ),
      );
    } else {
      // Mobile Layout with Bottom Nav
      return Scaffold(
        backgroundColor: Colors.white,
        body: _pages[_selectedIndex],
        bottomNavigationBar: MobileBottomNavBarWidget(
          navItems: _navItems,
          selectedIndex: _selectedIndex,
          onItemSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      );
    }
  }
}