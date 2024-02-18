import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/profile/form/formContainer.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final TextInputType? keyboard;
  final VoidCallback onPressed;
  const CustomTextField({super.key, required this.controller, required this.label, required this.hint, this.keyboard, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FieldContainer(
      controller: controller,
      hint: hint,
      label: label,
      onPressed: onPressed,
      keyboardType: keyboard,
      validator: (value) {
        if (value!.isEmpty) {
          return "${"field".tr} ${label.tr} ${"isRequired".tr}";
        }
        return null;
      },
    );
  }
}