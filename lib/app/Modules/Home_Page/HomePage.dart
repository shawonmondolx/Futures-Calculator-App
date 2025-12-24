import 'package:btc_calculator/app/App_Routes.dart';
import 'package:btc_calculator/app/Constant/app_colors.dart';
import 'package:btc_calculator/app/Modules/Home_Page/HomeController.dart';
import 'package:btc_calculator/app/Modules/Home_Page/Widgets/Custom_Dropdown.dart';
import 'package:btc_calculator/app/Modules/Home_Page/Widgets/Custom_Radio2.dart';
import 'package:btc_calculator/app/Modules/Home_Page/Widgets/Custom_Redio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Constant/app_text_styles.dart';
import '../../Custom_Widgets/Custom_Text_Formfield.dart';
import 'Widgets/Current_Price.dart';
import 'Widgets/Custom_Card.dart';
import 'Widgets/Leverage_Slider.dart';

class Homepage extends StatefulWidget {
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
  final controller = Get.put(HomeController());
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.fieldColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: kToolbarHeight - 20,
        title: Row(
          children: [
            Image.asset('assets/Image/main_Logo-removebg.png', scale: 12),
            Text(
              'Futures P&L Calculator',
              style: AppTextStyles.heading1(context),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.About);
            },
            icon: Icon(Icons.info, color: Colors.white),
          ),
        ],
        backgroundColor: AppColors.appBarColor,
        elevation: 4.0,
      ),
      body: Stack(
        children: [
          Container(
            height: 1,
            width: double.infinity,
            color: Colors.white.withOpacity(0.5),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10, left: 10, bottom: 5),
            child: ListView(
              children: [
                const SizedBox(height: 5),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '*Liquidation calculated using 0.5% Maintenance Margin Rate (MMR)*',
                    style: AppTextStyles.heading2(context),
                  ),
                ),
                const SizedBox(height: 10),
                Text('Trading Pair', style: AppTextStyles.bodyText(context)),
                const SizedBox(height: 4),
                CustomDropdown(),
                const SizedBox(height: 8),
                CurrentPrice(),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Margin Mode', style: AppTextStyles.heading2(context)),
                    Padding(
                      padding: const EdgeInsets.only(right: 60),
                      child: Text(
                        'Order Type',
                        style: AppTextStyles.heading2(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(child: CustomRadioButton1()),
                    const SizedBox(width: 10),
                    Expanded(child: CustomRadio2()),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Leverage', style: AppTextStyles.heading2(context)),
                LeverageSlider(),
                const SizedBox(height: 8),
                Obx(
                  () => AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: widget.controller.groupOption.value == 'Isolated'
                        ? const SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Available Margin (USDT - Total Account Balance)',
                                  style: AppTextStyles.heading2(context),
                                ),
                              ),
                              const SizedBox(height: 4),
                              CustomTextField(
                                keyBoard: TextInputType.number,
                                onChanged: (value) {
                                  widget.controller.availableMargin.value =
                                      double.tryParse(value) ?? 0.0;
                                  widget.controller.calculateFutures();
                                },
                                labelText: 'USDT',
                                hintText: '',
                                Onsave: (String p1) {},
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                  ),
                ),
                Text(
                  'Initial Margin for Trade (USDT)',
                  style: TextStyle(
                    color: AppColors.darkGray,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                CustomTextField(
                  keyBoard: TextInputType.number,
                  onChanged: (value) {
                    widget.controller.initialMargin.value =
                        double.tryParse(value) ?? 0.0;
                    widget.controller.calculateFutures();
                  },
                  labelText: 'USDT',
                  hintText: '',
                  Onsave: (String p1) {},
                ),
                const SizedBox(height: 8),
                Obx(
                  () => AnimatedSize(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: widget.controller.groupOption2.value == 'Market'
                        ? SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Entry Price (USDT)',
                                style: TextStyle(
                                  color: AppColors.darkGray,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              CustomTextField(
                                keyBoard: TextInputType.number,
                                onChanged: (value) {
                                  widget.controller.entryPrice.value =
                                      double.tryParse(value) ?? 0.0;
                                  widget.controller.calculateFutures();
                                },
                                labelText: 'USDT',
                                hintText: '',
                                Onsave: (String p1) {},
                              ),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Exit Price (USDT)',
                  style: TextStyle(
                    color: AppColors.darkGray,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                CustomTextField(
                  keyBoard: TextInputType.number,
                  onChanged: (value) {
                    widget.controller.exitPrice.value =
                        double.tryParse(value) ?? 0.0;
                    widget.controller.calculateFutures();
                  },
                  labelText: 'USDT',
                  hintText: '',
                  Onsave: (String p1) {},
                ),
                const SizedBox(height: 8),
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: CustomCard(
                          title: 'Long Position',
                          titleColor: AppColors.brightGreen,
                          borderColor: AppColors.brightGreen,
                          subtitle: AppColors.brightRed,
                          p: '${widget.controller.longPnl}',
                          r: '${widget.controller.longRoi}',
                          l: '${widget.controller.longLiqPrice}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: CustomCard(
                          title: 'Short Position',
                          titleColor: AppColors.brightRed,
                          borderColor: AppColors.brightRed,
                          subtitle: AppColors.brightGreen,
                          p: '${widget.controller.shortPnl}',
                          r: '${widget.controller.shortRoi}',
                          l: '${widget.controller.shortLiqPrice}',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Column(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 2,
                    width: double.infinity,
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
