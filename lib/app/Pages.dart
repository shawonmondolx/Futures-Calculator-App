import 'package:btc_calculator/app/Custom_Widgets/Custom_nevbar.dart';
import 'package:btc_calculator/app/Modules/About_Page/About_Page.dart';
import 'package:get/get.dart';

import 'App_Routes.dart';
import 'Custom_Widgets/Custom_nev_Route.dart';
import 'Modules/Home_Page/HomePage.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.Home, page: () => Homepage()),
    GetPage(name: AppRoutes.initial, page: () => CustomNevRoute()),
    GetPage(name: AppRoutes.About, page: () => AboutPage()),
  ];
}
