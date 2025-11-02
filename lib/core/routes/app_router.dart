import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/routes/app_routes.dart';

import '../../features/main_navigator/presentation/screens/main_app_screen.dart';
import '../../features/settings/presentation/screens/add_new_item_screen.dart';
import '../../features/settings/presentation/screens/entering_basic_data_screen.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const MainAppScreen());
      case AppRoutes.enteringBasicData:
        return MaterialPageRoute(
          builder: (_) => const EnteringBasicDataScreen(),
        );
      case AppRoutes.addNewItem:
        return MaterialPageRoute(
          builder: (_) => const AddNewItemScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
