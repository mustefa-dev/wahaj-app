import 'package:flutter/material.dart';
import 'package:wahaj/Theme/constant.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTapFun;
  const PrimaryButton({super.key, required this.title, required this.onTapFun});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { // Implement Button functionality
        onTapFun();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: primaryPadding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Theme.of(context).secondaryHeaderColor,
          borderRadius: BorderRadius.circular(46),
          image: const DecorationImage(
            image: AssetImage("assets/images/primary_button_bg.png"),
            fit: BoxFit.fill,
            alignment: Alignment.center
          )
        ),
        child: Text(title, style: Theme.of(context).textTheme.labelLarge,)
      ),
    );
  }
}