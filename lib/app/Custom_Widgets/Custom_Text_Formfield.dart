import 'package:flutter/material.dart';

import '../Constant/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final Function(String) Onsave;
  final IconData? icon;
  final TextEditingController? controller; // Added
  final TextInputType? keyBoard;

  const CustomTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.validator,
    this.obscureText = false,
    this.onChanged,
    required this.Onsave,
    this.icon,
    this.controller,
    this.keyBoard,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        onChanged: onChanged,
        onSaved: (value) {
          Onsave(value!);
        },
        validator: validator,
        keyboardType: keyBoard,
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: icon == null ? null : Icon(icon),
          labelText: labelText,
          hintText: hintText,
          labelStyle: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: AppColors.darkGray,
          ),
          hintStyle: TextStyle(fontSize: 14.0, color: AppColors.darkGray),
          contentPadding: EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey[400]!),
            borderRadius: BorderRadius.circular(5.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue),
            borderRadius: BorderRadius.circular(5.0),
          ),
          filled: true,
          fillColor: AppColors.backgroundColor,
        ),
      ),
    );
  }
}
