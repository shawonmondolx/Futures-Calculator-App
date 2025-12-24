import 'package:btc_calculator/app/Modules/Home_Page/HomeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../Constant/app_colors.dart';

class CustomCard extends StatelessWidget {
  CustomCard({
    super.key,
    required this.title,
    required this.titleColor,
    required this.borderColor,
    required this.subtitle,
    required this.p,
    required this.r,
    required this.l,
  });
  final String title;
  final Color titleColor;
  final Color borderColor;
  final Color subtitle;
  final String p;
  final String r;
  final String l;

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(
            label: 'P&L:',
            value: '$p USDT',
            valueColor: controller.isLongNegative.value
                ? subtitle
                : Colors.green,
          ),
          const SizedBox(height: 4),
          _buildInfoRow(
            label: 'ROI:',
            value: '$r%',
            valueColor: controller.isLongNegative.value
                ? subtitle
                : Colors.green,
          ),
          const SizedBox(height: 4),
          _buildInfoRow(
            label: 'Liq.Price:',
            value: '\$$l',
            valueColor: controller.isLongNegative.value
                ? subtitle
                : Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 11, color: AppColors.darkGray)),
        Flexible(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: valueColor,
            ),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
