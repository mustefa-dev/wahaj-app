import 'package:flutter/material.dart';
import 'package:wahaj/View/widget/form/formContainer.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final TextInputType? keyboard;
  const CustomTextField({super.key, required this.controller, required this.label, required this.hint, this.keyboard});

  @override
  Widget build(BuildContext context) {
    return FieldContainer(
      controller: controller,
      hint: hint,
      label: label,
      keyboardType: keyboard,
      validator: (value) {
        if (value!.isEmpty) {
          return "${AppLocalizations.of(context)!.field} $label ${AppLocalizations.of(context)!.isRequired}";
        }
        return null;
      },
    );
  }
}