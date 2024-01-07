import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FieldContainer extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffix;
  final Function(String)? onChange;
  const FieldContainer({
    super.key,
    required this.hint,
    required this.controller,
    required this.label,
    this.validator,
    this.keyboardType,
    this.obscureText,
    this.inputFormatters,
    this.suffix,
    this.onChange
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(
          height: 8,
        ),
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: keyboardType,
          cursorColor: Theme.of(context).primaryColor,
          inputFormatters: inputFormatters,
          style: Theme.of(context).textTheme.displaySmall,
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            alignLabelWithHint: false,
            isDense: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(40),
              borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.outline, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(context).primaryColor, width: 1),
              borderRadius: BorderRadius.circular(40),
            ),
            hintText: hint,
            suffixIcon: suffix,
            hintStyle: Theme.of(context).textTheme.bodySmall,
            errorStyle: Theme.of(context).textTheme.labelSmall,
            floatingLabelAlignment: FloatingLabelAlignment.start,
            floatingLabelBehavior: FloatingLabelBehavior.auto,
          ),
          obscureText: obscureText ?? false,
          onChanged: onChange,
        ),
        const SizedBox(
          height: 16,
        )
      ],
    );
  }
}
