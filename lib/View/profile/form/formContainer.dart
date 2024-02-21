import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
  final VoidCallback? onPressed;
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
    this.onChange,
    this.onPressed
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
            fillColor: const Color(0xFF099997).withOpacity(0.07),
            filled: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: const Color(0xFF099997).withOpacity(0.07), width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Theme.of(context).colorScheme.error, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(context).primaryColor, width: 1),
              borderRadius: BorderRadius.circular(16),
            ),
            hintText: hint,
            suffixIcon: GestureDetector(
              onTap: () {
                if(onPressed != null && controller.text.isNotEmpty) {
                  onPressed!();
                }
              },
              child: Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: SvgPicture.asset("assets/svg/edit.svg"),
              ),
            ),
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
