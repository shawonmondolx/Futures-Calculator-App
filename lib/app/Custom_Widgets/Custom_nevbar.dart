import 'package:btc_calculator/app/Custom_Widgets/widget_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Constant/app_colors.dart';

class CustomNevbar extends StatelessWidget {
  CustomNevbar({super.key});
  final controller = Get.find<WidgetController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: 60,
        width: double.infinity,
        color: controller.selectedvalue.value == 0
            ? AppColors.appBarColor
            : Colors.white60,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  controller.selectedvalue.value = 0;
                },
                icon: Icon(
                  Icons.calculate_sharp,
                  color: controller.selectedvalue.value == 0
                      ? Colors.white
                      : Colors.black,
                ),
              ),
              IconButton(
                onPressed: () {
                  controller.selectedvalue.value = 1;
                },
                icon: Icon(
                  Icons.network_cell_sharp,
                  color: controller.selectedvalue.value == 0
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
