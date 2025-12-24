import 'package:btc_calculator/app/Constant/app_colors.dart';
import 'package:btc_calculator/app/Constant/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../HomeController.dart';

class CurrentPrice extends StatelessWidget {
  CurrentPrice({super.key});
  final controller = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: MediaQuery.of(context).size.width * 0.13,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: AppColors.darkGray),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Current Price', style: AppTextStyles.bodyText(context)),
              controller.isloadingPrice.value
                  ? Text(
                      'Loading...',
                      style: TextStyle(
                        color: AppColors.primaryText,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  : Text(
                      '\$${controller.currentPrice}',
                      style: TextStyle(
                        color: AppColors.primaryText,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ],
          ),
        ),
      );
    });
  }
}
