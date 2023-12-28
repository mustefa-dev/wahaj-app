import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LogoSizedBox extends StatelessWidget {
  const LogoSizedBox({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 237,
        height: 237,
        child: Padding(
        padding: const EdgeInsets.all(20.0),
    child: SvgPicture.asset(
    'assets/svg/logo.svg',
    ),
    ));
  }
}
