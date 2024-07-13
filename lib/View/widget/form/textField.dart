import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/widget/form/formContainer.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final TextInputType? keyboard;
  final Widget? icon;
  final Widget? suffix;
  final bool? notRequired;
  final Function(String)? onChanged;
  final bool? hideLabel;
  const CustomTextField({super.key, required this.controller, required this.label, required this.hint, this.keyboard, this.icon, this.suffix, this.notRequired, this.onChanged, this.hideLabel});

  @override
  Widget build(BuildContext context) {
    return FieldContainer(
      controller: controller,
      onChange: onChanged,
      hint: hint,
      label: label,
      icon: icon,
      hideLabel: hideLabel,
      suffix: suffix,
      keyboardType: keyboard,
      validator: (value) {
        if(notRequired != null) {
          return null;
        }
        else if (value!.isEmpty) {
          return "${"field".tr} ${label.tr} ${"isRequired".tr}";
        }
        return null;
      },
    );
  }
}