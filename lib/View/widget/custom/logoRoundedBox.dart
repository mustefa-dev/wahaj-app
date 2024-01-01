import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/Theme/constant.dart';

class RoundedLogoBox extends StatelessWidget {
  const RoundedLogoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 104,
      padding: primaryPadding,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
                color: Theme.of(context).shadowColor,
                blurRadius: 15.0,
                offset: const Offset(0.0, 0.75))
          ]),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).primaryColor,
        ),
        child: SvgPicture.asset("assets/svg/logo.svg", fit: BoxFit.scaleDown,),
      ),
    );
  }
}
