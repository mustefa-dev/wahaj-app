import 'package:flutter/material.dart';

class CustomCheckboxField extends StatelessWidget {
  final bool check;
  final Function(bool?) onChanged;
  const CustomCheckboxField({super.key, required this.check, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: check,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6)),
      side: MaterialStateBorderSide.resolveWith(
            (states) => BorderSide(width: 1, color: Theme.of(context).secondaryHeaderColor,),
      ),
      activeColor: Theme.of(context).secondaryHeaderColor,
      checkColor: Colors.white,
      onChanged: onChanged,
    );
  }
}
