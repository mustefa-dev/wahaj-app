import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/profile/form/formContainer.dart';

class CustomMobileNumberField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onPressed;
  const CustomMobileNumberField({super.key, required this.controller, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FieldContainer(
      controller: controller,
      label: "mobileNumber".tr,
      hint: "mobileNumberHint".tr,
      onPressed: onPressed,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        LengthLimitingTextInputFormatter(14),
      ],
      validator: (value) {
        if (value!.isEmpty) {
          return "${"field".tr} ${"mobileNumber".tr} ${"isRequired".tr}";
        } else if (!(((value.startsWith('07') || value.startsWith('٠٧')) &&
                value.length == 11) ||
            ((value.startsWith('7') || value.startsWith('٧')) &&
                value.length == 10) ||
            ((value.startsWith('+9647') || value.startsWith('+٩٦٤٧')) &&
                value.length == 14) || ((value.startsWith('9647') || value.startsWith('٩٦٤٧')) &&
            value.length == 13)
        )) {
          return "inValidMobileNumber".tr;
        }
        return null;
      },
    );
  }
}
