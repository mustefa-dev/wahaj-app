import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Theme/constant.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTapFun;
  const PrimaryButton({super.key, required this.title, required this.onTapFun});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    print(size.width);
    return GestureDetector(
      onTap: () {
        onTapFun();
      },
      child: Container(
          width: MediaQuery.of(context).size.width,
          padding: primaryPadding,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(46),
              color: Theme.of(context).cardColor,
              border:
                  Border.all(width: 1, color: Theme.of(context).disabledColor),
              image: const DecorationImage(
                  image: AssetImage("assets/images/primary_button_bg.png"),
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.center)),
          child: Text(
            title.tr,
            style: Theme.of(context).textTheme.labelLarge,
          )),
    );
  }
}
