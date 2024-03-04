import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/Theme/constant.dart';

class RoundedLogoBox extends StatelessWidget {
  const RoundedLogoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100,
          height: 100,
          padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
              color: Theme.of(context).cardColor,
              boxShadow: Theme.of(context).brightness == Brightness.light ? [
                kBoxShadow
              ] : []),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(21.535),
              color: Theme.of(context).primaryColor,
            ),
            child: SvgPicture.asset("assets/svg/logo.svg", fit: BoxFit.scaleDown,),
          ),
        ),
      ],
    );
  }
}
