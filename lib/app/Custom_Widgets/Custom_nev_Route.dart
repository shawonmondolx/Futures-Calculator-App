import 'package:btc_calculator/app/Custom_Widgets/widget_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Modules/Chart_Page/Chart_Page.dart';
import '../Modules/Home_Page/HomePage.dart';
import 'Custom_nevbar.dart';

class CustomNevRoute extends StatelessWidget {
  CustomNevRoute({super.key});

  final controller = Get.put(WidgetController());

  final List<Widget> pages = [Homepage(), ChartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[controller.selectedvalue.value]),
      bottomNavigationBar: CustomNevbar(),
    );
  }
}
