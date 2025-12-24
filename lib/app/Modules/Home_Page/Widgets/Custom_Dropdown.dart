import 'package:btc_calculator/app/Custom_Widgets/Custom_Text_Formfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import '../../../Constant/app_colors.dart';
import '../HomeController.dart';

class CustomDropdown extends StatefulWidget {
  CustomDropdown({super.key});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  final controller = Get.find<HomeController>();
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedValue =
          controller.filteredPairs.contains(controller.selectedPair.value)
          ? controller.selectedPair.value
          : null;

      return DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          isExpanded: true,
          value: selectedValue,
          items: controller.filteredPairs
              .map(
                (pair) => DropdownMenuItem<String>(
                  value: pair,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${pair.split('/')[0]}/',
                          style: TextStyle(
                            color: AppColors.primaryText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: pair.split('/')[1],
                          style: TextStyle(
                            color: AppColors.darkGray,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) {
              controller.selectedPair.value = value;
              searchController.clear();
              controller.filterPairs('');
              controller.getPrice();
              controller.calculateFutures();
            }
          },
          dropdownSearchData: DropdownSearchData(
            searchController: searchController,
            searchInnerWidget: Padding(
              padding: const EdgeInsets.all(10),
              child: CustomTextField(
                controller: searchController,
                icon: Icons.search,
                labelText: 'Search trading pairs...',
                hintText: '',
                onChanged: (value) {
                  controller.filterPairs(value);
                },
                Onsave: (String p1) {},
              ),
            ),
            searchInnerWidgetHeight: 50,
          ),
          buttonStyleData: ButtonStyleData(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              border: Border.all(color: AppColors.darkGray),
              color: AppColors.backgroundColor,
            ),
          ),
          dropdownStyleData: DropdownStyleData(
            width: 220,
            maxHeight: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              border: Border.all(color: AppColors.darkGray),
              color: AppColors.fieldColor,
            ),
            offset: Offset(0, -8),
          ),
          menuItemStyleData: const MenuItemStyleData(
            height: 40,
            padding: EdgeInsets.symmetric(horizontal: 10),
          ),
          onMenuStateChange: (isOpen) {
            if (!isOpen) {
              searchController.clear();
              controller.filterPairs('');
            }
          },
        ),
      );
    });
  }
}
