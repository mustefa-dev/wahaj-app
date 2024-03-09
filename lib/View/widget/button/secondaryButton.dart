import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/Theme/constant.dart';

class SecondaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTapFun;
  final EdgeInsets? padding;
  const SecondaryButton({super.key, required this.title, required this.onTapFun, this.padding});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { // Implement Button functionality
        onTapFun();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: padding ?? buttonPadding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            border: Border.all(width: 1, color: Theme.of(context).disabledColor),
            borderRadius: BorderRadius.circular(46)
        ),
        child: Text(title.tr, style: padding != null ? Theme.of(context).textTheme.headlineSmall : Theme.of(context).textTheme.headlineMedium,),
      ),
    );
  }
}
