import 'package:flutter/material.dart';

class CustomCheckBox extends StatelessWidget {
  final String value;
  final String group;
  final Function(String?) onChange;
  const CustomCheckBox({Key? key, required this.group, required this.value, required this.onChange}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Radio(
      value: value,
      activeColor: Theme.of(context).primaryColor,
      groupValue: group,
      onChanged: onChange,
    );
  }
}
