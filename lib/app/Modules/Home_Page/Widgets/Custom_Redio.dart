import 'package:btc_calculator/app/Constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../HomeController.dart';

class CustomRadioButton1 extends StatelessWidget {
  CustomRadioButton1({super.key});
  final controller = Get.find<HomeController>();

  final List<String> options = ['Isolated', 'Cross'];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: options.map((option) {
          bool isSelected = controller.groupOption.value == option;
          return Row(
            children: [
              GestureDetector(
                onTap: () {
                  controller.groupOption.value = option;
                },
                child: Container(
                  width: MediaQuery.of((context)).size.width * 0.21,
                  padding: EdgeInsets.only(
                    left: 2,
                    right: 2,
                    top: 5,
                    bottom: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    border: Border.all(color: AppColors.darkGray),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Text(
                      option,
                      style: TextStyle(
                        color: isSelected ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
            ],
          );
        }).toList(),
      ),
    );
  }
}
