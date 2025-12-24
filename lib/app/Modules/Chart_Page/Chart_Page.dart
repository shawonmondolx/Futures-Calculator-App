import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../Custom_Widgets/Custom_nevbar.dart';
import '../Home_Page/HomeController.dart';

class ChartPage extends StatelessWidget {
  ChartPage({super.key});

  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: Center(
          child: WebViewWidget(controller: controller.chartWebController),
        ),
      ),
    );
  }
}
