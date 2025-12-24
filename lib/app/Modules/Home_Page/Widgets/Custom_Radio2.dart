import 'package:btc_calculator/app/Modules/Home_Page/HomeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Constant/app_colors.dart';

class CustomRadio2 extends StatelessWidget {
  CustomRadio2({super.key});
  final controller = Get.find<HomeController>();
  final List option = ['Market', 'Limit'];
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: option.asMap().entries.map((entry) {
          final int index = entry.key;
          final String item = entry.value;
          final bool isSelected = controller.groupOption2.value == item;

          return GestureDetector(
            onTap: () {
              controller.groupOption2.value = item;
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.21,
              margin: EdgeInsets.only(
                right: index == 0 ? 10 : 0, // 👈 margin only for "Market"
              ),
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                border: Border.all(color: AppColors.darkGray),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  item,
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
