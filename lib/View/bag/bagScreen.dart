import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      alignment: Alignment.center,
      child: Text("bag".tr),
    );
  }
}
