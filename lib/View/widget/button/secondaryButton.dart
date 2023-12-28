import 'package:flutter/material.dart';
import 'package:wahaj/Theme/constant.dart';

class SecondaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTapFun;
  const SecondaryButton({super.key, required this.title, required this.onTapFun});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { // Implement Button functionality
        onTapFun();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: buttonPadding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            border: Border.all(width: 1, color: Theme.of(context).disabledColor),
            borderRadius: BorderRadius.circular(46)
        ),
        child: Text(title, style: Theme.of(context).textTheme.headlineMedium,),
      ),
    );
  }
}
